import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

ApplicationWindow {
    id: win
    width: 1500; height: 940
    minimumWidth: 1120; minimumHeight: 740
    visible: true
    title: "FILYA"
    color: darkMode ? "#0a0911" : "#f4f1fa"

    property bool darkMode: true
    property string accent: "#a78bfa"
    property string language: "ru"
    property string activePage: "home"
    property string pendingPage: "home"
    property real pageOpacity: 1
    property int uiFontSize: 13
    property bool compact: false

    function tr(ru, en) { return language === "ru" ? ru : en }
    function bg() { return darkMode ? "#0a0911" : "#f4f1fa" }
    function panel() { return darkMode ? "#c21d1928" : "#d9ffffff" }
    function panelSolid() { return darkMode ? "#191625" : "#ffffff" }
    function panel2() { return darkMode ? "#29243a" : "#eee9f5" }
    function stroke() { return darkMode ? "#55ffffff" : "#65a89ab8" }
    function fg() { return darkMode ? "#f7f3ff" : "#211a30" }
    function muted() { return darkMode ? "#aaa1bd" : "#777083" }

    function navigate(page) {
        if (page === activePage) return
        pendingPage = page
        pageOpacity = 0
        switchTimer.restart()
    }
    Timer {
        id: switchTimer
        interval: 135
        repeat: false
        onTriggered: {
            activePage = pendingPage
            pageOpacity = 0
            fadeIn.restart()
        }
    }
    Timer {
        id: fadeIn
        interval: 25
        repeat: false
        onTriggered: pageOpacity = 1
    }

    Rectangle {
        anchors.fill: parent
        color: bg()
        gradient: Gradient {
            GradientStop { position: 0; color: darkMode ? "#11101c" : "#f8f5ff" }
            GradientStop { position: 1; color: darkMode ? "#09080f" : "#eae5f4" }
        }
    }
    // Ambient blurred-looking light fields, made from translucent layered shapes.
    Rectangle {
        width: 520; height: 520; radius: 260
        x: win.width - 620; y: -250
        color: "#267f55d9"
        opacity: darkMode ? 0.26 : 0.14
        Behavior on x { NumberAnimation { duration: 900; easing.type: Easing.InOutCubic } }
    }
    Rectangle {
        width: 420; height: 420; radius: 210
        x: -220; y: win.height - 430
        color: "#244a9fff"
        opacity: darkMode ? 0.18 : 0.10
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // Glass sidebar
        Rectangle {
            Layout.preferredWidth: 254
            Layout.fillHeight: true
            color: darkMode ? "#d9161420" : "#ccece8f4"
            border.width: 1
            border.color: stroke()
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 18
                spacing: 13
                RowLayout {
                    spacing: 11
                    Rectangle {
                        width: 44; height: 44; radius: 15
                        gradient: Gradient {
                            GradientStop { position: 0; color: "#c5aaff" }
                            GradientStop { position: 1; color: "#7046c8" }
                        }
                        Rectangle { anchors.fill: parent; anchors.margins: 1; radius: 14; color: "transparent"; border.color: "#88ffffff" }
                        Text { anchors.centerIn: parent; text: "F"; color: "white"; font.pixelSize: 27; font.bold: true }
                    }
                    Column {
                        Text { text: "FILYA"; color: fg(); font.pixelSize: 22; font.bold: true; font.letterSpacing: 1.5 }
                        Text { text: "DESKTOP STUDIO"; color: muted(); font.pixelSize: 8; font.letterSpacing: 2 }
                    }
                }
                Rectangle { Layout.fillWidth: true; height: 1; color: stroke() }
                Text { text: tr("РАБОЧЕЕ ПРОСТРАНСТВО","WORKSPACE"); color: muted(); font.pixelSize: 9; font.bold: true; font.letterSpacing: 1.6; leftPadding: 8 }
                Repeater {
                    model: [
                        ["home","⌂","Главная","Home"],
                        ["catalog","▦","Каталог","Discover"],
                        ["fonts","Aa","Шрифты","Typography"],
                        ["appearance","◈","Оформление","Appearance"],
                        ["system","⌘","Система","System"],
                        ["backups","↶","Резервные копии","Backups"]
                    ]
                    delegate: Rectangle {
                        Layout.fillWidth: true
                        height: 45; radius: 13
                        color: activePage === modelData[0] ? "#55a78bfa" : "transparent"
                        border.width: activePage === modelData[0] ? 1 : 0
                        border.color: "#88c8b3ff"
                        scale: navMouse.containsMouse ? 1.025 : 1
                        Behavior on scale { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } }
                        Behavior on color { ColorAnimation { duration: 180 } }
                        RowLayout {
                            anchors.fill: parent; anchors.leftMargin: 13; anchors.rightMargin: 10
                            Text { text: modelData[1]; color: activePage === modelData[0] ? "#d8c6ff" : muted(); font.pixelSize: 20; Layout.preferredWidth: 28 }
                            Text { text: tr(modelData[2], modelData[3]); color: fg(); font.pixelSize: 13; font.weight: activePage === modelData[0] ? Font.DemiBold : Font.Normal; Layout.fillWidth: true }
                            Text { text: activePage === modelData[0] ? "•" : ""; color: "#d0baff"; font.pixelSize: 18 }
                        }
                        MouseArea { id: navMouse; anchors.fill: parent; hoverEnabled: true; onClicked: navigate(modelData[0]) }
                    }
                }
                Item { Layout.fillHeight: true }
                Rectangle {
                    Layout.fillWidth: true; height: 76; radius: 15
                    color: panel()
                    border.color: stroke()
                    RowLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 10
                        Rectangle { width: 34; height: 34; radius: 11; color: "#3328b879"; border.color: "#6689e0b0"
                            Text { anchors.centerIn: parent; text: "✓"; color: "#8fe0b0"; font.bold: true }
                        }
                        Column {
                            Text { text: "Arch Linux"; color: fg(); font.bold: true; font.pixelSize: 12 }
                            Text { text: tr("Окружение обнаружено","Environment detected"); color: muted(); font.pixelSize: 9 }
                        }
                    }
                }
                Text { text: "FILYA 0.4 • PREVIEW"; color: muted(); font.pixelSize: 9; Layout.alignment: Qt.AlignHCenter }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 0
            Rectangle {
                Layout.fillWidth: true; height: 76
                color: darkMode ? "#aa15121f" : "#bbffffff"
                border.color: stroke()
                RowLayout {
                    anchors.fill: parent; anchors.leftMargin: 28; anchors.rightMargin: 28
                    Column {
                        Text { text: pageTitle(); color: fg(); font.pixelSize: 21; font.bold: true }
                        Text { text: tr("Центр персонализации Linux","Linux personalization studio"); color: muted(); font.pixelSize: 10 }
                    }
                    Item { Layout.fillWidth: true }
                    Rectangle {
                        Layout.preferredWidth: 265; height: 39; radius: 12
                        color: panel(); border.color: stroke()
                        RowLayout {
                            anchors.fill: parent; anchors.leftMargin: 12; anchors.rightMargin: 10
                            Text { text: "⌕"; color: muted(); font.pixelSize: 21 }
                            TextField {
                                Layout.fillWidth: true
                                placeholderText: tr("Поиск тем и настроек…","Search themes and settings…")
                                color: fg(); font.pixelSize: 11
                                background: Item {}
                            }
                        }
                    }
                    Rectangle {
                        width: 40; height: 40; radius: 13; color: panel(); border.color: stroke()
                        Text { anchors.centerIn: parent; text: darkMode ? "☼" : "☾"; color: fg(); font.pixelSize: 19 }
                        scale: themeMouse.containsMouse ? 1.08 : 1
                        Behavior on scale { NumberAnimation { duration: 160 } }
                        MouseArea { id: themeMouse; anchors.fill: parent; hoverEnabled: true; onClicked: darkMode = !darkMode }
                    }
                    Rectangle {
                        width: 40; height: 40; radius: 13; color: panel(); border.color: stroke()
                        Text { anchors.centerIn: parent; text: language === "ru" ? "RU" : "EN"; color: fg(); font.pixelSize: 11; font.bold: true }
                        MouseArea { anchors.fill: parent; onClicked: language = language === "ru" ? "en" : "ru" }
                    }
                }
            }

            Flickable {
                Layout.fillWidth: true; Layout.fillHeight: true
                clip: true; contentWidth: availableWidth; contentHeight: content.implicitHeight + 70
                ColumnLayout {
                    id: content
                    width: parent.width - 56; x: 28; y: 25; spacing: 20
                    opacity: pageOpacity
                    scale: pageOpacity > 0.5 ? 1 : 0.985
                    Behavior on opacity { NumberAnimation { duration: 210; easing.type: Easing.OutCubic } }
                    Behavior on scale { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } }
                    Loader {
                        Layout.fillWidth: true
                        sourceComponent: activePage === "home" ? homePage :
                                         activePage === "fonts" ? fontsPage :
                                         activePage === "appearance" ? appearancePage :
                                         activePage === "system" ? systemPage :
                                         activePage === "backups" ? backupsPage : catalogPage
                    }
                }
            }
        }
    }

    function pageTitle() {
        if (activePage === "home") return tr("Главная", "Home")
        if (activePage === "catalog") return tr("Каталог оформления", "Discover")
        if (activePage === "fonts") return tr("Шрифты", "Typography")
        if (activePage === "appearance") return tr("Оформление FILYA", "FILYA appearance")
        if (activePage === "system") return tr("Системные модули", "System modules")
        return tr("Резервные копии", "Backups")
    }

    component GlassCard: Rectangle {
        radius: 18
        color: panel()
        border.color: stroke()
        border.width: 1
        Rectangle { anchors.fill: parent; anchors.margins: 1; radius: parent.radius-1; color: "transparent"; border.color: darkMode ? "#18ffffff" : "#77ffffff" }
    }

    Component {
        id: homePage
        ColumnLayout {
            spacing: 20
            Item {
                Layout.fillWidth: true; height: 250
                Rectangle { anchors.fill: parent; anchors.topMargin: 9; anchors.leftMargin: 4; radius: 25; color: "#55000000" }
                Rectangle {
                    anchors.fill: parent; radius: 25
                    gradient: Gradient {
                        GradientStop { position: 0; color: "#51347e" }
                        GradientStop { position: 0.55; color: "#292044" }
                        GradientStop { position: 1; color: "#171421" }
                    }
                    border.color: "#66d9c7ff"
                    Rectangle { anchors.fill: parent; radius: 25; color: "transparent"; border.color: "#33ffffff" }
                    Rectangle { width: 300; height: 300; radius: 150; x: parent.width-330; y: -110; color: "#228f70d5" }
                    Rectangle { width: 190; height: 190; radius: 95; x: parent.width-250; y: 15; color: "#228f70d5"; border.color: "#55ffffff"
                        SequentialAnimation on rotation {
                            loops: Animation.Infinite
                            NumberAnimation {
                                from: -12
                                to: 12
                                duration: 5000
                                easing.type: Easing.InOutSine
                            }
                            NumberAnimation {
                                from: 12
                                to: -12
                                duration: 5000
                                easing.type: Easing.InOutSine
                            }
                        }
                    }
                    RowLayout {
                        anchors.fill: parent; anchors.margins: 30
                        ColumnLayout {
                            Layout.fillWidth: true; spacing: 12
                            Text { text: tr("Твой Linux.\nТвой стиль.","Your Linux.\nYour style."); color: "white"; font.pixelSize: 34; font.bold: true; lineHeight: 1.05 }
                            Text { text: tr("Создай рабочее пространство, которое выглядит именно так, как ты хочешь.","Build a desktop that looks exactly the way you want."); color: "#e0d5f3"; font.pixelSize: 13; wrapMode: Text.WordWrap; Layout.maximumWidth: 490 }
                            Button {
                                text: tr("Исследовать каталог  →","Explore catalog  →")
                                onClicked: navigate("catalog")
                                background: Rectangle { radius: 11; color: "#b79aff" }
                                contentItem: Text { text: parent.text; color: "#21152f"; font.bold: true; font.pixelSize: 12; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                            }
                        }
                        Item { Layout.preferredWidth: 210; Layout.fillHeight: true
                            Rectangle { width: 150; height: 150; radius: 35; anchors.centerIn: parent; rotation: -9
                                gradient: Gradient { GradientStop { position: 0; color: "#c4aaff" } GradientStop { position: 1; color: "#7548c8" } }
                                border.color: "#aaffffff"
                                Rectangle { anchors.fill: parent; anchors.margins: 9; radius: 27; color: "transparent"; border.color: "#77ffffff" }
                                Text { anchors.centerIn: parent; text: "F"; color: "white"; font.pixelSize: 100; font.bold: true }
                                SequentialAnimation on rotation {
                                    loops: Animation.Infinite
                                    NumberAnimation {
                                        to: 4
                                        duration: 3600
                                        easing.type: Easing.InOutSine
                                    }
                                    NumberAnimation {
                                        to: -9
                                        duration: 3600
                                        easing.type: Easing.InOutSine
                                    }
                                }
                            }
                        }
                    }
                }
            }
            Text { text: tr("Быстрый доступ","Quick access"); color: fg(); font.pixelSize: 18; font.bold: true }
            GridLayout {
                Layout.fillWidth: true; columns: 3; columnSpacing: 13; rowSpacing: 13
                Repeater {
                    model: [
                        ["◈","Темы и оформление","Themes & appearance","catalog"],
                        ["Aa","Каталог шрифтов","Font library","fonts"],
                        ["⌘","Системные модули","System modules","system"],
                        ["▧","Обои и блокировка","Wallpapers & lock screen","catalog"],
                        ["♫","Звуки и эффекты","Sounds & effects","catalog"],
                        ["↶","Резервные копии","Backups","backups"]
                    ]
                    delegate: Item {
                        Layout.fillWidth: true; Layout.preferredHeight: 112
                        Rectangle { anchors.fill: parent; anchors.topMargin: 5; anchors.leftMargin: 2; radius: 17; color: "#33000000" }
                        Rectangle {
                            id: quickCard; anchors.fill: parent; radius: 17
                            color: panel(); border.color: stroke()
                            scale: quickMouse.containsMouse ? 1.035 : 1
                            y: quickMouse.containsMouse ? -3 : 0
                            Behavior on scale { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
                            Behavior on y { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
                            RowLayout {
                                anchors.fill: parent; anchors.margins: 15; spacing: 12
                                Rectangle { width: 44; height: 44; radius: 14; color: "#33a78bfa"; border.color: "#668f70db"
                                    Text { anchors.centerIn: parent; text: modelData[0]; color: accent; font.pixelSize: 21 }
                                }
                                Column {
                                    Layout.fillWidth: true
                                    Text { text: tr(modelData[1], modelData[2]); color: fg(); font.bold: true; font.pixelSize: 12 }
                                    Text { text: tr("Открыть раздел","Open section"); color: muted(); font.pixelSize: 10 }
                                }
                                Text { text: "↗"; color: muted(); font.pixelSize: 17 }
                            }
                            MouseArea { id: quickMouse; anchors.fill: parent; hoverEnabled: true; onClicked: navigate(modelData[3]) }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: catalogPage
        ColumnLayout {
            Text { text: tr("Выбери, что хочешь изменить","Choose what you want to customize"); color: fg(); font.pixelSize: 18; font.bold: true }
            GridLayout {
                Layout.fillWidth: true; columns: 3; columnSpacing: 13; rowSpacing: 13
                Repeater {
                    model: [
                        ["▧","Обои рабочего стола","Wallpapers","Фоны и коллекции обоев","Wallpapers and collections"],
                        ["◈","GTK и Qt темы","GTK & Qt themes","Оформление приложений","Application styling"],
                        ["✥","Иконки и курсоры","Icons & cursors","Наборы значков и указателей","Icon and cursor packs"],
                        ["▣","Экран блокировки","Lock screen","Hyprlock, Swaylock и DE","Hyprlock, Swaylock and DE"],
                        ["▤","Панели и доки","Panels & docks","Панели, доки, виджеты","Panels, docks, widgets"],
                        ["⏻","Загрузка и вход","Boot & login","GRUB, Plymouth, SDDM","GRUB, Plymouth, SDDM"],
                        ["⌘","Терминал","Terminal","Alacritty, Kitty, Foot","Alacritty, Kitty, Foot"],
                        ["{ }","Редакторы","Editors","Neovim, VS Code, Helix","Neovim, VS Code, Helix"],
                        ["♫","Звуки","Sounds","Схемы и уведомления","Schemes and notifications"]
                    ]
                    delegate: Item {
                        Layout.fillWidth: true; Layout.preferredHeight: 142
                        Rectangle { anchors.fill: parent; anchors.topMargin: 5; radius: 17; color: "#33000000" }
                        Rectangle {
                            id: catCard; anchors.fill: parent; radius: 17; color: panel(); border.color: stroke()
                            scale: catMouse.containsMouse ? 1.025 : 1
                            Behavior on scale { NumberAnimation { duration: 170; easing.type: Easing.OutCubic } }
                            ColumnLayout {
                                anchors.fill: parent; anchors.margins: 16; spacing: 8
                                Text { text: modelData[0]; color: accent; font.pixelSize: 24 }
                                Text { text: tr(modelData[1], modelData[2]); color: fg(); font.bold: true; font.pixelSize: 13 }
                                Text { text: tr(modelData[3], modelData[4]); color: muted(); font.pixelSize: 10; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                            }
                            MouseArea { id: catMouse; anchors.fill: parent; hoverEnabled: true }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: fontsPage
        ColumnLayout {
            Text { text: tr("Шрифты с поддержкой кириллицы и латиницы","Fonts with Cyrillic and Latin support"); color: muted(); font.pixelSize: 12 }
            GridLayout {
                Layout.fillWidth: true; columns: 3; columnSpacing: 13; rowSpacing: 13
                Repeater {
                    model: [["Inter","UI / Cyrillic"],["Noto Sans","Многоязычный"],["PT Sans","Русский интерфейс"],["Golos Text","Кириллица"],["Manrope","Современный UI"],["JetBrains Mono","Код и терминал"],["Fira Code","Лигатуры"],["Cascadia Code","Терминал"],["IBM Plex Sans","Документы"],["Ubuntu","Linux desktop"],["Roboto","Универсальный"],["Source Code Pro","Моноширинный"]]
                    delegate: Rectangle {
                        Layout.fillWidth: true; height: 112; radius: 16; color: panel(); border.color: stroke()
                        scale: fontMouse.containsMouse ? 1.025 : 1
                        Behavior on scale { NumberAnimation { duration: 160 } }
                        ColumnLayout {
                            anchors.fill: parent; anchors.margins: 14; spacing: 5
                            Text { text: modelData[0]; color: fg(); font.pixelSize: 19; font.bold: true }
                            Text { text: modelData[1]; color: muted(); font.pixelSize: 10 }
                            Text { text: "Привет, FILYA!  Aa  123"; color: accent; font.pixelSize: 13 }
                        }
                        MouseArea { id: fontMouse; anchors.fill: parent; hoverEnabled: true }
                    }
                }
            }
        }
    }

    Component {
        id: appearancePage
        ColumnLayout {
            Text { text: tr("Настрой внешний вид самой FILYA","Personalize FILYA itself"); color: muted(); font.pixelSize: 12 }
            Rectangle {
                Layout.fillWidth: true; radius: 18; color: panel(); border.color: stroke()
                implicitHeight: settingsColumn.implicitHeight + 36
                ColumnLayout {
                    id: settingsColumn; anchors.fill: parent; anchors.margins: 20; spacing: 15
                    Text { text: tr("Тема приложения","Application theme"); color: fg(); font.bold: true }
                    RowLayout {
                        Repeater {
                            model: [["Midnight","Midnight"],["Light","Light"],["System","System"]]
                            delegate: Button {
                                text: modelData[0]
                                onClicked: darkMode = modelData[0] !== "Light"
                                background: Rectangle { radius: 10; color: darkMode === (modelData[0] !== "Light") ? "#66a78bfa" : panel2(); border.color: stroke() }
                                contentItem: Text { text: parent.text; color: fg(); font.pixelSize: 11; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                            }
                        }
                    }
                    Text { text: tr("Акцентный цвет","Accent color"); color: fg(); font.bold: true }
                    RowLayout {
                        Repeater {
                            model: ["#a78bfa","#65a5ff","#42c9a5","#f19a70","#e77db4","#e0bd68"]
                            delegate: Rectangle {
                                width: 34; height: 34; radius: 17; color: modelData
                                border.width: accent === modelData ? 3 : 0; border.color: fg()
                                scale: colorMouse.containsMouse ? 1.15 : 1
                                Behavior on scale { NumberAnimation { duration: 140 } }
                                MouseArea { id: colorMouse; anchors.fill: parent; hoverEnabled: true; onClicked: accent = modelData }
                            }
                        }
                    }
                    Text { text: tr("Язык интерфейса","Interface language"); color: fg(); font.bold: true }
                    ComboBox { Layout.fillWidth: true; model: ["Русский","English"]; currentIndex: language === "ru" ? 0 : 1; onActivated: language = currentIndex === 0 ? "ru" : "en" }
                    Text { text: tr("Размер интерфейсного шрифта","UI font size"); color: fg(); font.bold: true }
                    Slider { Layout.fillWidth: true; from: 11; to: 19; value: uiFontSize; onMoved: uiFontSize = Math.round(value) }
                    Text { text: uiFontSize + " px  •  " + tr("Предпросмотр текста","Text preview"); color: accent; font.pixelSize: uiFontSize }
                }
            }
        }
    }

    Component {
        id: systemPage
        ColumnLayout {
            Rectangle {
                Layout.fillWidth: true; radius: 18; color: panel(); border.color: stroke()
                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 20; spacing: 10
                    Text { text: tr("Совместимость и системные модули","Compatibility and system modules"); color: fg(); font.pixelSize: 17; font.bold: true }
                    Text { text: "Arch Linux • GNOME • KDE Plasma • Xfce • Hyprland • Sway"; color: accent; font.pixelSize: 12 }
                    Text { text: tr("GRUB, Plymouth, SDDM/GDM, udev и DKMS требуют отдельной проверки, резервной копии и подтверждения администратора. Они не изменяются автоматически в демонстрационной сборке.","GRUB, Plymouth, SDDM/GDM, udev and DKMS need dedicated checks, backups and administrator approval. They are not modified automatically in this preview build."); color: muted(); wrapMode: Text.WordWrap; Layout.fillWidth: true }
                }
            }
        }
    }

    Component {
        id: backupsPage
        ColumnLayout {
            Rectangle {
                Layout.fillWidth: true; radius: 18; color: panel(); border.color: stroke()
                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 20; spacing: 12
                    Text { text: tr("Резервные копии конфигураций","Configuration backups"); color: fg(); font.pixelSize: 17; font.bold: true }
                    Text { text: "~/.config  •  ~/.local/share  •  ~/.themes  •  ~/.local/share/icons"; color: muted(); wrapMode: Text.WordWrap }
                    Text { text: tr("Перед применением системных тем FILYA должна сохранять исходные файлы и предоставлять понятный откат.","Before applying system themes, FILYA should preserve original files and provide a clear rollback."); color: muted(); wrapMode: Text.WordWrap }
                    Button { text: tr("Создать копию (демо)","Create backup (demo)") }
                }
            }
        }
    }
}
