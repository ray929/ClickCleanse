local _, addon = ...

if GetLocale() ~= "zhCN" then return end

addon.L = {
    LEFT_CLICK     = "左键",
    RIGHT_CLICK    = "右键",
    MIDDLE_CLICK   = "中键",
    NO_DISPEL      = "无可用驱散",
    BINDING_FORMAT = "%s：%s",
    LOADED         = "已加载",
    ANCHOR_SET     = "停靠位置已设为%s",
    ANCHOR_NAMES   = { left = "左侧", right = "右侧", top = "上方", bottom = "下方" },
    SIZE_INVALID   = "方块大小必须在 10 到 100 之间",
    SIZE_SET       = "方块大小已设为 %d",
    REFRESHED      = "已手动刷新",
    DEBUG_ON       = "调试输出已开启",
    DEBUG_OFF      = "调试输出已关闭",
    TEST_IN_COMBAT = "战斗中，无法测试",
    TEST_START     = "开始测试",
    TEST_END       = "测试结束",
    TEST_TYPE_NAMES = {
        Magic = "魔法", Curse = "诅咒", Poison = "中毒",
        Disease = "疾病", Bleed = "流血",
    },
    RAID_ON       = "小团队模式（10 人及以下团队）已开启",
    RAID_OFF      = "小团队模式已关闭",
    RAID_DEFERRED = "战斗中，将在脱战后生效",
    RAID_LOAD_ON  = "10 人小团队模式已开启（用 /ccl raid 关闭）",
    RAID_LOAD_OFF = "10 人小团队模式已关闭（用 /ccl raid 开启）",
    HELP_TITLE = "点击驱散命令：",
    UNKNOWN_CMD = "未知命令：%s（输入 /ccl 查看命令列表）",
    HELP_LINES = {
        "/ccl reload — 重新锚定方块并刷新",
        "/ccl left|right|top|bottom — 设置方块停靠在血条的左/右/上/下方",
        "/ccl <10-100> — 设置方块大小",
        "/ccl raid — 切换小团队模式（10 人及以下团队）",
        "/ccl test — 预览驱散类型颜色",
        "/ccl debug — 切换调试输出",
    },
}
