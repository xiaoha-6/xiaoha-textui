fx_version 'cerulean'
game 'gta5'

author 'XiaoHa'
description 'DUI Text UI - 3D World Text Display System'
version '1.0.0'

-- DUI 页面 (构建后的 React 应用)
ui_page 'html/index.html'

files {
    'html/**/*'
}

client_scripts {
    'client/main.lua',
    'client/example.lua'  -- 示例脚本，可删除
}

-- Export 函数供其他资源调用
exports {
    'CreateTextUI',      -- 创建文本 UI
    'UpdateTextUI',      -- 更新 UI
    'RemoveTextUI',      -- 移除 UI
    'CreateInteractUI',  -- 创建互动按键 UI
    'RemoveAllUI'        -- 移除所有 UI
}
