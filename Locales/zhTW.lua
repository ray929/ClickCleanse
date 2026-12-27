local _, addon = ...

if GetLocale() ~= "zhTW" then return end

addon.L = {
    LEFT_CLICK     = "左鍵",
    RIGHT_CLICK    = "右鍵",
    MIDDLE_CLICK   = "中鍵",
    NO_DISPEL      = "無可用驅散",
    BINDING_FORMAT = "%s：%s",
    LOADED         = "已載入",
    ANCHOR_SET     = "停靠位置已設為%s",
    ANCHOR_NAMES   = { left = "左側", right = "右側", top = "上方", bottom = "下方" },
    SIZE_INVALID   = "方塊大小必須在 10 到 100 之間",
    SIZE_SET       = "方塊大小已設為 %d",
    REFRESHED      = "已手動重新整理",
    DEBUG_ON       = "除錯輸出已開啟",
    DEBUG_OFF      = "除錯輸出已關閉",
    TEST_IN_COMBAT = "戰鬥中，無法測試",
    TEST_START     = "開始測試",
    TEST_END       = "測試結束",
    TEST_TYPE_NAMES = {
        Magic = "魔法", Curse = "詛咒", Poison = "中毒",
        Disease = "疾病", Bleed = "流血",
    },
    RAID_ON       = "小團隊模式（10 人及以下團隊）已開啟",
    RAID_OFF      = "小團隊模式已關閉",
    RAID_DEFERRED = "戰鬥中，將於脫戰後生效",
    RAID_LOAD_ON  = "10 人小團隊模式已開啟（用 /ccl raid 關閉）",
    RAID_LOAD_OFF = "10 人小團隊模式已關閉（用 /ccl raid 開啟）",
    HELP_TITLE = "點擊驅散指令：",
    UNKNOWN_CMD = "未知指令：%s（輸入 /ccl 查看指令列表）",
    HELP_LINES = {
        "/ccl reload — 重新錨定方塊並重新整理",
        "/ccl left|right|top|bottom — 設定方塊停靠在血條的左/右/上/下方",
        "/ccl <10-100> — 設定方塊大小",
        "/ccl raid — 切換小團隊模式（10 人及以下團隊）",
        "/ccl test — 預覽驅散類型顏色",
        "/ccl debug — 切換除錯輸出",
    },
}
