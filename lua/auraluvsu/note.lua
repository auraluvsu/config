local M = {}

local win_id = nil
local notes_dir = "~/priv/notes" -- one markdown file per note

function M.dir()
  return vim.fn.expand(notes_dir)
end

local function slugify(title)
  local s = title:gsub("^%s+", ""):gsub("%s+$", ""):gsub("[/\\:*?\"<>|]", ""):gsub("%s+", "-")
  return s
end

local function close_win()
  if win_id and vim.api.nvim_win_is_valid(win_id) then
    local buf = vim.api.nvim_win_get_buf(win_id)
    if vim.bo[buf].modified then
      vim.notify("Note has unsaved changes (:w to save, :q! to discard)", vim.log.levels.WARN)
      return false
    end
    vim.api.nvim_win_close(win_id, true)
    vim.api.nvim_buf_delete(buf, { force = true })
  end
  win_id = nil
  return true
end

-- Open a note file in a floating window as a real buffer: nothing is
-- written until you run :w.
function M.open_file(path)
  if not close_win() then return end

  vim.fn.mkdir(vim.fn.fnamemodify(path, ":h"), "p")
  local buf = vim.fn.bufadd(path)
  vim.fn.bufload(buf)
  vim.bo[buf].buflisted = false
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].filetype = "markdown"

  local width = math.floor(vim.o.columns * 0.6)
  local height = math.floor(vim.o.lines * 0.6)
  win_id = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    border = "rounded",
    title = " " .. vim.fn.fnamemodify(path, ":t:r") .. " ",
    title_pos = "center",
  })

  -- <Esc> closes the float, but refuses if there are unsaved changes
  vim.keymap.set("n", "<Esc>", close_win, { buffer = buf, desc = "Close note" })

  vim.api.nvim_create_autocmd("WinClosed", {
    pattern = tostring(win_id),
    once = true,
    callback = function() win_id = nil end,
  })
end

-- Create a new note: prompt for a title, then open it (saved with :w)
function M.new_note()
  vim.ui.input({ prompt = "Note title: " }, function(title)
    if not title or title:match("^%s*$") then return end
    local slug = slugify(title)
    if slug == "" then
      vim.notify("Invalid title", vim.log.levels.ERROR)
      return
    end
    local path = M.dir() .. "/" .. slug .. ".md"
    local exists = vim.uv.fs_stat(path) ~= nil
    M.open_file(path)
    if not exists then
      -- Seed the buffer with the title; still unsaved until :w
      vim.api.nvim_buf_set_lines(0, 0, -1, false, { "# " .. title, "", "" })
      vim.api.nvim_win_set_cursor(0, { 3, 0 })
      vim.cmd("startinsert")
    else
      vim.notify("Note already exists, opened it", vim.log.levels.INFO)
    end
  end)
end

-- Telescope picker over saved notes with preview; <CR> opens for editing
function M.pick_note()
  local pickers = require("telescope.pickers")
  local finders = require("telescope.finders")
  local conf = require("telescope.config").values
  local actions = require("telescope.actions")
  local action_state = require("telescope.actions.state")

  local dir = M.dir()
  vim.fn.mkdir(dir, "p")
  local files = vim.fn.globpath(dir, "*.md", false, true)
  table.sort(files, function(a, b)
    return vim.fn.getftime(a) > vim.fn.getftime(b)
  end)

  if #files == 0 then
    vim.notify("No notes yet — create one with <leader>nn", vim.log.levels.INFO)
    return
  end

  pickers.new({}, {
    prompt_title = "Notes",
    finder = finders.new_table({
      results = files,
      entry_maker = function(path)
        local name = vim.fn.fnamemodify(path, ":t:r")
        return { value = path, display = name, ordinal = name, path = path }
      end,
    }),
    sorter = conf.generic_sorter({}),
    previewer = conf.file_previewer({}),
    attach_mappings = function(prompt_bufnr)
      actions.select_default:replace(function()
        local entry = action_state.get_selected_entry()
        actions.close(prompt_bufnr)
        if entry then M.open_file(entry.path) end
      end)
      return true
    end,
  }):find()
end

-- Close the note window if open, otherwise show the picker
function M.toggle_note()
  if win_id and vim.api.nvim_win_is_valid(win_id) then
    close_win()
  else
    M.pick_note()
  end
end

vim.api.nvim_create_user_command("Notes", M.pick_note, { desc = "Pick a saved note" })
vim.api.nvim_create_user_command("NoteNew", M.new_note, { desc = "Create a new note" })

return M
