--[[
    XiaoHa TextUI - 使用示例
    这个文件展示了如何使用 TextUI 的各种功能
]]

-- 存储测试 UI 的 ID
local testUIIds = {}

-- 示例 1: 创建一个简单的文本 UI
RegisterCommand('textui_test1', function()
    -- 先清除之前的测试 UI
    for _, id in ipairs(testUIIds) do
        exports['xiaoha_textui']:RemoveTextUI(id)
    end
    testUIIds = {}
    
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local forward = GetEntityForwardVector(playerPed)
    
    -- 在玩家前方 2 米处创建
    local uiCoords = playerCoords + forward * 2.0 + vector3(0.0, 0.0, 0.5)
    
    local id = exports['xiaoha_textui']:CreateTextUI(uiCoords, 'CORRECTION', {
        subText = 'AUTHORIZED PERSONNEL ONLY',
        color = '#ff3d3d',
        showIndicator = true,
        indicatorActive = true,
        scale = 0.25
    })
    
    table.insert(testUIIds, id)
    print('[TextUI] Created TextUI with ID: ' .. tostring(id) .. ' at coords: ' .. tostring(uiCoords))
end, false)

-- 示例 2: 创建互动按键 UI（带文本）
RegisterCommand('textui_test2', function()
    for _, id in ipairs(testUIIds) do
        exports['xiaoha_textui']:RemoveTextUI(id)
    end
    testUIIds = {}
    
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local forward = GetEntityForwardVector(playerPed)
    local uiCoords = playerCoords + forward * 2.0 + vector3(0.0, 0.0, 0.5)
    
    local id = exports['xiaoha_textui']:CreateInteractUI(uiCoords, {
        key = 'E',
        text = 'OPEN DOOR',
        color = '#00ff88',
        scale = 0.12
    })
    
    table.insert(testUIIds, id)
    print('[TextUI] Created InteractUI with ID: ' .. tostring(id))
end, false)

-- 示例 3: 只显示一个 E 按键（无文本）
RegisterCommand('textui_test3', function()
    for _, id in ipairs(testUIIds) do
        exports['xiaoha_textui']:RemoveTextUI(id)
    end
    testUIIds = {}
    
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local forward = GetEntityForwardVector(playerPed)
    local uiCoords = playerCoords + forward * 2.0 + vector3(0.0, 0.0, 0.5)
    
    local id = exports['xiaoha_textui']:CreateInteractUI(uiCoords, {
        key = 'E',
        color = '#ffaa00',
        scale = 0.10
    })
    
    table.insert(testUIIds, id)
    print('[TextUI] Created Simple InteractUI with ID: ' .. tostring(id))
end, false)

-- 示例 4: 显示所有类型的 UI 进行对比
RegisterCommand('textui_all', function()
    for _, id in ipairs(testUIIds) do
        exports['xiaoha_textui']:RemoveTextUI(id)
    end
    testUIIds = {}
    
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local forward = GetEntityForwardVector(playerPed)
    local right = vector3(-forward.y, forward.x, 0.0)
    
    -- 左边: 文本 UI
    local coords1 = playerCoords + forward * 3.0 + right * -2.5 + vector3(0.0, 0.0, 1.0)
    local id1 = exports['xiaoha_textui']:CreateTextUI(coords1, 'LOCKED', {
        subText = 'REQUIRES KEYCARD',
        color = '#ff3d3d',
        showIndicator = true,
        indicatorActive = false,
        scale = 0.08
    })
    table.insert(testUIIds, id1)
    
    -- 中间: 互动 UI（带文本）
    local coords2 = playerCoords + forward * 3.0 + vector3(0.0, 0.0, 1.0)
    local id2 = exports['xiaoha_textui']:CreateInteractUI(coords2, {
        key = 'E',
        text = 'INTERACT',
        color = '#00ff88',
        scale = 0.08
    })
    table.insert(testUIIds, id2)
    
    -- 右边: 简单按键 UI
    local coords3 = playerCoords + forward * 3.0 + right * 2.5 + vector3(0.0, 0.0, 1.0)
    local id3 = exports['xiaoha_textui']:CreateInteractUI(coords3, {
        key = 'F',
        color = '#3d9eff',
        scale = 0.06
    })
    table.insert(testUIIds, id3)
    
    print('[TextUI] Created 3 test UIs')
end, false)

-- 清除所有测试 UI
RegisterCommand('textui_clear', function()
    exports['xiaoha_textui']:RemoveAllUI()
    testUIIds = {}
    print('[TextUI] All UI removed')
end, false)

-- 动态更新测试
RegisterCommand('textui_update', function()
    if #testUIIds > 0 then
        local id = testUIIds[1]
        exports['xiaoha_textui']:UpdateTextUI(id, {
            text = 'UNLOCKED',
            subText = 'ACCESS GRANTED',
            color = '#00ff88',
            indicatorActive = true
        })
        print('[TextUI] Updated UI ' .. tostring(id))
    else
        print('[TextUI] No UI to update, create one first')
    end
end, false)

print('=========================================')
print('[XiaoHa TextUI] Test commands loaded:')
print('  /textui_test1  - Text UI (CORRECTION)')
print('  /textui_test2  - Interact UI with text')
print('  /textui_test3  - Simple E key only')
print('  /textui_all    - Show all types')
print('  /textui_update - Update first UI')
print('  /textui_clear  - Remove all UI')
print('=========================================')
