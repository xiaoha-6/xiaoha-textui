# XiaoHa TextUI

FiveM DUI 3D 文本显示系统，支持在 3D 世界中显示文本标签和互动提示。

## 功能特性

-  基于 React + TypeScript 构建的现代化 UI
-  3D 世界中渲染，自动面向摄像机
-  支持 Export 函数，方便其他资源调用
-  支持动态更新文本和状态
-  支持附加到实体（如门、物体等）
-  带有指示灯效果

---

## 安装

### 1. 构建 React 应用

```bash
cd web
npm install
npm run build
```

### 2. 安装资源

将 `xiaoha_textui` 文件夹放入服务器的 `resources` 目录，在 `server.cfg` 中添加：

```cfg
ensure xiaoha_textui
```

---

## Export 接口

### CreateTextUI

创建文本标签 UI。

```lua
local id = exports['xiaoha_textui']:CreateTextUI(coords, text, options)
```

**参数：**

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| coords | vector3 | ✅ | 3D 世界坐标 |
| text | string | ✅ | 主要显示文本 |
| options | table | ❌ | 可选配置项 |

**Options 配置项：**

| 字段 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| subText | string | nil | 副标题文本 |
| color | string | '#ff3d3d' | 颜色（HEX格式） |
| showIndicator | boolean | true | 是否显示指示灯 |
| indicatorActive | boolean | false | 指示灯是否激活（亮起） |
| scale | number | 0.08 | 缩放比例 |
| faceCamera | boolean | true | 是否始终面向摄像机 |
| attachTo | number | nil | 附加到的实体ID |
| offset | vector3 | vec3(0,0,0) | 相对于实体的偏移 |

**返回值：** `number` - UI 的唯一 ID

**示例：**

```lua
-- 基础用法
local id = exports['xiaoha_textui']:CreateTextUI(vector3(100.0, 200.0, 30.0), 'LOCKED', {
    subText = 'REQUIRES KEYCARD',
    color = '#ff3d3d',
    showIndicator = true,
    indicatorActive = false
})

-- 附加到实体
local door = GetClosestObjectOfType(x, y, z, 5.0, GetHashKey('prop_door_01'), false, false, false)
local id = exports['xiaoha_textui']:CreateTextUI(vector3(0, 0, 0), 'DOOR', {
    attachTo = door,
    offset = vector3(0.0, 0.0, 1.5)
})
```

---

### CreateInteractUI

创建互动按键提示 UI。

```lua
local id = exports['xiaoha_textui']:CreateInteractUI(coords, options)
```

**参数：**

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| coords | vector3 | ✅ | 3D 世界坐标 |
| options | table | ❌ | 可选配置项 |

**Options 配置项：**

| 字段 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| key | string | 'E' | 按键标签 |
| text | string | nil | 提示文本（可选） |
| color | string | '#ff3d3d' | 颜色（HEX格式） |
| scale | number | 0.08 | 缩放比例 |
| faceCamera | boolean | true | 是否始终面向摄像机 |
| attachTo | number | nil | 附加到的实体ID |
| offset | vector3 | vec3(0,0,0) | 相对于实体的偏移 |

**返回值：** `number` - UI 的唯一 ID

**示例：**

```lua
-- 只显示按键
local id = exports['xiaoha_textui']:CreateInteractUI(vector3(100.0, 200.0, 30.0), {
    key = 'E',
    color = '#00ff88'
})

-- 带文本的按键提示
local id = exports['xiaoha_textui']:CreateInteractUI(vector3(100.0, 200.0, 30.0), {
    key = 'E',
    text = 'OPEN DOOR',
    color = '#00ff88'
})
```

---

### UpdateTextUI

更新已存在的 UI。

```lua
exports['xiaoha_textui']:UpdateTextUI(id, options)
```

**参数：**

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| id | number | ✅ | UI 的 ID |
| options | table | ✅ | 要更新的配置项 |

**可更新的字段：**

| 字段 | 类型 | 说明 |
|------|------|------|
| text | string | 新的主文本 |
| subText | string | 新的副文本 |
| color | string | 新的颜色 |
| indicatorActive | boolean | 指示灯状态 |
| coords | vector3 | 新的坐标 |
| visible | boolean | 是否可见 |
| key | string | 新的按键标签 |

**示例：**

```lua
-- 创建 UI
local id = exports['xiaoha_textui']:CreateTextUI(coords, 'CHECKING...', {
    color = '#ffaa00',
    indicatorActive = false
})

-- 2秒后更新状态
SetTimeout(2000, function()
    exports['xiaoha_textui']:UpdateTextUI(id, {
        text = 'AUTHORIZED',
        subText = 'ACCESS GRANTED',
        color = '#00ff88',
        indicatorActive = true
    })
end)
```

---

### RemoveTextUI

移除指定的 UI。

```lua
exports['xiaoha_textui']:RemoveTextUI(id)
```

**参数：**

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| id | number | ✅ | UI 的 ID |

**返回值：** `boolean` - 是否成功移除

**示例：**

```lua
local id = exports['xiaoha_textui']:CreateTextUI(coords, 'TEST')

-- 5秒后移除
SetTimeout(5000, function()
    exports['xiaoha_textui']:RemoveTextUI(id)
end)
```

---

### RemoveAllUI

移除所有 UI。

```lua
exports['xiaoha_textui']:RemoveAllUI()
```

**返回值：** `boolean` - 是否成功

**示例：**

```lua
-- 清除所有 UI
exports['xiaoha_textui']:RemoveAllUI()
```

---

## 颜色参考

| 用途 | 推荐颜色 |
|------|----------|
| 危险/锁定 | `#ff3d3d` |
| 安全/成功 | `#00ff88` |
| 警告/等待 | `#ffaa00` |
| 信息/中性 | `#3d9eff` |
| 紫色/特殊 | `#aa55ff` |

---

## 测试命令

资源包含示例脚本，可以使用以下命令测试：

| 命令 | 说明 |
|------|------|
| `/textui_test1` | 创建文本 UI |
| `/textui_test2` | 创建带文本的互动 UI |
| `/textui_test3` | 创建简单 E 键 UI |
| `/textui_all` | 显示所有类型 UI |
| `/textui_update` | 更新第一个 UI |
| `/textui_clear` | 移除所有 UI |

---

## 许可证

MIT License

