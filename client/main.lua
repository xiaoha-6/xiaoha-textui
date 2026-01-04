--[[
    XiaoHa TextUI - DUI 3D Text Display System
    支持在 3D 世界中显示文本标签和互动提示
]]

-- 存储所有活动的 DUI 实例
local activeDUIs = {}
local duiCounter = 0

-- 默认配置
local Config = {
    defaultWidth = 1024,
    defaultHeight = 512,
    defaultScale = 0.08,
    renderDistance = 50.0
}

-- 调试开关
local DEBUG = true

local function DebugPrint(...)
    if DEBUG then
        print('[TextUI Debug]', ...)
    end
end

-- 创建 DUI 实例
local function CreateDUI(width, height)
    duiCounter = duiCounter + 1
    local txdName = "textui_txd_" .. duiCounter
    local txnName = "textui_txn_" .. duiCounter
    
    local duiUrl = "https://cfx-nui-" .. GetCurrentResourceName() .. "/html/index.html"
    DebugPrint("Creating DUI:", duiUrl, "Size:", width, "x", height)
    
    local duiObject = CreateDui(duiUrl, width, height)
    
    if not duiObject then
        DebugPrint("ERROR: Failed to create DUI object!")
        return nil
    end
    
    local duiHandle = GetDuiHandle(duiObject)
    DebugPrint("DUI Handle:", duiHandle)
    
    local txd = CreateRuntimeTxd(txdName)
    local tx = CreateRuntimeTextureFromDuiHandle(txd, txnName, duiHandle)
    
    DebugPrint("Created DUI - TXD:", txdName, "TXN:", txnName)
    
    return {
        dui = duiObject,
        txdName = txdName,
        txnName = txnName,
        width = width,
        height = height
    }
end

-- 发送消息到 DUI
local function SendDUIMessage(dui, data)
    if not dui or not dui.dui then
        DebugPrint("ERROR: Invalid DUI object for SendDUIMessage")
        return
    end
    local jsonData = json.encode(data)
    DebugPrint("Sending DUI Message:", jsonData)
    SendDuiMessage(dui.dui, jsonData)
end

-- 绘制 DUI 到 3D 世界
local function Draw3DDUI(dui, coords, scale, faceCamera)
    if not dui then return end
    
    local camCoords = GetGameplayCamCoord()
    local distance = #(camCoords - coords)
    
    if distance > Config.renderDistance then return end
    
    -- 简单直接的尺寸计算
    local width = dui.width * scale * 0.003
    local height = dui.height * scale * 0.003
    
    -- 根据距离调整透明度
    local alpha = 255
    if distance > Config.renderDistance * 0.7 then
        alpha = math.floor(255 * (1 - (distance - Config.renderDistance * 0.7) / (Config.renderDistance * 0.3)))
    end
    
    -- SetDrawOrigin 会让 sprite 自动面向摄像机
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    DrawSprite(dui.txdName, dui.txnName, 0.0, 0.0, width, height, 0.0, 255, 255, 255, alpha)
    ClearDrawOrigin()
end

--[[
    Export: CreateTextUI
    创建文本 UI
    
    参数:
    - coords: vector3 - 3D 坐标位置
    - text: string - 主要文本
    - options: table (可选)
        - subText: string - 副文本
        - color: string - 颜色 (hex)
        - showIndicator: boolean - 是否显示指示灯
        - indicatorActive: boolean - 指示灯是否激活
        - scale: number - 缩放比例
        - width: number - DUI 宽度
        - height: number - DUI 高度
        - faceCamera: boolean - 是否始终面向摄像机
        - attachTo: number - 附加到的实体
        - offset: vector3 - 相对于附加实体的偏移
    
    返回: number - UI ID
]]
exports('CreateTextUI', function(coords, text, options)
    options = options or {}
    
    local width = options.width or Config.defaultWidth
    local height = options.height or Config.defaultHeight
    
    local dui = CreateDUI(width, height)
    local id = duiCounter
    
    activeDUIs[id] = {
        dui = dui,
        coords = coords,
        uiType = 'text',
        text = text,
        subText = options.subText,
        color = options.color or '#ff3d3d',
        showIndicator = options.showIndicator ~= false,
        indicatorActive = options.indicatorActive or false,
        scale = options.scale or Config.defaultScale,
        faceCamera = options.faceCamera ~= false,
        attachTo = options.attachTo,
        offset = options.offset or vector3(0.0, 0.0, 0.0),
        visible = true
    }
    
    -- 延迟发送消息确保 DUI 加载完成
    SetTimeout(500, function()
        DebugPrint("Sending show message for TextUI ID:", id)
        SendDUIMessage(dui, {
            type = 'show',
            uiType = 'text',
            text = text,
            subText = options.subText,
            color = options.color or '#ff3d3d',
            showIndicator = options.showIndicator ~= false,
            indicatorActive = options.indicatorActive or false
        })
    end)
    
    DebugPrint("CreateTextUI returning ID:", id)
    return id
end)

--[[
    Export: CreateInteractUI
    创建互动按键 UI
    
    参数:
    - coords: vector3 - 3D 坐标位置
    - options: table (可选)
        - key: string - 按键标签 (默认 'E')
        - text: string - 提示文本
        - color: string - 颜色 (hex)
        - scale: number - 缩放比例
        - faceCamera: boolean - 是否始终面向摄像机
        - attachTo: number - 附加到的实体
        - offset: vector3 - 相对于附加实体的偏移
    
    返回: number - UI ID
]]
exports('CreateInteractUI', function(coords, options)
    options = options or {}
    
    local width = options.width or 512
    local height = options.height or 512
    
    local dui = CreateDUI(width, height)
    local id = duiCounter
    
    activeDUIs[id] = {
        dui = dui,
        coords = coords,
        uiType = 'interact',
        key = options.key or 'E',
        text = options.text,
        color = options.color or '#ff3d3d',
        scale = options.scale or Config.defaultScale,
        faceCamera = options.faceCamera ~= false,
        attachTo = options.attachTo,
        offset = options.offset or vector3(0.0, 0.0, 0.0),
        visible = true
    }
    
    -- 延迟发送消息确保 DUI 加载完成
    SetTimeout(500, function()
        DebugPrint("Sending show message for InteractUI ID:", id)
        SendDUIMessage(dui, {
            type = 'show',
            uiType = 'interact',
            key = options.key or 'E',
            text = options.text,
            color = options.color or '#ff3d3d'
        })
    end)
    
    DebugPrint("CreateInteractUI returning ID:", id)
    return id
end)

--[[
    Export: UpdateTextUI
    更新已存在的 UI
    
    参数:
    - id: number - UI ID
    - options: table
        - text: string - 新的主要文本
        - subText: string - 新的副文本
        - color: string - 新的颜色
        - indicatorActive: boolean - 指示灯状态
        - coords: vector3 - 新的坐标位置
        - visible: boolean - 是否可见
]]
exports('UpdateTextUI', function(id, options)
    local ui = activeDUIs[id]
    if not ui then return false end
    
    -- 更新本地数据
    if options.text then ui.text = options.text end
    if options.subText then ui.subText = options.subText end
    if options.color then ui.color = options.color end
    if options.indicatorActive ~= nil then ui.indicatorActive = options.indicatorActive end
    if options.coords then ui.coords = options.coords end
    if options.visible ~= nil then ui.visible = options.visible end
    if options.key then ui.key = options.key end
    
    -- 发送更新消息到 DUI
    if ui.visible then
        SendDUIMessage(ui.dui, {
            type = 'update',
            text = ui.text,
            subText = ui.subText,
            color = ui.color,
            indicatorActive = ui.indicatorActive,
            key = ui.key
        })
    else
        SendDUIMessage(ui.dui, { type = 'hide' })
    end
    
    return true
end)

--[[
    Export: RemoveTextUI
    移除指定的 UI
    
    参数:
    - id: number - UI ID
]]
exports('RemoveTextUI', function(id)
    local ui = activeDUIs[id]
    if not ui then return false end
    
    -- 销毁 DUI
    if ui.dui and ui.dui.dui then
        DestroyDui(ui.dui.dui)
    end
    
    activeDUIs[id] = nil
    return true
end)

--[[
    Export: RemoveAllUI
    移除所有 UI
]]
exports('RemoveAllUI', function()
    for id, ui in pairs(activeDUIs) do
        if ui.dui and ui.dui.dui then
            DestroyDui(ui.dui.dui)
        end
    end
    activeDUIs = {}
    return true
end)

-- 渲染循环
CreateThread(function()
    while true do
        local sleep = 0
        local playerCoords = GetEntityCoords(PlayerPedId())
        
        for id, ui in pairs(activeDUIs) do
            if ui.visible then
                local coords = ui.coords
                
                -- 如果附加到实体，获取实体位置
                if ui.attachTo and DoesEntityExist(ui.attachTo) then
                    local entityCoords = GetEntityCoords(ui.attachTo)
                    coords = entityCoords + ui.offset
                end
                
                local distance = #(playerCoords - coords)
                
                if distance < Config.renderDistance then
                    sleep = 0
                    Draw3DDUI(ui.dui, coords, ui.scale, ui.faceCamera)
                end
            end
        end
        
        Wait(sleep)
    end
end)

-- 资源停止时清理
AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        for id, ui in pairs(activeDUIs) do
            if ui.dui and ui.dui.dui then
                DestroyDui(ui.dui.dui)
            end
        end
    end
end)
