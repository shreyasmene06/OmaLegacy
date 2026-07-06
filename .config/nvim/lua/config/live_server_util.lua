local M = {}
local job_id = nil

function M.start()
  -- Stop existing server if running
  if job_id then
    vim.fn.jobstop(job_id)
    job_id = nil
    print("Stopped previous Live Server.")
  end

  local filepath = vim.fn.expand("%:p")
  local cwd = vim.fn.getcwd()
  
  -- Calculate relative path for --open
  local relative_path = filepath:gsub(cwd .. "/", "")

  -- If the file is not in cwd, we might need to adjust cwd or path
  -- But usually users work from project root. 
  -- We'll assume CWD is the project root.
  
  -- Command: live-server . --open=relative_path
  local cmd = { "live-server", ".", "--open=" .. relative_path }

  print("Starting Live Server for: " .. relative_path)

  job_id = vim.fn.jobstart(cmd, {
    cwd = cwd,
    on_exit = function(_, code, _)
      if code ~= 0 and code ~= 143 then -- 143 is SIGTERM (killed by us)
        print("Live Server exited with code " .. code)
      end
      job_id = nil
    end,
    stdout_buffered = true,
    stderr_buffered = true,
    on_stderr = function(_, data)
      if data then
         -- Optional: Log error
      end
    end
  })
end

function M.stop()
  if job_id then
    vim.fn.jobstop(job_id)
    job_id = nil
    print("Live Server stopped.")
  else
    print("No Live Server running.")
  end
end

return M
