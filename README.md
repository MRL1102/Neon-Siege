# Neon Siege / 霓虹围城

一个使用 Godot 4.x 与纯程序化图形制作的俯视角 Arena Survival Shooter Demo。玩家在霓虹网格竞技场中抵御会不断加速、变多的敌群，通过击杀、拾取经验与升级尽可能久地生存。

## Controls

- `WASD` — 移动
- `Mouse` — 瞄准
- `Left Click` — 射击

## Core Gameplay

进入游戏后，敌人会在玩家视野外持续刷新并追击。射杀敌人获得经验球，靠近后自动拾取；经验满后暂停游戏并从三项随机强化中选择一项。生命归零后可查看本局存活时间、击杀数和等级，并重开或返回主菜单。

## Features

- 鼠标瞄准与主动射击
- 动态敌人刷新和随时间增长的敌人速度
- HP、受击无敌时间和受击闪白反馈
- 击杀、经验球、升级与五种随机强化
- 完整 HUD、开始菜单、升级菜单与结算界面
- 无外部素材的极简霓虹程序化视觉

## Engine

Godot 4.x，GDScript。项目使用 Compatibility 渲染器，适合大多数桌面环境快速打开和录制。

## Project Structure

```
scenes/     独立的游戏、角色、投射物和 UI 场景
scripts/    每个场景对应的 GDScript 逻辑
project.godot
```

## Run

在 Godot 4 Project Manager 中导入本目录的 `project.godot`，然后按 F6/F5 运行。主场景是 `scenes/main_menu.tscn`。
