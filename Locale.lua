-- FlyTravelTimes Localization System
-- Supports: English, German, French, Spanish, Russian, Simplified Chinese, Traditional Chinese, Greek

FlyTravelTimes = FlyTravelTimes or {}
local FTT = FlyTravelTimes

-- Get client locale
local locale = GetLocale()

-- Default strings (English)
FTT.L = {
    -- Addon name
    ["ADDON_NAME"] = "FlyTravelTimes",
    
    -- Messages
    ["LOADED"] = "loaded! Use /ftt for options.",
    ["ENABLED"] = "Enabled",
    ["DISABLED"] = "Disabled",
    ["ESTIMATE_ON"] = "Estimate messages enabled",
    ["ESTIMATE_OFF"] = "Estimate messages disabled",
    ["POSITION_RESET"] = "Position reset",
    ["TESTING"] = "Testing 2 minute flight",
    ["FLIGHT_TIME"] = "Estimated flight time: %s",
    ["REMAINING"] = "%s remaining (%d%%)",
    
    -- Commands help
    ["CMD_HEADER"] = "commands:",
    ["CMD_TOGGLE"] = "/ftt toggle - Enable/disable addon",
    ["CMD_ESTIMATE"] = "/ftt estimate - Toggle estimate messages",
    ["CMD_TEST"] = "/ftt test - Test the timer bar",
    ["CMD_RESET"] = "/ftt reset - Reset bar position",
    ["CMD_LOCK"] = "/ftt lock - Lock/unlock the bar position",
    ["CMD_FONTSIZE"] = "/ftt fontsize <6-32> - Set font size",
    ["CMD_HELP"] = "Drag the bar to move it",
    
    -- Lock / font size
    ["BAR_LOCKED"] = "Bar locked (cannot be moved)",
    ["BAR_UNLOCKED"] = "Bar unlocked (drag to move)",
    ["FONT_SIZE_SET"] = "Font size set to %d",
    ["FONT_SIZE_RANGE"] = "Font size must be between 6 and 32",
    ["FONT_SIZE_CURRENT"] = "Current font size: %d. Usage: /ftt fontsize <6-32>",

    -- Learned flight times
    ["FLIGHT_LEARNED"] = "Learned flight time: %s > %s = %s",
    ["UPDATE_AVAILABLE"] = "Version %s is available (you have %s). Update on CurseForge.",
    ["CMD_RESETTIMES"] = "/ftt resettimes - Clear learned flight times",
    ["TIMES_RESET"] = "Learned flight times cleared",
}

-- German (Deutsch)
if locale == "deDE" then
    FTT.L["LOADED"] = "geladen! Nutze /ftt für Optionen."
    FTT.L["ENABLED"] = "Aktiviert"
    FTT.L["DISABLED"] = "Deaktiviert"
    FTT.L["ESTIMATE_ON"] = "Zeitschätzungen aktiviert"
    FTT.L["ESTIMATE_OFF"] = "Zeitschätzungen deaktiviert"
    FTT.L["POSITION_RESET"] = "Position zurückgesetzt"
    FTT.L["TESTING"] = "Teste 2-Minuten-Flug"
    FTT.L["FLIGHT_TIME"] = "Geschätzte Flugzeit: %s"
    FTT.L["REMAINING"] = "%s verbleibend (%d%%)"
    FTT.L["CMD_HEADER"] = "Befehle:"
    FTT.L["CMD_TOGGLE"] = "/ftt toggle - Addon aktivieren/deaktivieren"
    FTT.L["CMD_ESTIMATE"] = "/ftt estimate - Zeitschätzungen umschalten"
    FTT.L["CMD_TEST"] = "/ftt test - Timer-Leiste testen"
    FTT.L["CMD_RESET"] = "/ftt reset - Position zurücksetzen"
    FTT.L["CMD_HELP"] = "Ziehe die Leiste, um sie zu verschieben"
    FTT.L["FLIGHT_LEARNED"] = "Flugzeit gelernt: %s > %s = %s"
    FTT.L["UPDATE_AVAILABLE"] = "Version %s ist verfügbar (du hast %s). Aktualisiere auf CurseForge."
    FTT.L["CMD_RESETTIMES"] = "/ftt resettimes - Gelernte Flugzeiten löschen"
    FTT.L["TIMES_RESET"] = "Gelernte Flugzeiten gelöscht"

-- French (Français)
elseif locale == "frFR" then
    FTT.L["LOADED"] = "chargé ! Utilisez /ftt pour les options."
    FTT.L["ENABLED"] = "Activé"
    FTT.L["DISABLED"] = "Désactivé"
    FTT.L["ESTIMATE_ON"] = "Messages d'estimation activés"
    FTT.L["ESTIMATE_OFF"] = "Messages d'estimation désactivés"
    FTT.L["POSITION_RESET"] = "Position réinitialisée"
    FTT.L["TESTING"] = "Test d'un vol de 2 minutes"
    FTT.L["FLIGHT_TIME"] = "Temps de vol estimé : %s"
    FTT.L["REMAINING"] = "%s restant (%d%%)"
    FTT.L["CMD_HEADER"] = "commandes :"
    FTT.L["CMD_TOGGLE"] = "/ftt toggle - Activer/désactiver l'addon"
    FTT.L["CMD_ESTIMATE"] = "/ftt estimate - Basculer les messages d'estimation"
    FTT.L["CMD_TEST"] = "/ftt test - Tester la barre de temps"
    FTT.L["CMD_RESET"] = "/ftt reset - Réinitialiser la position"
    FTT.L["CMD_HELP"] = "Faites glisser la barre pour la déplacer"
    FTT.L["FLIGHT_LEARNED"] = "Temps de vol enregistré : %s > %s = %s"
    FTT.L["UPDATE_AVAILABLE"] = "La version %s est disponible (vous avez la %s). Mettez à jour sur CurseForge."
    FTT.L["CMD_RESETTIMES"] = "/ftt resettimes - Effacer les temps de vol enregistrés"
    FTT.L["TIMES_RESET"] = "Temps de vol enregistrés effacés"

-- Spanish (Español)
elseif locale == "esES" or locale == "esMX" then
    FTT.L["LOADED"] = "¡cargado! Usa /ftt para opciones."
    FTT.L["ENABLED"] = "Activado"
    FTT.L["DISABLED"] = "Desactivado"
    FTT.L["ESTIMATE_ON"] = "Mensajes de estimación activados"
    FTT.L["ESTIMATE_OFF"] = "Mensajes de estimación desactivados"
    FTT.L["POSITION_RESET"] = "Posición restablecida"
    FTT.L["TESTING"] = "Probando vuelo de 2 minutos"
    FTT.L["FLIGHT_TIME"] = "Tiempo de vuelo estimado: %s"
    FTT.L["REMAINING"] = "%s restante (%d%%)"
    FTT.L["CMD_HEADER"] = "comandos:"
    FTT.L["CMD_TOGGLE"] = "/ftt toggle - Activar/desactivar addon"
    FTT.L["CMD_ESTIMATE"] = "/ftt estimate - Alternar mensajes de estimación"
    FTT.L["CMD_TEST"] = "/ftt test - Probar la barra de tiempo"
    FTT.L["CMD_RESET"] = "/ftt reset - Restablecer posición"
    FTT.L["CMD_HELP"] = "Arrastra la barra para moverla"
    FTT.L["FLIGHT_LEARNED"] = "Tiempo de vuelo aprendido: %s > %s = %s"
    FTT.L["UPDATE_AVAILABLE"] = "La versión %s está disponible (tienes la %s). Actualiza en CurseForge."
    FTT.L["CMD_RESETTIMES"] = "/ftt resettimes - Borrar tiempos de vuelo aprendidos"
    FTT.L["TIMES_RESET"] = "Tiempos de vuelo aprendidos borrados"

-- Russian (Русский)
elseif locale == "ruRU" then
    FTT.L["LOADED"] = "загружен! Используйте /ftt для настроек."
    FTT.L["ENABLED"] = "Включено"
    FTT.L["DISABLED"] = "Выключено"
    FTT.L["ESTIMATE_ON"] = "Сообщения о времени включены"
    FTT.L["ESTIMATE_OFF"] = "Сообщения о времени выключены"
    FTT.L["POSITION_RESET"] = "Позиция сброшена"
    FTT.L["TESTING"] = "Тестирование 2-минутного полёта"
    FTT.L["FLIGHT_TIME"] = "Ориентировочное время полёта: %s"
    FTT.L["REMAINING"] = "%s осталось (%d%%)"
    FTT.L["CMD_HEADER"] = "команды:"
    FTT.L["CMD_TOGGLE"] = "/ftt toggle - Включить/выключить аддон"
    FTT.L["CMD_ESTIMATE"] = "/ftt estimate - Переключить сообщения о времени"
    FTT.L["CMD_TEST"] = "/ftt test - Проверить панель таймера"
    FTT.L["CMD_RESET"] = "/ftt reset - Сбросить позицию"
    FTT.L["CMD_HELP"] = "Перетащите панель, чтобы переместить её"
    FTT.L["FLIGHT_LEARNED"] = "Время полёта сохранено: %s > %s = %s"
    FTT.L["UPDATE_AVAILABLE"] = "Доступна версия %s (у вас %s). Обновите на CurseForge."
    FTT.L["CMD_RESETTIMES"] = "/ftt resettimes - Очистить сохранённое время полётов"
    FTT.L["TIMES_RESET"] = "Сохранённое время полётов очищено"

-- Simplified Chinese (简体中文)
elseif locale == "zhCN" then
    FTT.L["LOADED"] = "已加载！使用 /ftt 打开设置。"
    FTT.L["ENABLED"] = "已启用"
    FTT.L["DISABLED"] = "已禁用"
    FTT.L["ESTIMATE_ON"] = "估计信息已启用"
    FTT.L["ESTIMATE_OFF"] = "估计信息已禁用"
    FTT.L["POSITION_RESET"] = "位置已重置"
    FTT.L["TESTING"] = "测试2分钟飞行"
    FTT.L["FLIGHT_TIME"] = "预计飞行时间：%s"
    FTT.L["REMAINING"] = "剩余 %s (%d%%)"
    FTT.L["CMD_HEADER"] = "命令："
    FTT.L["CMD_TOGGLE"] = "/ftt toggle - 启用/禁用插件"
    FTT.L["CMD_ESTIMATE"] = "/ftt estimate - 切换估计信息"
    FTT.L["CMD_TEST"] = "/ftt test - 测试时间条"
    FTT.L["CMD_RESET"] = "/ftt reset - 重置位置"
    FTT.L["CMD_HELP"] = "拖动条以移动位置"
    FTT.L["FLIGHT_LEARNED"] = "已记录飞行时间：%s > %s = %s"
    FTT.L["UPDATE_AVAILABLE"] = "有新版本 %s 可用（当前版本 %s）。请在 CurseForge 更新。"
    FTT.L["CMD_RESETTIMES"] = "/ftt resettimes - 清除已记录的飞行时间"
    FTT.L["TIMES_RESET"] = "已清除记录的飞行时间"

-- Traditional Chinese (繁體中文)
elseif locale == "zhTW" then
    FTT.L["LOADED"] = "已載入！請使用 /ftt 開啟選項。"
    FTT.L["ENABLED"] = "已啟用"
    FTT.L["DISABLED"] = "已停用"
    FTT.L["ESTIMATE_ON"] = "預估訊息已啟用"
    FTT.L["ESTIMATE_OFF"] = "預估訊息已停用"
    FTT.L["POSITION_RESET"] = "位置已重置"
    FTT.L["TESTING"] = "測試2分鐘飛行"
    FTT.L["FLIGHT_TIME"] = "預估飛行時間：%s"
    FTT.L["REMAINING"] = "剩餘 %s (%d%%)"
    FTT.L["CMD_HEADER"] = "指令："
    FTT.L["CMD_TOGGLE"] = "/ftt toggle - 啟用/停用插件"
    FTT.L["CMD_ESTIMATE"] = "/ftt estimate - 切換預估訊息"
    FTT.L["CMD_TEST"] = "/ftt test - 測試時間條"
    FTT.L["CMD_RESET"] = "/ftt reset - 重置位置"
    FTT.L["CMD_HELP"] = "拖曳時間條以移動位置"
    FTT.L["FLIGHT_LEARNED"] = "已記錄飛行時間：%s > %s = %s"
    FTT.L["UPDATE_AVAILABLE"] = "有新版本 %s 可用（目前版本 %s）。請至 CurseForge 更新。"
    FTT.L["CMD_RESETTIMES"] = "/ftt resettimes - 清除已記錄的飛行時間"
    FTT.L["TIMES_RESET"] = "已清除記錄的飛行時間"

-- Greek (Ελληνικά)
elseif locale == "elGR" then
    FTT.L["LOADED"] = "φορτώθηκε! Χρησιμοποίησε /ftt για επιλογές."
    FTT.L["ENABLED"] = "Ενεργοποιημένο"
    FTT.L["DISABLED"] = "Απενεργοποιημένο"
    FTT.L["ESTIMATE_ON"] = "Μηνύματα εκτίμησης ενεργοποιημένα"
    FTT.L["ESTIMATE_OFF"] = "Μηνύματα εκτίμησης απενεργοποιημένα"
    FTT.L["POSITION_RESET"] = "Επαναφορά θέσης"
    FTT.L["TESTING"] = "Δοκιμή πτήσης 2 λεπτών"
    FTT.L["FLIGHT_TIME"] = "Εκτιμώμενος χρόνος πτήσης: %s"
    FTT.L["REMAINING"] = "%s απομένουν (%d%%)"
    FTT.L["CMD_HEADER"] = "εντολές:"
    FTT.L["CMD_TOGGLE"] = "/ftt toggle - Ενεργοποίηση/απενεργοποίηση addon"
    FTT.L["CMD_ESTIMATE"] = "/ftt estimate - Εναλλαγή μηνυμάτων εκτίμησης"
    FTT.L["CMD_TEST"] = "/ftt test - Δοκιμή της μπάρας χρόνου"
    FTT.L["CMD_RESET"] = "/ftt reset - Επαναφορά θέσης μπάρας"
    FTT.L["CMD_HELP"] = "Σύρε τη μπάρα για να τη μετακινήσεις"
    FTT.L["FLIGHT_LEARNED"] = "Καταγράφηκε χρόνος πτήσης: %s > %s = %s"
    FTT.L["UPDATE_AVAILABLE"] = "Διατίθεται η έκδοση %s (έχεις την %s). Ενημέρωσε από το CurseForge."
    FTT.L["CMD_RESETTIMES"] = "/ftt resettimes - Διαγραφή καταγεγραμμένων χρόνων πτήσης"
    FTT.L["TIMES_RESET"] = "Οι καταγεγραμμένοι χρόνοι πτήσης διαγράφηκαν"
end


-- Options panel strings (English defaults, then per-locale overrides)
do
    local defaults = {
        ["CMD_CONFIG"] = "/ftt config - Open the options panel",
        ["OPT_SUBTITLE"] = "Flight progress bar settings",
        ["OPT_ENABLED"] = "Enable addon",
        ["OPT_ESTIMATE"] = "Show flight time in chat",
        ["OPT_LOCK"] = "Lock bar position",
        ["OPT_WIDTH"] = "Bar width",
        ["OPT_HEIGHT"] = "Bar height",
        ["OPT_FONTSIZE"] = "Font size",
        ["OPT_STYLE"] = "Bar style",
        ["OPT_PREVIEW"] = "Preview bar (2 min)",
        ["OPT_RESET_POS"] = "Reset position",
        ["OPT_CLEAR_TIMES"] = "Clear learned times",
    }
    for k, v in pairs(defaults) do
        if FTT.L[k] == nil then FTT.L[k] = v end
    end

    local translations = {
        ["deDE"] = {
            ["CMD_CONFIG"] = "/ftt config - Optionsfenster öffnen",
            ["OPT_SUBTITLE"] = "Einstellungen der Flug-Fortschrittsleiste",
            ["OPT_ENABLED"] = "Addon aktivieren",
            ["OPT_ESTIMATE"] = "Flugzeit im Chat anzeigen",
            ["OPT_LOCK"] = "Leistenposition sperren",
            ["OPT_WIDTH"] = "Leistenbreite",
            ["OPT_HEIGHT"] = "Leistenhöhe",
            ["OPT_FONTSIZE"] = "Schriftgröße",
            ["OPT_STYLE"] = "Leistenstil",
            ["OPT_PREVIEW"] = "Leiste testen (2 Min.)",
            ["OPT_RESET_POS"] = "Position zurücksetzen",
            ["OPT_CLEAR_TIMES"] = "Gelernte Zeiten löschen",
        },
        ["frFR"] = {
            ["CMD_CONFIG"] = "/ftt config - Ouvrir le panneau d'options",
            ["OPT_SUBTITLE"] = "Paramètres de la barre de progression du vol",
            ["OPT_ENABLED"] = "Activer l'addon",
            ["OPT_ESTIMATE"] = "Afficher le temps de vol dans le chat",
            ["OPT_LOCK"] = "Verrouiller la position de la barre",
            ["OPT_WIDTH"] = "Largeur de la barre",
            ["OPT_HEIGHT"] = "Hauteur de la barre",
            ["OPT_FONTSIZE"] = "Taille de la police",
            ["OPT_STYLE"] = "Style de la barre",
            ["OPT_PREVIEW"] = "Tester la barre (2 min)",
            ["OPT_RESET_POS"] = "Réinitialiser la position",
            ["OPT_CLEAR_TIMES"] = "Effacer les temps appris",
        },
        ["esES"] = {
            ["CMD_CONFIG"] = "/ftt config - Abrir el panel de opciones",
            ["OPT_SUBTITLE"] = "Ajustes de la barra de progreso del vuelo",
            ["OPT_ENABLED"] = "Activar addon",
            ["OPT_ESTIMATE"] = "Mostrar tiempo de vuelo en el chat",
            ["OPT_LOCK"] = "Bloquear posición de la barra",
            ["OPT_WIDTH"] = "Ancho de la barra",
            ["OPT_HEIGHT"] = "Alto de la barra",
            ["OPT_FONTSIZE"] = "Tamaño de fuente",
            ["OPT_STYLE"] = "Estilo de la barra",
            ["OPT_PREVIEW"] = "Probar barra (2 min)",
            ["OPT_RESET_POS"] = "Restablecer posición",
            ["OPT_CLEAR_TIMES"] = "Borrar tiempos aprendidos",
        },
        ["ruRU"] = {
            ["CMD_CONFIG"] = "/ftt config - Открыть панель настроек",
            ["OPT_SUBTITLE"] = "Настройки полосы прогресса полёта",
            ["OPT_ENABLED"] = "Включить аддон",
            ["OPT_ESTIMATE"] = "Показывать время полёта в чате",
            ["OPT_LOCK"] = "Закрепить положение панели",
            ["OPT_WIDTH"] = "Ширина панели",
            ["OPT_HEIGHT"] = "Высота панели",
            ["OPT_FONTSIZE"] = "Размер шрифта",
            ["OPT_STYLE"] = "Стиль панели",
            ["OPT_PREVIEW"] = "Проверить панель (2 мин)",
            ["OPT_RESET_POS"] = "Сбросить позицию",
            ["OPT_CLEAR_TIMES"] = "Очистить измеренное время",
        },
        ["zhCN"] = {
            ["CMD_CONFIG"] = "/ftt config - 打开设置面板",
            ["OPT_SUBTITLE"] = "飞行进度条设置",
            ["OPT_ENABLED"] = "启用插件",
            ["OPT_ESTIMATE"] = "在聊天中显示飞行时间",
            ["OPT_LOCK"] = "锁定时间条位置",
            ["OPT_WIDTH"] = "时间条宽度",
            ["OPT_HEIGHT"] = "时间条高度",
            ["OPT_FONTSIZE"] = "字体大小",
            ["OPT_STYLE"] = "时间条样式",
            ["OPT_PREVIEW"] = "预览时间条（2分钟）",
            ["OPT_RESET_POS"] = "重置位置",
            ["OPT_CLEAR_TIMES"] = "清除已记录时间",
        },
        ["zhTW"] = {
            ["CMD_CONFIG"] = "/ftt config - 開啟設定面板",
            ["OPT_SUBTITLE"] = "飛行進度條設定",
            ["OPT_ENABLED"] = "啟用插件",
            ["OPT_ESTIMATE"] = "在聊天中顯示飛行時間",
            ["OPT_LOCK"] = "鎖定時間條位置",
            ["OPT_WIDTH"] = "時間條寬度",
            ["OPT_HEIGHT"] = "時間條高度",
            ["OPT_FONTSIZE"] = "字體大小",
            ["OPT_STYLE"] = "時間條樣式",
            ["OPT_PREVIEW"] = "預覽時間條（2分鐘）",
            ["OPT_RESET_POS"] = "重置位置",
            ["OPT_CLEAR_TIMES"] = "清除已記錄時間",
        },
        ["elGR"] = {
            ["CMD_CONFIG"] = "/ftt config - Άνοιγμα πίνακα επιλογών",
            ["OPT_SUBTITLE"] = "Ρυθμίσεις μπάρας προόδου πτήσης",
            ["OPT_ENABLED"] = "Ενεργοποίηση addon",
            ["OPT_ESTIMATE"] = "Εμφάνιση χρόνου πτήσης στο chat",
            ["OPT_LOCK"] = "Κλείδωμα θέσης μπάρας",
            ["OPT_WIDTH"] = "Πλάτος μπάρας",
            ["OPT_HEIGHT"] = "Ύψος μπάρας",
            ["OPT_FONTSIZE"] = "Μέγεθος γραμματοσειράς",
            ["OPT_STYLE"] = "Στυλ μπάρας",
            ["OPT_PREVIEW"] = "Δοκιμή μπάρας (2 λεπτά)",
            ["OPT_RESET_POS"] = "Επαναφορά θέσης",
            ["OPT_CLEAR_TIMES"] = "Διαγραφή μαθημένων χρόνων",
        },
    }
    translations["esMX"] = translations["esES"]

    local t = translations[locale]
    if t then
        for k, v in pairs(t) do FTT.L[k] = v end
    end
end

-- Landing alert / bar text strings (English defaults, then per-locale overrides)
do
    local defaults = {
        ["REMAINING_NOPCT"] = "%s remaining",
        ["ARRIVES"] = "Arrives %s",
        ["LANDING_SOON"] = "Landing in %d seconds!",
        ["ALERT_ON"] = "Landing alert enabled",
        ["ALERT_OFF"] = "Landing alert disabled",
        ["CMD_ALERT"] = "/ftt alert - Toggle landing alert",
        ["OPT_ALERT"] = "Landing alert (sound + taskbar flash)",
        ["OPT_ALERT_SECONDS"] = "Alert seconds before landing",
        ["OPT_SHOW_PERCENT"] = "Show percentage on bar",
        ["OPT_SHOW_ARRIVAL"] = "Show arrival time (clock)",
        ["OPT_TEST_ALERT"] = "Test alert",
    }
    for k, v in pairs(defaults) do
        if FTT.L[k] == nil then FTT.L[k] = v end
    end

    local translations = {
        ["deDE"] = {
            ["REMAINING_NOPCT"] = "%s verbleibend",
            ["ARRIVES"] = "Ankunft %s",
            ["LANDING_SOON"] = "Landung in %d Sekunden!",
            ["ALERT_ON"] = "Landewarnung aktiviert",
            ["ALERT_OFF"] = "Landewarnung deaktiviert",
            ["CMD_ALERT"] = "/ftt alert - Landewarnung umschalten",
            ["OPT_ALERT"] = "Landewarnung (Ton + Taskleisten-Blinken)",
            ["OPT_ALERT_SECONDS"] = "Sekunden vor der Landung",
            ["OPT_SHOW_PERCENT"] = "Prozentanzeige auf der Leiste",
            ["OPT_SHOW_ARRIVAL"] = "Ankunftszeit anzeigen (Uhrzeit)",
            ["OPT_TEST_ALERT"] = "Warnung testen",
        },
        ["frFR"] = {
            ["REMAINING_NOPCT"] = "%s restant",
            ["ARRIVES"] = "Arrivée %s",
            ["LANDING_SOON"] = "Atterrissage dans %d secondes !",
            ["ALERT_ON"] = "Alerte d'atterrissage activée",
            ["ALERT_OFF"] = "Alerte d'atterrissage désactivée",
            ["CMD_ALERT"] = "/ftt alert - Basculer l'alerte d'atterrissage",
            ["OPT_ALERT"] = "Alerte d'atterrissage (son + clignotement)",
            ["OPT_ALERT_SECONDS"] = "Secondes avant l'atterrissage",
            ["OPT_SHOW_PERCENT"] = "Afficher le pourcentage sur la barre",
            ["OPT_SHOW_ARRIVAL"] = "Afficher l'heure d'arrivée",
            ["OPT_TEST_ALERT"] = "Tester l'alerte",
        },
        ["esES"] = {
            ["REMAINING_NOPCT"] = "%s restante",
            ["ARRIVES"] = "Llegada %s",
            ["LANDING_SOON"] = "¡Aterrizaje en %d segundos!",
            ["ALERT_ON"] = "Alerta de aterrizaje activada",
            ["ALERT_OFF"] = "Alerta de aterrizaje desactivada",
            ["CMD_ALERT"] = "/ftt alert - Alternar alerta de aterrizaje",
            ["OPT_ALERT"] = "Alerta de aterrizaje (sonido + parpadeo)",
            ["OPT_ALERT_SECONDS"] = "Segundos antes del aterrizaje",
            ["OPT_SHOW_PERCENT"] = "Mostrar porcentaje en la barra",
            ["OPT_SHOW_ARRIVAL"] = "Mostrar hora de llegada",
            ["OPT_TEST_ALERT"] = "Probar alerta",
        },
        ["ruRU"] = {
            ["REMAINING_NOPCT"] = "%s осталось",
            ["ARRIVES"] = "Прибытие %s",
            ["LANDING_SOON"] = "Посадка через %d сек.!",
            ["ALERT_ON"] = "Оповещение о посадке включено",
            ["ALERT_OFF"] = "Оповещение о посадке выключено",
            ["CMD_ALERT"] = "/ftt alert - Переключить оповещение о посадке",
            ["OPT_ALERT"] = "Оповещение о посадке (звук + мигание)",
            ["OPT_ALERT_SECONDS"] = "Секунд до посадки",
            ["OPT_SHOW_PERCENT"] = "Показывать проценты на панели",
            ["OPT_SHOW_ARRIVAL"] = "Показывать время прибытия",
            ["OPT_TEST_ALERT"] = "Проверить оповещение",
        },
        ["zhCN"] = {
            ["REMAINING_NOPCT"] = "剩余 %s",
            ["ARRIVES"] = "到达 %s",
            ["LANDING_SOON"] = "%d秒后降落！",
            ["ALERT_ON"] = "降落提醒已启用",
            ["ALERT_OFF"] = "降落提醒已禁用",
            ["CMD_ALERT"] = "/ftt alert - 切换降落提醒",
            ["OPT_ALERT"] = "降落提醒（声音 + 任务栏闪烁）",
            ["OPT_ALERT_SECONDS"] = "降落前提醒秒数",
            ["OPT_SHOW_PERCENT"] = "在时间条上显示百分比",
            ["OPT_SHOW_ARRIVAL"] = "显示到达时间（时钟）",
            ["OPT_TEST_ALERT"] = "测试提醒",
        },
        ["zhTW"] = {
            ["REMAINING_NOPCT"] = "剩餘 %s",
            ["ARRIVES"] = "抵達 %s",
            ["LANDING_SOON"] = "%d秒後降落！",
            ["ALERT_ON"] = "降落提醒已啟用",
            ["ALERT_OFF"] = "降落提醒已停用",
            ["CMD_ALERT"] = "/ftt alert - 切換降落提醒",
            ["OPT_ALERT"] = "降落提醒（聲音 + 工作列閃爍）",
            ["OPT_ALERT_SECONDS"] = "降落前提醒秒數",
            ["OPT_SHOW_PERCENT"] = "在時間條上顯示百分比",
            ["OPT_SHOW_ARRIVAL"] = "顯示抵達時間（時鐘）",
            ["OPT_TEST_ALERT"] = "測試提醒",
        },
        ["elGR"] = {
            ["REMAINING_NOPCT"] = "%s απομένουν",
            ["ARRIVES"] = "Άφιξη %s",
            ["LANDING_SOON"] = "Προσγείωση σε %d δευτερόλεπτα!",
            ["ALERT_ON"] = "Ειδοποίηση προσγείωσης ενεργοποιημένη",
            ["ALERT_OFF"] = "Ειδοποίηση προσγείωσης απενεργοποιημένη",
            ["CMD_ALERT"] = "/ftt alert - Εναλλαγή ειδοποίησης προσγείωσης",
            ["OPT_ALERT"] = "Ειδοποίηση προσγείωσης (ήχος + αναλαμπή)",
            ["OPT_ALERT_SECONDS"] = "Δευτερόλεπτα πριν την προσγείωση",
            ["OPT_SHOW_PERCENT"] = "Εμφάνιση ποσοστού στη μπάρα",
            ["OPT_SHOW_ARRIVAL"] = "Εμφάνιση ώρας άφιξης",
            ["OPT_TEST_ALERT"] = "Δοκιμή ειδοποίησης",
        },
    }
    translations["esMX"] = translations["esES"]

    local t = translations[locale]
    if t then
        for k, v in pairs(t) do FTT.L[k] = v end
    end
end

-- 1.2.2 strings: fade animation, time format, texture / font pickers
do
    local defaults = {
        ["OPT_FADE"] = "Fade animation",
        ["OPT_TIME_FORMAT"] = "Time format",
        ["OPT_TEXTURE"] = "Bar texture",
        ["OPT_FONT"] = "Font",
        ["TIME_MIN"] = "m",
        ["TIME_SEC"] = "s",
    }
    for k, v in pairs(defaults) do
        if FTT.L[k] == nil then FTT.L[k] = v end
    end

    local translations = {
        ["deDE"] = {
            ["OPT_FADE"] = "Ein-/Ausblenden animieren",
            ["OPT_TIME_FORMAT"] = "Zeitformat",
            ["OPT_TEXTURE"] = "Leistentextur",
            ["OPT_FONT"] = "Schriftart",
            ["TIME_MIN"] = "Min",
            ["TIME_SEC"] = "Sek",
        },
        ["frFR"] = {
            ["OPT_FADE"] = "Animation de fondu",
            ["OPT_TIME_FORMAT"] = "Format de l'heure",
            ["OPT_TEXTURE"] = "Texture de la barre",
            ["OPT_FONT"] = "Police",
            ["TIME_MIN"] = "min",
            ["TIME_SEC"] = "s",
        },
        ["esES"] = {
            ["OPT_FADE"] = "Animación de desvanecido",
            ["OPT_TIME_FORMAT"] = "Formato de tiempo",
            ["OPT_TEXTURE"] = "Textura de la barra",
            ["OPT_FONT"] = "Fuente",
            ["TIME_MIN"] = "m",
            ["TIME_SEC"] = "s",
        },
        ["ruRU"] = {
            ["OPT_FADE"] = "Плавное появление и исчезновение",
            ["OPT_TIME_FORMAT"] = "Формат времени",
            ["OPT_TEXTURE"] = "Текстура панели",
            ["OPT_FONT"] = "Шрифт",
            ["TIME_MIN"] = "мин",
            ["TIME_SEC"] = "с",
        },
        ["zhCN"] = {
            ["OPT_FADE"] = "淡入淡出动画",
            ["OPT_TIME_FORMAT"] = "时间格式",
            ["OPT_TEXTURE"] = "时间条材质",
            ["OPT_FONT"] = "字体",
            ["TIME_MIN"] = "分",
            ["TIME_SEC"] = "秒",
        },
        ["zhTW"] = {
            ["OPT_FADE"] = "淡入淡出動畫",
            ["OPT_TIME_FORMAT"] = "時間格式",
            ["OPT_TEXTURE"] = "時間條材質",
            ["OPT_FONT"] = "字型",
            ["TIME_MIN"] = "分",
            ["TIME_SEC"] = "秒",
        },
        ["elGR"] = {
            ["OPT_FADE"] = "Animation σταδιακής εμφάνισης",
            ["OPT_TIME_FORMAT"] = "Μορφή χρόνου",
            ["OPT_TEXTURE"] = "Υφή μπάρας",
            ["OPT_FONT"] = "Γραμματοσειρά",
            ["TIME_MIN"] = "λ",
            ["TIME_SEC"] = "δ",
        },
    }
    translations["esMX"] = translations["esES"]

    local t = translations[locale]
    if t then
        for k, v in pairs(t) do FTT.L[k] = v end
    end
end
