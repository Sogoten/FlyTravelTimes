-- FlyTravelTimes Localization System
-- Supports: English, German, French, Spanish, Russian, Simplified Chinese, Traditional Chinese, Italian,
-- Korean, Portuguese (Brazil)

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

-- Italian (Italiano)
elseif locale == "itIT" then
    FTT.L["LOADED"] = "caricato! Usa /ftt per le opzioni."
    FTT.L["ENABLED"] = "Attivato"
    FTT.L["DISABLED"] = "Disattivato"
    FTT.L["ESTIMATE_ON"] = "Messaggi di stima attivati"
    FTT.L["ESTIMATE_OFF"] = "Messaggi di stima disattivati"
    FTT.L["POSITION_RESET"] = "Posizione ripristinata"
    FTT.L["TESTING"] = "Prova di un volo di 2 minuti"
    FTT.L["FLIGHT_TIME"] = "Tempo di volo stimato: %s"
    FTT.L["REMAINING"] = "%s rimanenti (%d%%)"
    FTT.L["CMD_HEADER"] = "comandi:"
    FTT.L["CMD_TOGGLE"] = "/ftt toggle - Attiva/disattiva l'addon"
    FTT.L["CMD_ESTIMATE"] = "/ftt estimate - Attiva/disattiva i messaggi di stima"
    FTT.L["CMD_TEST"] = "/ftt test - Prova la barra del timer"
    FTT.L["CMD_RESET"] = "/ftt reset - Ripristina la posizione della barra"
    FTT.L["CMD_LOCK"] = "/ftt lock - Blocca/sblocca la posizione della barra"
    FTT.L["CMD_FONTSIZE"] = "/ftt fontsize <6-32> - Imposta la dimensione del testo"
    FTT.L["CMD_HELP"] = "Trascina la barra per spostarla"
    FTT.L["BAR_LOCKED"] = "Barra bloccata (non può essere spostata)"
    FTT.L["BAR_UNLOCKED"] = "Barra sbloccata (trascina per spostarla)"
    FTT.L["FONT_SIZE_SET"] = "Dimensione del testo impostata a %d"
    FTT.L["FONT_SIZE_RANGE"] = "La dimensione del testo deve essere tra 6 e 32"
    FTT.L["FONT_SIZE_CURRENT"] = "Dimensione attuale del testo: %d. Uso: /ftt fontsize <6-32>"
    FTT.L["FLIGHT_LEARNED"] = "Tempo di volo registrato: %s > %s = %s"
    FTT.L["UPDATE_AVAILABLE"] = "È disponibile la versione %s (hai la %s). Aggiorna da CurseForge."
    FTT.L["CMD_RESETTIMES"] = "/ftt resettimes - Cancella i tempi di volo registrati"
    FTT.L["TIMES_RESET"] = "Tempi di volo registrati cancellati"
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
        ["itIT"] = {
            ["CMD_CONFIG"] = "/ftt config - Apri il pannello delle opzioni",
            ["OPT_SUBTITLE"] = "Impostazioni della barra di avanzamento del volo",
            ["OPT_ENABLED"] = "Attiva l'addon",
            ["OPT_ESTIMATE"] = "Mostra il tempo di volo in chat",
            ["OPT_LOCK"] = "Blocca la posizione della barra",
            ["OPT_WIDTH"] = "Larghezza della barra",
            ["OPT_HEIGHT"] = "Altezza della barra",
            ["OPT_FONTSIZE"] = "Dimensione del testo",
            ["OPT_STYLE"] = "Stile della barra",
            ["OPT_PREVIEW"] = "Anteprima barra (2 min)",
            ["OPT_RESET_POS"] = "Ripristina posizione",
            ["OPT_CLEAR_TIMES"] = "Cancella tempi registrati",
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
        ["itIT"] = {
            ["REMAINING_NOPCT"] = "%s rimanenti",
            ["ARRIVES"] = "Arrivo %s",
            ["LANDING_SOON"] = "Atterraggio tra %d secondi!",
            ["ALERT_ON"] = "Avviso di atterraggio attivato",
            ["ALERT_OFF"] = "Avviso di atterraggio disattivato",
            ["CMD_ALERT"] = "/ftt alert - Attiva/disattiva l'avviso di atterraggio",
            ["OPT_ALERT"] = "Avviso di atterraggio (suono + lampeggio)",
            ["OPT_ALERT_SECONDS"] = "Secondi di preavviso",
            ["OPT_SHOW_PERCENT"] = "Mostra la percentuale sulla barra",
            ["OPT_SHOW_ARRIVAL"] = "Mostra l'ora di arrivo",
            ["OPT_TEST_ALERT"] = "Prova avviso",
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
        ["itIT"] = {
            ["OPT_FADE"] = "Animazione in dissolvenza",
            ["OPT_TIME_FORMAT"] = "Formato del tempo",
            ["OPT_TEXTURE"] = "Texture della barra",
            ["OPT_FONT"] = "Carattere",
            ["TIME_MIN"] = "m",
            ["TIME_SEC"] = "s",
        },
    }
    translations["esMX"] = translations["esES"]

    local t = translations[locale]
    if t then
        for k, v in pairs(t) do FTT.L[k] = v end
    end
end

-- Lock / font size strings, plus Korean and Portuguese (Brazil)
do
    local translations = {
        ["deDE"] = {
            ["BAR_LOCKED"] = "Leiste gesperrt (kann nicht verschoben werden)",
            ["BAR_UNLOCKED"] = "Leiste entsperrt (zum Verschieben ziehen)",
            ["FONT_SIZE_SET"] = "Schriftgröße auf %d gesetzt",
            ["FONT_SIZE_RANGE"] = "Die Schriftgröße muss zwischen 6 und 32 liegen",
            ["FONT_SIZE_CURRENT"] = "Aktuelle Schriftgröße: %d. Nutzung: /ftt fontsize <6-32>",
            ["CMD_LOCK"] = "/ftt lock - Leistenposition sperren/entsperren",
            ["CMD_FONTSIZE"] = "/ftt fontsize <6-32> - Schriftgröße festlegen",
        },
        ["frFR"] = {
            ["BAR_LOCKED"] = "Barre verrouillée (impossible de la déplacer)",
            ["BAR_UNLOCKED"] = "Barre déverrouillée (faites glisser pour la déplacer)",
            ["FONT_SIZE_SET"] = "Taille de police réglée sur %d",
            ["FONT_SIZE_RANGE"] = "La taille de police doit être comprise entre 6 et 32",
            ["FONT_SIZE_CURRENT"] = "Taille de police actuelle : %d. Utilisation : /ftt fontsize <6-32>",
            ["CMD_LOCK"] = "/ftt lock - Verrouiller/déverrouiller la barre",
            ["CMD_FONTSIZE"] = "/ftt fontsize <6-32> - Régler la taille de la police",
        },
        ["esES"] = {
            ["BAR_LOCKED"] = "Barra bloqueada (no se puede mover)",
            ["BAR_UNLOCKED"] = "Barra desbloqueada (arrastra para moverla)",
            ["FONT_SIZE_SET"] = "Tamaño de fuente fijado en %d",
            ["FONT_SIZE_RANGE"] = "El tamaño de fuente debe estar entre 6 y 32",
            ["FONT_SIZE_CURRENT"] = "Tamaño de fuente actual: %d. Uso: /ftt fontsize <6-32>",
            ["CMD_LOCK"] = "/ftt lock - Bloquear/desbloquear la barra",
            ["CMD_FONTSIZE"] = "/ftt fontsize <6-32> - Cambiar el tamaño de fuente",
        },
        ["ruRU"] = {
            ["BAR_LOCKED"] = "Панель закреплена (перемещение невозможно)",
            ["BAR_UNLOCKED"] = "Панель откреплена (перетащите, чтобы переместить)",
            ["FONT_SIZE_SET"] = "Размер шрифта: %d",
            ["FONT_SIZE_RANGE"] = "Размер шрифта должен быть от 6 до 32",
            ["FONT_SIZE_CURRENT"] = "Текущий размер шрифта: %d. Использование: /ftt fontsize <6-32>",
            ["CMD_LOCK"] = "/ftt lock - Закрепить/открепить панель",
            ["CMD_FONTSIZE"] = "/ftt fontsize <6-32> - Задать размер шрифта",
        },
        ["zhCN"] = {
            ["BAR_LOCKED"] = "时间条已锁定（无法移动）",
            ["BAR_UNLOCKED"] = "时间条已解锁（拖动以移动）",
            ["FONT_SIZE_SET"] = "字体大小已设为 %d",
            ["FONT_SIZE_RANGE"] = "字体大小必须在 6 到 32 之间",
            ["FONT_SIZE_CURRENT"] = "当前字体大小：%d。用法：/ftt fontsize <6-32>",
            ["CMD_LOCK"] = "/ftt lock - 锁定/解锁时间条",
            ["CMD_FONTSIZE"] = "/ftt fontsize <6-32> - 设置字体大小",
        },
        ["zhTW"] = {
            ["BAR_LOCKED"] = "時間條已鎖定（無法移動）",
            ["BAR_UNLOCKED"] = "時間條已解鎖（拖曳以移動）",
            ["FONT_SIZE_SET"] = "字型大小已設為 %d",
            ["FONT_SIZE_RANGE"] = "字型大小必須介於 6 到 32 之間",
            ["FONT_SIZE_CURRENT"] = "目前字型大小：%d。用法：/ftt fontsize <6-32>",
            ["CMD_LOCK"] = "/ftt lock - 鎖定/解鎖時間條",
            ["CMD_FONTSIZE"] = "/ftt fontsize <6-32> - 設定字型大小",
        },
        ["koKR"] = {
            ["LOADED"] = "로드되었습니다! /ftt 로 설정을 여세요.",
            ["ENABLED"] = "활성화됨",
            ["DISABLED"] = "비활성화됨",
            ["ESTIMATE_ON"] = "예상 시간 메시지 활성화됨",
            ["ESTIMATE_OFF"] = "예상 시간 메시지 비활성화됨",
            ["POSITION_RESET"] = "위치가 초기화되었습니다",
            ["TESTING"] = "2분 비행 테스트 중",
            ["FLIGHT_TIME"] = "예상 비행 시간: %s",
            ["REMAINING"] = "%s 남음 (%d%%)",
            ["CMD_HEADER"] = "명령어:",
            ["CMD_TOGGLE"] = "/ftt toggle - 애드온 켜기/끄기",
            ["CMD_ESTIMATE"] = "/ftt estimate - 예상 시간 메시지 전환",
            ["CMD_TEST"] = "/ftt test - 타이머 바 테스트",
            ["CMD_RESET"] = "/ftt reset - 바 위치 초기화",
            ["CMD_HELP"] = "바를 드래그하여 이동하세요",
            ["FLIGHT_LEARNED"] = "비행 시간 기록됨: %s > %s = %s",
            ["UPDATE_AVAILABLE"] = "%s 버전이 나왔습니다 (현재 %s). CurseForge에서 업데이트하세요.",
            ["CMD_RESETTIMES"] = "/ftt resettimes - 기록된 비행 시간 삭제",
            ["TIMES_RESET"] = "기록된 비행 시간이 삭제되었습니다",
            ["CMD_CONFIG"] = "/ftt config - 설정 창 열기",
            ["OPT_SUBTITLE"] = "비행 진행 바 설정",
            ["OPT_ENABLED"] = "애드온 사용",
            ["OPT_ESTIMATE"] = "대화창에 비행 시간 표시",
            ["OPT_LOCK"] = "바 위치 잠금",
            ["OPT_WIDTH"] = "바 너비",
            ["OPT_HEIGHT"] = "바 높이",
            ["OPT_FONTSIZE"] = "글꼴 크기",
            ["OPT_STYLE"] = "바 스타일",
            ["OPT_PREVIEW"] = "바 미리보기 (2분)",
            ["OPT_RESET_POS"] = "위치 초기화",
            ["OPT_CLEAR_TIMES"] = "기록된 시간 삭제",
            ["REMAINING_NOPCT"] = "%s 남음",
            ["ARRIVES"] = "도착 %s",
            ["LANDING_SOON"] = "%d초 후 착륙!",
            ["ALERT_ON"] = "착륙 알림 활성화됨",
            ["ALERT_OFF"] = "착륙 알림 비활성화됨",
            ["CMD_ALERT"] = "/ftt alert - 착륙 알림 전환",
            ["OPT_ALERT"] = "착륙 알림 (소리 + 작업 표시줄 깜박임)",
            ["OPT_ALERT_SECONDS"] = "착륙 몇 초 전에 알림",
            ["OPT_SHOW_PERCENT"] = "바에 백분율 표시",
            ["OPT_SHOW_ARRIVAL"] = "도착 시각 표시",
            ["OPT_TEST_ALERT"] = "알림 테스트",
            ["OPT_FADE"] = "페이드 애니메이션",
            ["OPT_TIME_FORMAT"] = "시간 형식",
            ["OPT_TEXTURE"] = "바 텍스처",
            ["OPT_FONT"] = "글꼴",
            ["TIME_MIN"] = "분",
            ["TIME_SEC"] = "초",
            ["BAR_LOCKED"] = "바가 잠겼습니다 (이동 불가)",
            ["BAR_UNLOCKED"] = "바 잠금이 해제되었습니다 (드래그하여 이동)",
            ["FONT_SIZE_SET"] = "글꼴 크기가 %d(으)로 설정되었습니다",
            ["FONT_SIZE_RANGE"] = "글꼴 크기는 6에서 32 사이여야 합니다",
            ["FONT_SIZE_CURRENT"] = "현재 글꼴 크기: %d. 사용법: /ftt fontsize <6-32>",
            ["CMD_LOCK"] = "/ftt lock - 바 잠금/해제",
            ["CMD_FONTSIZE"] = "/ftt fontsize <6-32> - 글꼴 크기 설정",
        },
        ["ptBR"] = {
            ["LOADED"] = "carregado! Use /ftt para ver as opções.",
            ["ENABLED"] = "Ativado",
            ["DISABLED"] = "Desativado",
            ["ESTIMATE_ON"] = "Mensagens de estimativa ativadas",
            ["ESTIMATE_OFF"] = "Mensagens de estimativa desativadas",
            ["POSITION_RESET"] = "Posição redefinida",
            ["TESTING"] = "Testando um voo de 2 minutos",
            ["FLIGHT_TIME"] = "Tempo de voo estimado: %s",
            ["REMAINING"] = "%s restantes (%d%%)",
            ["CMD_HEADER"] = "comandos:",
            ["CMD_TOGGLE"] = "/ftt toggle - Ativar/desativar o addon",
            ["CMD_ESTIMATE"] = "/ftt estimate - Alternar mensagens de estimativa",
            ["CMD_TEST"] = "/ftt test - Testar a barra de tempo",
            ["CMD_RESET"] = "/ftt reset - Redefinir a posição da barra",
            ["CMD_HELP"] = "Arraste a barra para movê-la",
            ["FLIGHT_LEARNED"] = "Tempo de voo registrado: %s > %s = %s",
            ["UPDATE_AVAILABLE"] = "A versão %s está disponível (você tem a %s). Atualize pelo CurseForge.",
            ["CMD_RESETTIMES"] = "/ftt resettimes - Apagar os tempos de voo registrados",
            ["TIMES_RESET"] = "Tempos de voo registrados apagados",
            ["CMD_CONFIG"] = "/ftt config - Abrir o painel de opções",
            ["OPT_SUBTITLE"] = "Configurações da barra de progresso do voo",
            ["OPT_ENABLED"] = "Ativar addon",
            ["OPT_ESTIMATE"] = "Mostrar o tempo de voo no chat",
            ["OPT_LOCK"] = "Travar a posição da barra",
            ["OPT_WIDTH"] = "Largura da barra",
            ["OPT_HEIGHT"] = "Altura da barra",
            ["OPT_FONTSIZE"] = "Tamanho da fonte",
            ["OPT_STYLE"] = "Estilo da barra",
            ["OPT_PREVIEW"] = "Pré-visualizar barra (2 min)",
            ["OPT_RESET_POS"] = "Redefinir posição",
            ["OPT_CLEAR_TIMES"] = "Apagar tempos registrados",
            ["REMAINING_NOPCT"] = "%s restantes",
            ["ARRIVES"] = "Chegada %s",
            ["LANDING_SOON"] = "Pouso em %d segundos!",
            ["ALERT_ON"] = "Alerta de pouso ativado",
            ["ALERT_OFF"] = "Alerta de pouso desativado",
            ["CMD_ALERT"] = "/ftt alert - Alternar o alerta de pouso",
            ["OPT_ALERT"] = "Alerta de pouso (som + piscar na barra de tarefas)",
            ["OPT_ALERT_SECONDS"] = "Segundos de antecedência do alerta",
            ["OPT_SHOW_PERCENT"] = "Mostrar porcentagem na barra",
            ["OPT_SHOW_ARRIVAL"] = "Mostrar hora de chegada",
            ["OPT_TEST_ALERT"] = "Testar alerta",
            ["OPT_FADE"] = "Animação de esmaecimento",
            ["OPT_TIME_FORMAT"] = "Formato de tempo",
            ["OPT_TEXTURE"] = "Textura da barra",
            ["OPT_FONT"] = "Fonte",
            ["TIME_MIN"] = "m",
            ["TIME_SEC"] = "s",
            ["BAR_LOCKED"] = "Barra travada (não pode ser movida)",
            ["BAR_UNLOCKED"] = "Barra destravada (arraste para mover)",
            ["FONT_SIZE_SET"] = "Tamanho da fonte definido como %d",
            ["FONT_SIZE_RANGE"] = "O tamanho da fonte deve estar entre 6 e 32",
            ["FONT_SIZE_CURRENT"] = "Tamanho atual da fonte: %d. Uso: /ftt fontsize <6-32>",
            ["CMD_LOCK"] = "/ftt lock - Travar/destravar a barra",
            ["CMD_FONTSIZE"] = "/ftt fontsize <6-32> - Definir o tamanho da fonte",
        },
    }
    translations["esMX"] = translations["esES"]

    local t = translations[locale]
    if t then
        for k, v in pairs(t) do FTT.L[k] = v end
    end
end

-- Statistics / minimap button strings (1.3.1)
do
    local defaults = {
        ["STATS_TITLE"] = "FlyTravelTimes - Statistics",
        ["STATS_FLIGHTS"] = "Flights taken",
        ["STATS_TIME"] = "Total time in the air",
        ["STATS_AVG"] = "Average flight",
        ["STATS_LONGEST"] = "Longest flight",
        ["STATS_TOP"] = "Most flown routes",
        ["STATS_EMPTY"] = "No flights recorded yet. Take a flight!",
        ["STATS_RESET_BTN"] = "Reset stats",
        ["STATS_RESET_CONFIRM"] = "FlyTravelTimes: reset all flight statistics?",
        ["MINIMAP_HINT"] = "Left-click: statistics | Right-click: options | Drag: move",
        ["MINIMAP_SHOWN"] = "Minimap button shown",
        ["MINIMAP_HIDDEN"] = "Minimap button hidden",
        ["CMD_STATS"] = "/ftt stats - Show flight statistics",
        ["CMD_MINIMAP"] = "/ftt minimap - Show/hide the minimap button",
    }
    for k, v in pairs(defaults) do
        if FTT.L[k] == nil then FTT.L[k] = v end
    end

    local translations = {
        ["deDE"] = {
            ["STATS_TITLE"] = "FlyTravelTimes - Statistiken",
            ["STATS_FLIGHTS"] = "Flüge",
            ["STATS_TIME"] = "Gesamte Flugzeit",
            ["STATS_AVG"] = "Durchschnittlicher Flug",
            ["STATS_LONGEST"] = "Längster Flug",
            ["STATS_TOP"] = "Meistgeflogene Strecken",
            ["STATS_EMPTY"] = "Noch keine Flüge erfasst. Flieg los!",
            ["STATS_RESET_BTN"] = "Statistik löschen",
            ["STATS_RESET_CONFIRM"] = "FlyTravelTimes: alle Flugstatistiken löschen?",
            ["MINIMAP_HINT"] = "Linksklick: Statistik | Rechtsklick: Optionen | Ziehen: verschieben",
            ["MINIMAP_SHOWN"] = "Minikarten-Symbol angezeigt",
            ["MINIMAP_HIDDEN"] = "Minikarten-Symbol versteckt",
            ["CMD_STATS"] = "/ftt stats - Flugstatistik anzeigen",
            ["CMD_MINIMAP"] = "/ftt minimap - Minikarten-Symbol ein-/ausblenden",
        },
        ["frFR"] = {
            ["STATS_TITLE"] = "FlyTravelTimes - Statistiques",
            ["STATS_FLIGHTS"] = "Vols effectués",
            ["STATS_TIME"] = "Temps total en vol",
            ["STATS_AVG"] = "Vol moyen",
            ["STATS_LONGEST"] = "Vol le plus long",
            ["STATS_TOP"] = "Trajets les plus utilisés",
            ["STATS_EMPTY"] = "Aucun vol enregistré. Prenez l'air !",
            ["STATS_RESET_BTN"] = "Réinitialiser",
            ["STATS_RESET_CONFIRM"] = "FlyTravelTimes : réinitialiser toutes les statistiques de vol ?",
            ["MINIMAP_HINT"] = "Clic gauche : statistiques | Clic droit : options | Glisser : déplacer",
            ["MINIMAP_SHOWN"] = "Bouton de la minicarte affiché",
            ["MINIMAP_HIDDEN"] = "Bouton de la minicarte masqué",
            ["CMD_STATS"] = "/ftt stats - Afficher les statistiques de vol",
            ["CMD_MINIMAP"] = "/ftt minimap - Afficher/masquer le bouton de la minicarte",
        },
        ["esES"] = {
            ["STATS_TITLE"] = "FlyTravelTimes - Estadísticas",
            ["STATS_FLIGHTS"] = "Vuelos realizados",
            ["STATS_TIME"] = "Tiempo total en el aire",
            ["STATS_AVG"] = "Vuelo medio",
            ["STATS_LONGEST"] = "Vuelo más largo",
            ["STATS_TOP"] = "Rutas más voladas",
            ["STATS_EMPTY"] = "Aún no hay vuelos registrados. ¡Toma un vuelo!",
            ["STATS_RESET_BTN"] = "Reiniciar",
            ["STATS_RESET_CONFIRM"] = "FlyTravelTimes: ¿reiniciar todas las estadísticas de vuelo?",
            ["MINIMAP_HINT"] = "Clic izq.: estadísticas | Clic der.: opciones | Arrastrar: mover",
            ["MINIMAP_SHOWN"] = "Botón del minimapa mostrado",
            ["MINIMAP_HIDDEN"] = "Botón del minimapa oculto",
            ["CMD_STATS"] = "/ftt stats - Mostrar estadísticas de vuelo",
            ["CMD_MINIMAP"] = "/ftt minimap - Mostrar/ocultar el botón del minimapa",
        },
        ["ruRU"] = {
            ["STATS_TITLE"] = "FlyTravelTimes - Статистика",
            ["STATS_FLIGHTS"] = "Совершено полётов",
            ["STATS_TIME"] = "Всего времени в воздухе",
            ["STATS_AVG"] = "Средний полёт",
            ["STATS_LONGEST"] = "Самый долгий полёт",
            ["STATS_TOP"] = "Частые маршруты",
            ["STATS_EMPTY"] = "Полётов пока нет. Отправляйтесь в путь!",
            ["STATS_RESET_BTN"] = "Сбросить",
            ["STATS_RESET_CONFIRM"] = "FlyTravelTimes: сбросить всю статистику полётов?",
            ["MINIMAP_HINT"] = "ЛКМ: статистика | ПКМ: настройки | Перетащить: переместить",
            ["MINIMAP_SHOWN"] = "Кнопка у миникарты показана",
            ["MINIMAP_HIDDEN"] = "Кнопка у миникарты скрыта",
            ["CMD_STATS"] = "/ftt stats - Показать статистику полётов",
            ["CMD_MINIMAP"] = "/ftt minimap - Показать/скрыть кнопку у миникарты",
        },
        ["zhCN"] = {
            ["STATS_TITLE"] = "FlyTravelTimes - 统计",
            ["STATS_FLIGHTS"] = "飞行次数",
            ["STATS_TIME"] = "总飞行时间",
            ["STATS_AVG"] = "平均飞行时间",
            ["STATS_LONGEST"] = "最长飞行",
            ["STATS_TOP"] = "最常飞的路线",
            ["STATS_EMPTY"] = "还没有飞行记录。去飞一次吧！",
            ["STATS_RESET_BTN"] = "重置统计",
            ["STATS_RESET_CONFIRM"] = "FlyTravelTimes：重置所有飞行统计？",
            ["MINIMAP_HINT"] = "左键：统计 | 右键：选项 | 拖动：移动",
            ["MINIMAP_SHOWN"] = "已显示微缩地图按钮",
            ["MINIMAP_HIDDEN"] = "已隐藏微缩地图按钮",
            ["CMD_STATS"] = "/ftt stats - 显示飞行统计",
            ["CMD_MINIMAP"] = "/ftt minimap - 显示/隐藏微缩地图按钮",
        },
        ["zhTW"] = {
            ["STATS_TITLE"] = "FlyTravelTimes - 統計",
            ["STATS_FLIGHTS"] = "飛行次數",
            ["STATS_TIME"] = "總飛行時間",
            ["STATS_AVG"] = "平均飛行時間",
            ["STATS_LONGEST"] = "最長飛行",
            ["STATS_TOP"] = "最常飛的路線",
            ["STATS_EMPTY"] = "還沒有飛行記錄。去飛一次吧！",
            ["STATS_RESET_BTN"] = "重置統計",
            ["STATS_RESET_CONFIRM"] = "FlyTravelTimes：重置所有飛行統計？",
            ["MINIMAP_HINT"] = "左鍵：統計 | 右鍵：選項 | 拖曳：移動",
            ["MINIMAP_SHOWN"] = "已顯示小地圖按鈕",
            ["MINIMAP_HIDDEN"] = "已隱藏小地圖按鈕",
            ["CMD_STATS"] = "/ftt stats - 顯示飛行統計",
            ["CMD_MINIMAP"] = "/ftt minimap - 顯示/隱藏小地圖按鈕",
        },
        ["itIT"] = {
            ["STATS_TITLE"] = "FlyTravelTimes - Statistiche",
            ["STATS_FLIGHTS"] = "Voli effettuati",
            ["STATS_TIME"] = "Tempo totale in volo",
            ["STATS_AVG"] = "Volo medio",
            ["STATS_LONGEST"] = "Volo più lungo",
            ["STATS_TOP"] = "Rotte più usate",
            ["STATS_EMPTY"] = "Nessun volo registrato. Prendi il volo!",
            ["STATS_RESET_BTN"] = "Azzera",
            ["STATS_RESET_CONFIRM"] = "FlyTravelTimes: azzerare tutte le statistiche di volo?",
            ["MINIMAP_HINT"] = "Clic sinistro: statistiche | Clic destro: opzioni | Trascina: sposta",
            ["MINIMAP_SHOWN"] = "Pulsante della minimappa mostrato",
            ["MINIMAP_HIDDEN"] = "Pulsante della minimappa nascosto",
            ["CMD_STATS"] = "/ftt stats - Mostra le statistiche di volo",
            ["CMD_MINIMAP"] = "/ftt minimap - Mostra/nascondi il pulsante della minimappa",
        },
        ["koKR"] = {
            ["STATS_TITLE"] = "FlyTravelTimes - 통계",
            ["STATS_FLIGHTS"] = "비행 횟수",
            ["STATS_TIME"] = "총 비행 시간",
            ["STATS_AVG"] = "평균 비행 시간",
            ["STATS_LONGEST"] = "가장 긴 비행",
            ["STATS_TOP"] = "가장 많이 탄 경로",
            ["STATS_EMPTY"] = "기록된 비행이 없습니다. 비행해 보세요!",
            ["STATS_RESET_BTN"] = "통계 초기화",
            ["STATS_RESET_CONFIRM"] = "FlyTravelTimes: 모든 비행 통계를 초기화할까요?",
            ["MINIMAP_HINT"] = "좌클릭: 통계 | 우클릭: 설정 | 드래그: 이동",
            ["MINIMAP_SHOWN"] = "미니맵 버튼 표시됨",
            ["MINIMAP_HIDDEN"] = "미니맵 버튼 숨김",
            ["CMD_STATS"] = "/ftt stats - 비행 통계 보기",
            ["CMD_MINIMAP"] = "/ftt minimap - 미니맵 버튼 표시/숨김",
        },
        ["ptBR"] = {
            ["STATS_TITLE"] = "FlyTravelTimes - Estatísticas",
            ["STATS_FLIGHTS"] = "Voos realizados",
            ["STATS_TIME"] = "Tempo total no ar",
            ["STATS_AVG"] = "Voo médio",
            ["STATS_LONGEST"] = "Voo mais longo",
            ["STATS_TOP"] = "Rotas mais voadas",
            ["STATS_EMPTY"] = "Nenhum voo registrado ainda. Faça um voo!",
            ["STATS_RESET_BTN"] = "Redefinir",
            ["STATS_RESET_CONFIRM"] = "FlyTravelTimes: redefinir todas as estatísticas de voo?",
            ["MINIMAP_HINT"] = "Clique esq.: estatísticas | Clique dir.: opções | Arrastar: mover",
            ["MINIMAP_SHOWN"] = "Botão do minimapa exibido",
            ["MINIMAP_HIDDEN"] = "Botão do minimapa oculto",
            ["CMD_STATS"] = "/ftt stats - Mostrar estatísticas de voo",
            ["CMD_MINIMAP"] = "/ftt minimap - Mostrar/ocultar o botão do minimapa",
        },
    }
    translations["esMX"] = translations["esES"]

    local t = translations[locale]
    if t then
        for k, v in pairs(t) do FTT.L[k] = v end
    end
end

-- 1.3.2: learned times window
do
    local T = {
        ["deDE"] = {
            ["CMD_LEARNED"] = "/ftt learned - Gelernte Flugzeiten anzeigen",
            ["LEARNED_TITLE"] = "Gelernte Flugzeiten",
            ["LEARNED_EMPTY"] = "Noch keine Flugzeiten gelernt.",
        },
        ["frFR"] = {
            ["CMD_LEARNED"] = "/ftt learned - Afficher les temps de vol appris",
            ["LEARNED_TITLE"] = "Temps de vol appris",
            ["LEARNED_EMPTY"] = "Aucun temps de vol appris pour l'instant.",
        },
        ["esES"] = {
            ["CMD_LEARNED"] = "/ftt learned - Mostrar los tiempos de vuelo aprendidos",
            ["LEARNED_TITLE"] = "Tiempos de vuelo aprendidos",
            ["LEARNED_EMPTY"] = "Todavía no hay tiempos aprendidos.",
        },
        ["ruRU"] = {
            ["CMD_LEARNED"] = "/ftt learned - Показать изученное время полётов",
            ["LEARNED_TITLE"] = "Изученное время полётов",
            ["LEARNED_EMPTY"] = "Изученного времени пока нет.",
        },
        ["zhCN"] = {
            ["CMD_LEARNED"] = "/ftt learned - 显示已记录的飞行时间",
            ["LEARNED_TITLE"] = "已记录的飞行时间",
            ["LEARNED_EMPTY"] = "尚未记录任何飞行时间。",
        },
        ["zhTW"] = {
            ["CMD_LEARNED"] = "/ftt learned - 顯示已記錄的飛行時間",
            ["LEARNED_TITLE"] = "已記錄的飛行時間",
            ["LEARNED_EMPTY"] = "尚未記錄任何飛行時間。",
        },
        ["itIT"] = {
            ["CMD_LEARNED"] = "/ftt learned - Mostra i tempi di volo registrati",
            ["LEARNED_TITLE"] = "Tempi di volo registrati",
            ["LEARNED_EMPTY"] = "Nessun tempo di volo registrato.",
        },
        ["koKR"] = {
            ["CMD_LEARNED"] = "/ftt learned - 학습한 비행 시간 보기",
            ["LEARNED_TITLE"] = "학습한 비행 시간",
            ["LEARNED_EMPTY"] = "아직 학습한 비행 시간이 없습니다.",
        },
        ["ptBR"] = {
            ["CMD_LEARNED"] = "/ftt learned - Mostrar os tempos de voo aprendidos",
            ["LEARNED_TITLE"] = "Tempos de voo aprendidos",
            ["LEARNED_EMPTY"] = "Nenhum tempo de voo aprendido ainda.",
        },
    }
    T.esMX = T.esES
    for key, text in pairs(T[locale] or {}) do
        FTT.L[key] = text
    end
end

-- 1.3.2: remaining help lines
do
    local T = {
        ["deDE"] = {
            ["CMD_SCAN"] = "/ftt scan [auto|export|clear] - Flugpunktnamen erfassen (hilft beim Übersetzen)",
            ["CMD_FADE"] = "/ftt fade - Ein-/Ausblendanimation umschalten",
            ["CMD_TIMEFORMAT"] = "/ftt timeformat [colon|words|seconds] - Zeitformat ändern",
            ["CMD_STYLE"] = "/ftt style <name> - Leistenstil ändern",
            ["CMD_STYLELIST"] = "/ftt style list - Alle Stile anzeigen",
        },
        ["frFR"] = {
            ["CMD_SCAN"] = "/ftt scan [auto|export|clear] - Enregistrer les noms des points de vol (aide à la traduction)",
            ["CMD_FADE"] = "/ftt fade - Activer/désactiver le fondu",
            ["CMD_TIMEFORMAT"] = "/ftt timeformat [colon|words|seconds] - Changer le format de l'heure",
            ["CMD_STYLE"] = "/ftt style <name> - Changer le style de la barre",
            ["CMD_STYLELIST"] = "/ftt style list - Afficher tous les styles",
        },
        ["esES"] = {
            ["CMD_SCAN"] = "/ftt scan [auto|export|clear] - Registrar nombres de puntos de vuelo (ayuda a traducir)",
            ["CMD_FADE"] = "/ftt fade - Activar/desactivar el fundido",
            ["CMD_TIMEFORMAT"] = "/ftt timeformat [colon|words|seconds] - Cambiar el formato de tiempo",
            ["CMD_STYLE"] = "/ftt style <name> - Cambiar el estilo de la barra",
            ["CMD_STYLELIST"] = "/ftt style list - Mostrar todos los estilos",
        },
        ["ruRU"] = {
            ["CMD_SCAN"] = "/ftt scan [auto|export|clear] - Записать названия точек полёта (помощь с переводом)",
            ["CMD_FADE"] = "/ftt fade - Включить/выключить плавное появление",
            ["CMD_TIMEFORMAT"] = "/ftt timeformat [colon|words|seconds] - Изменить формат времени",
            ["CMD_STYLE"] = "/ftt style <name> - Изменить стиль панели",
            ["CMD_STYLELIST"] = "/ftt style list - Показать все стили",
        },
        ["zhCN"] = {
            ["CMD_SCAN"] = "/ftt scan [auto|export|clear] - 记录飞行点名称（帮助翻译插件）",
            ["CMD_FADE"] = "/ftt fade - 开启/关闭淡入淡出",
            ["CMD_TIMEFORMAT"] = "/ftt timeformat [colon|words|seconds] - 更改时间格式",
            ["CMD_STYLE"] = "/ftt style <name> - 更改时间条样式",
            ["CMD_STYLELIST"] = "/ftt style list - 显示所有样式",
        },
        ["zhTW"] = {
            ["CMD_SCAN"] = "/ftt scan [auto|export|clear] - 記錄飛行點名稱（協助翻譯插件）",
            ["CMD_FADE"] = "/ftt fade - 開啟/關閉淡入淡出",
            ["CMD_TIMEFORMAT"] = "/ftt timeformat [colon|words|seconds] - 變更時間格式",
            ["CMD_STYLE"] = "/ftt style <name> - 變更時間條樣式",
            ["CMD_STYLELIST"] = "/ftt style list - 顯示所有樣式",
        },
        ["itIT"] = {
            ["CMD_SCAN"] = "/ftt scan [auto|export|clear] - Registra i nomi dei punti di volo (aiuta a tradurre)",
            ["CMD_FADE"] = "/ftt fade - Attiva/disattiva la dissolvenza",
            ["CMD_TIMEFORMAT"] = "/ftt timeformat [colon|words|seconds] - Cambia il formato del tempo",
            ["CMD_STYLE"] = "/ftt style <name> - Cambia lo stile della barra",
            ["CMD_STYLELIST"] = "/ftt style list - Mostra tutti gli stili",
        },
        ["koKR"] = {
            ["CMD_SCAN"] = "/ftt scan [auto|export|clear] - 비행 지점 이름 기록 (번역에 도움)",
            ["CMD_FADE"] = "/ftt fade - 페이드 효과 켜기/끄기",
            ["CMD_TIMEFORMAT"] = "/ftt timeformat [colon|words|seconds] - 시간 표시 형식 변경",
            ["CMD_STYLE"] = "/ftt style <name> - 바 스타일 변경",
            ["CMD_STYLELIST"] = "/ftt style list - 모든 스타일 보기",
        },
        ["ptBR"] = {
            ["CMD_SCAN"] = "/ftt scan [auto|export|clear] - Registrar nomes dos pontos de voo (ajuda a traduzir)",
            ["CMD_FADE"] = "/ftt fade - Ativar/desativar o esmaecimento",
            ["CMD_TIMEFORMAT"] = "/ftt timeformat [colon|words|seconds] - Alterar o formato do tempo",
            ["CMD_STYLE"] = "/ftt style <name> - Alterar o estilo da barra",
            ["CMD_STYLELIST"] = "/ftt style list - Mostrar todos os estilos",
        },
    }
    T.esMX = T.esES
    for key, text in pairs(T[locale] or {}) do
        FTT.L[key] = text
    end
end
