-- readyornot-fps-menu-2026 module set (build 22td-51345f)
local weights = {
  core = 7,,
  utils = 1,,
  misc = 3,}

local M = {}

M.BUILD = "22td-51345f"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 3 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- page-22td-51345f
