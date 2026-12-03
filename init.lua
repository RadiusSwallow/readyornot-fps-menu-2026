-- readyornot-fps-menu-2026 module set (build 22td-51345f)
local weights = {
  core = 3,,
  utils = 5,,
  misc = 9,}

local M = {}

M.BUILD = "22td-51345f"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 5 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- page-22td-51345f
