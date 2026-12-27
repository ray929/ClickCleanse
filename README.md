# ClickCleanse

A clickable square beside each party member's health bar: when a dispellable debuff appears, the square lights up in the debuff's type color with a white border — one click casts the dispel on that member.

## Features

- Auto-discovers the dispels available to your current class and spec, and binds them to mouse buttons: 1 dispel → left click, 2 → left/right, 3 → left/right/middle. Re-detects automatically after spec or talent changes.
- All five squares are pre-created with their managed aura containers bound to fixed unit tokens, and visibility is driven by a secure state driver. A party member joining or leaving is reflected immediately — even in combat, where protected frames cannot be moved or shown by addon Lua. A member that joined mid-combat (and could not be anchored yet) appears in a reserved spot next to the party frames, then snaps to their own frame once combat ends.
- When a party member is clean, the square shows only a faint white mark in the center; when a dispellable debuff appears, the whole square turns the type color with a lit white border — works in combat and instances (built on the official 12.1 managed aura system, unaffected by the secret-aura restrictions).
- Debuff type color legend:

  | Type | Color | | Type | Color |
  |---|---|---|---|---|
  | Magic | Sky blue | | Disease | Yellow |
  | Curse | Purple | | Bleed | Red |
  | Poison | Green | | | |

- Shows dispel cooldowns (sweep animation and countdown numbers, covering both GCD and the real cooldown).
- Hover a square to see the party member's name (class-colored) and the current button bindings.
- Active solo or in a party; hidden in raids by default, with an optional small-raid mode (10 or fewer members) that can be toggled with `/ccl raid` (off by default). Disables itself when your spec has no dispel, at near-zero cost. Settings (square size, docking position, small-raid mode) are saved account-wide and shared across characters.

## Commands

```
/ccl                           List all commands
/ccl reload                    Re-anchor squares and refresh
/ccl left|right|top|bottom    Dock the square left/right/above/below the health bar (default left)
/ccl 10-100                   Set the square size (default 30)
/ccl raid                     Toggle small-raid mode (raids of 10 or fewer, off by default)
```

## Compatibility

- Squares anchor to each member's health bar (ERF / ElvUI / Blizzard party frames; other unit-frame addons usually auto-detected). Squares that cannot be anchored yet (e.g. a member who joined mid-combat) stay in a reserved column beside the party frames until the next out-of-combat refresh.
- Works in parties (including solo); hidden in raids by default. With small-raid mode enabled (default off), a raid of 10 or fewer members also gets a square for every member (bound to raid1–raid10).
- Also supports **World of Warcraft: Forever** (interfaces 16001 / 16002): its Vanilla ruleset uses its own dispel spell list (e.g. Cleanse, Cure Poison, Dispel Magic, Felhunter's Devour Magic).

## Credits

The implementation of this addon references the following addons — many thanks to their authors:

- [Decursive](https://www.curseforge.com/wow/addons/decursive) — referenced for the managed aura overlay (AuraContainer) approach.
- [SmartDeBuff](https://www.curseforge.com/wow/addons/smartdebuff) — referenced for the dispel-type color mapping (ColorCurve).
- Ayije_CDM — referenced for the DurationObject-based cooldown rendering.
- ActionbarEnhanced — referenced for the countdown-number font technique.

The unit frame addon the author uses: Ellesmere Raid Frames.

## Note

This addon was made for the author's personal convenience; features follow personal needs and long-term maintenance is not guaranteed.

---

# 点击驱散 ClickCleanse

队友血条旁的可点击小方块：出现可驱散减益时，方块变成对应类型的颜色并亮起白色描边，点击即对该队友施放驱散。

## 功能

- 自动识别你当前职业、专精可用的驱散技能并绑定到鼠标键：1 个技能绑左键，2 个绑左/右键，3 个绑左/右/中键；切换专精或天赋后自动重新识别。
- 5 个方块与各自的托管光环容器在登录时就预建好，并永久绑定固定的 unit token；显隐交给安全状态驱动。队友加入/退出即刻生效——战斗中同样有效（战斗中 Lua 无法移动或显示受保护按钮）。战斗中加入、还来不及挂靠的队友，方块会先出现在队伍框旁的预留列，脱战后自动吸附到他的血条旁。
- 队友身上没有可驱散减益时，方块只显示中央一圈淡白色印记；出现可驱散减益时整块变色并亮起白色外描边，战斗中、副本内同样有效（基于 12.1 官方托管光环方案，不受保密光环限制）。
- 减益类型颜色图例：

  | 类型 | 颜色 | | 类型 | 颜色 |
  |---|---|---|---|---|
  | 魔法 | 天蓝 | | 疾病 | 明黄 |
  | 诅咒 | 亮紫 | | 流血 | 明红 |
  | 中毒 | 亮绿 | | | |

- 显示驱散技能冷却（转圈动画与倒计时数字，公共冷却和真实冷却都会显示）。
- 悬停方块可查看队友姓名（按职业染色）与当前的按键绑定。
- 单人与小队中启用；团队默认隐藏，可用 `/ccl raid` 开启小团队模式（10 人及以下团队，默认关闭），开启后为每名团员提供方块。当前专精没有驱散能力时自动停用，几乎不占用任何资源。设置（方块大小、停靠位置、小团队模式）保存在账号下，所有角色共享。

## 指令

```
/ccl                          显示命令列表
/ccl reload                   重新锚定方块并刷新
/ccl left|right|top|bottom    设置方块相对血条的停靠位置（默认 left）
/ccl 10-100                   设置方块大小（默认 30）
/ccl raid                     切换小团队模式（10 人及以下团队，默认关闭）
```

## 兼容性

- 方块贴在各队员血条旁（ERF / ElvUI / 暴雪队伍框，其他单位框架插件通常也能自动识别）。暂时挂不上框的（例如战斗中加入的新队友）会停在队伍框旁的预留列，下一次脱战刷新自动吸附。
- 小队（含单人）中默认启用；团队默认隐藏。开启小团队模式（默认关闭）后，10 人及以下的团队也会为每名团员（raid1–raid10）显示方块。
- 同时支持**魔兽世界：永恒（WoW Forever）**（界面版本 16001 / 16002）：其香草规则使用独立的驱散技能表（清洁术、驱毒术、驱散魔法、地狱犬的吞噬魔法等）。

## 致谢

本插件的实现参考了以下插件，感谢它们的作者：

- [Decursive](https://www.curseforge.com/wow/addons/decursive) — 托管光环容器（AuraContainer）方案
- [SmartDeBuff](https://www.curseforge.com/wow/addons/smartdebuff) — 驱散类型颜色映射（ColorCurve）方案
- Ayije_CDM — 冷却的 DurationObject 引擎渲染方案
- ActionbarEnhanced — 倒计时数字字体的应用技巧

作者自用的单位框架插件：Ellesmere Raid Frames。

## 说明

本插件为作者个人游玩方便而制作，功能以自身需求为准，不承诺长期维护。
