return {
  {
    "barrett-ruth/live-server.nvim",
    enabled = false, -- Disable the original plugin to use our custom logic
  },
  {
    "smart-live-server",
    dir = ".", -- Virtual local plugin
    keys = {
      {
        "<leader>cp",
        function()
          require("config.live_server_util").start()
        end,
        desc = "Smart Live Server Start",
      },
      {
        "<leader>cP",
        function()
          require("config.live_server_util").stop()
        end,
        desc = "Smart Live Server Stop",
      },
    },
  },
}