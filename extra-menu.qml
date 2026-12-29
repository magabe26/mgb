import QtQuick 2.6
import QtQuick.Window 2.2
import Qt.labs.settings 1.0

Rectangle {
    id: root
    color: christmasMode ? "#0b3d2e" : "#004d4d"

    // ── Krismasi ─────────────────────────────────────────────────────────
    // Mapambo yanawaka yenyewe kuanzia 1 Desemba hadi 6 Januari.
    // Ili kuyalazimisha: weka christmasMode: true  au  false
    readonly property date today: new Date()
    property bool christmasMode: today.getMonth() === 11
                                 || (today.getMonth() === 0 && today.getDate() <= 6)
    readonly property int newYear: today.getMonth() === 11 ? today.getFullYear() + 1
                                                           : today.getFullYear()
    readonly property var lightColors: ["#ff3b3b", "#ffd54a", "#3ddc6f", "#4aa8ff"]
    property int lightPhase: 0

    Timer {
        interval: 550
        repeat: true
        running: root.christmasMode && root.visible
        onTriggered: root.lightPhase = (root.lightPhase + 1) % 3
    }

    function christmasTitle() {
        var m = today.getMonth(), d = today.getDate();
        if (m === 0)  return "Heri ya Mwaka Mpya " + newYear + "! 🎉";
        if (d < 24)   return "Siku " + (25 - d) + " kabla ya Krismasi 🎄";
        if (d === 24) return "Kesho ni Krismasi! 🎄";
        if (d === 25) return "Krismasi Njema! 🎄";
        if (d === 26) return "Heri ya Boxing Day! 🎁";
        return "Karibu Mwaka Mpya " + newYear + "! 🎉";
    }

    // ── Menu items ────────────────────────────────────────────────────────
    readonly property var extraMenu: [
        
        {
            text: "Upakiaji",
            icon: "fa::cog",
            cmd1: "upakiaji",
            cmd2: "",
            section: "content"
        },
        
        {
            text: "Tujifunze Sayansi",
            icon: "fa::eyedropper",
            cmd1: "#imageDialog;https://raw.githubusercontent.com/magabe26/mgb/master/Ads/tujifunze-sayansi.png;#showGoogleAd;0.98;0.5;500",
            cmd2: "#imageDialog;https://raw.githubusercontent.com/magabe26/mgb/master/Ads/sayansi-3.png;#showGoogleAd;0.98;0.5;500",
            section: "content"
        },



       {
            text: "Tujifunze sayansi na teknolojia",
            icon: "fa::laptop",
            cmd1: "#openApp;MagabeLab.qml;https://raw.githubusercontent.com/magabe26/mgb/refs/heads/master/;Tafadhali subiri;dependency.txt;#;2;1;0.3;",
            cmd2: "",
            section: "content"
        },

        
        {
            text: "Pima uwezo wa akili yako sasa",
            icon: "fa::hourglass",
            cmd1: "#openApp;IQTest.qml;https://raw.githubusercontent.com/magabe26/mgb/refs/heads/master/;Please wait!;dependencies.txt;#;2;1;1;100;",
            cmd2: "",
            section: "links"
        },
        {
            text: "Cheza mchezo wa neno",
            icon: "fa::gamepad",
            cmd1: "#openApp;NenoGame.qml;https://raw.githubusercontent.com/magabe26/mgb/refs/heads/master/;Please wait;dependencies.txt;#;2;1;1;600;",
            cmd2: "",
            section: "links"
        },
        {
            text: "Cheza mchezo wa nyoka",
            icon: "fa::gamepad",
            cmd1: "#openApp;Snake.qml;https://raw.githubusercontent.com/magabe26/mgb/refs/heads/master/;Please wait!;dependencies.txt;#;2;1;1;100;",
            cmd2: "",
            section: "links"
        },

{
            text: "Kamusi • Dictionary",
            icon: "fa::book",
            cmd1: "#openApp;kamusi.qml;https://raw.githubusercontent.com/magabe26/mgb/refs/heads/master/kamusi/;Tafadhali subiri;dependency.txt;#;2;1;1;100;",
            cmd2: "",
            section: "content"
        },

{
            text: "Kama vitufe vya chini havionekani (Samsung)",
            icon: "fa::info",
            cmd1: "#imageDialog;https://raw.githubusercontent.com/magabe26/mgb/refs/heads/master/Ads/hide-navigation-buttons.jpg;#showGoogleAd;1;0.8;500",
            cmd2: "",
            section: "links"
        },
        

    ]

    // ── Helpers ───────────────────────────────────────────────────────────
    function getIconSource(name, color) {
        return "image://iconprovider/iconname:" + name + "*color:" + color;
    }

    function executeCommand(cmd, argv) {
        loader.executeCommand(cmd, argv);
        nectaMainResultsPageDownloaderHtmlToXmlConveterAndSaver.closeSavedResultsDialog();
        n3ctaQmlConnectionsPipe.doCloseMenu();
    }

    // ── Ad system (ported from tztourism.qml) ────────────────────────────
    //
    // adsPool  — list of Component ids, one per ad
    // adsLang  — parallel list of "en" | "sw" | "both"
    //
    // To add a client ad:
    //   1. Create  Component { id: adClientX … }  below
    //   2. Append it to adsPool
    //   3. Append its lang at the same index in adsLang
    // ─────────────────────────────────────────────────────────────────────
    property var adsPool: [ adOwnerEN, adOwnerSW, adDaftari, adKikoba, adMichango, adDuka, adKuku, adDaftari, adKikoba, adMichango, adDuka, adKuku ]
    property var adsLang: [ "en",      "sw",      "sw", "sw", "sw", "sw", "sw", "sw", "sw", "sw", "sw", "sw" ]

    property int adRandomSeed: Math.floor(Math.random() * 9999)

    // Show the next ad every 20 seconds
    Timer {
        interval: 20000
        repeat: true
        running: true
        onTriggered: {
            root.adRandomSeed += 1;
        }
    }

    // Pick an ad index matching the supplied language ("en" | "sw")
    function pickAd(language) {
        var pool = [];
        for (var i = 0; i < adsPool.length; i++) {
            var l = (adsLang[i] !== undefined) ? adsLang[i] : "both";
            if (l === language || l === "both") {
                pool.push(i);
            }
        }
        if (pool.length === 0) return -1;
        return pool[root.adRandomSeed % pool.length];
    }

    // Detect host app context (mirrors tztourism helpers)
    function isPrimaryResultsApp() {
        return (typeof n3ctaApp !== "undefined");
    }

    function isSecondaryResultsApp() {
        return (typeof loader !== "undefined");
    }

    function showToastMessage(msg) {
        if (isPrimaryResultsApp()) {
            n3ctaApp.showToastMessage(msg);
        } else if (isSecondaryResultsApp()) {
            nectaMainResultsPageDownloaderHtmlToXmlConveterAndSaver.showToastMessage(msg);
        }
    }

    // ── EN owner ad ───────────────────────────────────────────────────────
    Component {
        id: adOwnerEN
        Rectangle {
            width: parent ? parent.width : 0
            height: _enCol.height + 20
            color: "#ffffff"; radius: 8
            border.color: "#dadce0"; border.width: 1; clip: true

            Rectangle {
                anchors.top: parent.top; anchors.left: parent.left
                anchors.topMargin: 8; anchors.leftMargin: 10
                width: _enBadge.implicitWidth + 8
                height: _enBadge.implicitHeight + 4
                radius: 3; color: "#f0f0f0"; border.color: "#bbbbbb"; border.width: 1
                Text {
                    id: _enBadge
                    anchors.centerIn: parent
                    text: "Ad"
                    font.pointSize: Qt.platform.os === "android" ? 9 : 7
                    color: "#555555"
                }
            }

            Column {
                id: _enCol
                anchors.top: parent.top; anchors.topMargin: 30
                anchors.left: parent.left; anchors.right: parent.right
                anchors.leftMargin: 10; anchors.rightMargin: 10
                spacing: 6

                Text {
                    width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#1a0dab"
                    font.pointSize: Qt.platform.os === "android" ? 13 : 11
                    text: "📢 Advertise on this App!"
                }
                Text {
                    text: "matokeo.app › advertise"
                    font.pointSize: Qt.platform.os === "android" ? 10 : 8; color: "#006621"
                }
                Text {
                    width: parent.width; wrapMode: Text.WordWrap; color: "#333333"
                    font.pointSize: Qt.platform.os === "android" ? 11 : 9
                    text: "Reach thousands of users daily! List your Hotel, Hostel, Rental House e.t.c and get noticed by visitors from around the world."
                }
                Rectangle {
                    height: _enPrice.implicitHeight + 8; width: _enPrice.implicitWidth + 16
                    radius: 4; color: "#e8f5e9"; border.color: "#4caf50"; border.width: 1
                    Text {
                        id: _enPrice
                        anchors.centerIn: parent; font.bold: true; color: "#2e7d32"
                        font.pointSize: Qt.platform.os === "android" ? 11 : 9
                        text: "💰 From TZS 1,650,000/= per month"
                    }
                }
                Row {
                    spacing: 8
                    Rectangle {
                        id: _enCall; radius: 4; color: "#1a73e8"
                        height: _enCallTxt.implicitHeight + 10; width: _enCallTxt.implicitWidth + 20
                        property bool pressed: false; scale: pressed ? 0.96 : 1.0
                        Behavior on scale { NumberAnimation { duration: 100 } }
                        Text {
                            id: _enCallTxt; anchors.centerIn: parent; font.bold: true; color: "white"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10; text: "📞  0789 081 122"
                        }
                        MouseArea {
                            anchors.fill: parent
                            onPressed:  _enCall.pressed = true
                            onReleased: _enCall.pressed = false
                            onCanceled: _enCall.pressed = false
                            onClicked:  Qt.openUrlExternally("tel:+255789081122")
                        }
                    }
                    Rectangle {
                        id: _enWa; radius: 4; color: "#25D366"
                        height: _enWaTxt.implicitHeight + 10; width: _enWaTxt.implicitWidth + 20
                        property bool pressed: false; scale: pressed ? 0.96 : 1.0
                        Behavior on scale { NumberAnimation { duration: 100 } }
                        Text {
                            id: _enWaTxt; anchors.centerIn: parent; font.bold: true; color: "white"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10; text: "💬 WhatsApp"
                        }
                        MouseArea {
                            anchors.fill: parent
                            onPressed:  _enWa.pressed = true
                            onReleased: _enWa.pressed = false
                            onCanceled: _enWa.pressed = false
                            onClicked:  Qt.openUrlExternally("https://wa.me/255789081122?text=Hello%2C%20I%20want%20to%20advertise")
                        }
                    }
                    Rectangle {
                        id: _enBook; radius: 4; color: "#f8f9fa"; border.color: "#dadce0"; border.width: 1
                        height: _enBookTxt.implicitHeight + 10; width: _enBookTxt.implicitWidth + 20
                        property bool pressed: false; scale: pressed ? 0.96 : 1.0
                        Behavior on scale { NumberAnimation { duration: 100 } }
                        Text {
                            id: _enBookTxt; anchors.centerIn: parent; font.bold: true; color: "#1a73e8"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10; text: "Book →"
                        }
                        MouseArea {
                            anchors.fill: parent
                            onPressed:  _enBook.pressed = true
                            onReleased: _enBook.pressed = false
                            onCanceled: _enBook.pressed = false
                            onClicked:  root.showToastMessage("Call or WhatsApp 0789 081 122 to book your slot!")
                        }
                    }
                }
                Item { width: 1; height: 4 }
            }
        }
    }

    // ── SW owner ad ───────────────────────────────────────────────────────
    Component {
        id: adOwnerSW
        Rectangle {
            width: parent ? parent.width : 0
            height: _swCol.height + 20
            color: "#ffffff"; radius: 8
            border.color: "#dadce0"; border.width: 1; clip: true

            Rectangle {
                anchors.top: parent.top; anchors.left: parent.left
                anchors.topMargin: 8; anchors.leftMargin: 10
                width: _swBadge.implicitWidth + 8
                height: _swBadge.implicitHeight + 4
                radius: 3; color: "#f0f0f0"; border.color: "#bbbbbb"; border.width: 1
                Text {
                    id: _swBadge
                    anchors.centerIn: parent
                    text: "Tangazo"
                    font.pointSize: Qt.platform.os === "android" ? 9 : 7
                    color: "#555555"
                }
            }

            Column {
                id: _swCol
                anchors.top: parent.top; anchors.topMargin: 30
                anchors.left: parent.left; anchors.right: parent.right
                anchors.leftMargin: 10; anchors.rightMargin: 10
                spacing: 6

                Text {
                    width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#1a0dab"
                    font.pointSize: Qt.platform.os === "android" ? 13 : 11
                    text: "📢 Tangaza kwenye Aplikesheni hii!"
                }
                Text {
                    text: "matokeo.app › matangazo"
                    font.pointSize: Qt.platform.os === "android" ? 10 : 8; color: "#006621"
                }
                Text {
                    width: parent.width; wrapMode: Text.WordWrap; color: "#333333"
                    font.pointSize: Qt.platform.os === "android" ? 11 : 9
                    text: "Fikia maelfu ya watumiaji kila siku! Tangaza Bidhaa, Shule, Biashara, Hoteli, Hostel, Nyumba ya Kupanga n.k na uonekane na watumiaji kutoka duniani kote."
                }
                Rectangle {
                    height: _swPrice.implicitHeight + 8; width: _swPrice.implicitWidth + 16
                    radius: 4; color: "#e8f5e9"; border.color: "#4caf50"; border.width: 1
                    Text {
                        id: _swPrice
                        anchors.centerIn: parent; font.bold: true; color: "#2e7d32"
                        font.pointSize: Qt.platform.os === "android" ? 11 : 9
                        text: "💰 Kuanzia TZS 1,650,000/= kwa mwezi"
                    }
                }
                Row {
                    spacing: 8
                    Rectangle {
                        id: _swCall; radius: 4; color: "#1a73e8"
                        height: _swCallTxt.implicitHeight + 10; width: _swCallTxt.implicitWidth + 20
                        property bool pressed: false; scale: pressed ? 0.96 : 1.0
                        Behavior on scale { NumberAnimation { duration: 100 } }
                        Text {
                            id: _swCallTxt; anchors.centerIn: parent; font.bold: true; color: "white"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10; text: "📞  0789 081 122"
                        }
                        MouseArea {
                            anchors.fill: parent
                            onPressed:  _swCall.pressed = true
                            onReleased: _swCall.pressed = false
                            onCanceled: _swCall.pressed = false
                            onClicked:  Qt.openUrlExternally("tel:+255789081122")
                        }
                    }
                    Rectangle {
                        id: _swWa; radius: 4; color: "#25D366"
                        height: _swWaTxt.implicitHeight + 10; width: _swWaTxt.implicitWidth + 20
                        property bool pressed: false; scale: pressed ? 0.96 : 1.0
                        Behavior on scale { NumberAnimation { duration: 100 } }
                        Text {
                            id: _swWaTxt; anchors.centerIn: parent; font.bold: true; color: "white"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10; text: "💬 WhatsApp"
                        }
                        MouseArea {
                            anchors.fill: parent
                            onPressed:  _swWa.pressed = true
                            onReleased: _swWa.pressed = false
                            onCanceled: _swWa.pressed = false
                            onClicked:  Qt.openUrlExternally("https://wa.me/255789081122?text=Habari%2C%20nataka%20kutangaza")
                        }
                    }
                    Rectangle {
                        id: _swBook; radius: 4; color: "#f8f9fa"; border.color: "#dadce0"; border.width: 1
                        height: _swBookTxt.implicitHeight + 10; width: _swBookTxt.implicitWidth + 20
                        property bool pressed: false; scale: pressed ? 0.96 : 1.0
                        Behavior on scale { NumberAnimation { duration: 100 } }
                        Text {
                            id: _swBookTxt; anchors.centerIn: parent; font.bold: true; color: "#1a73e8"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10; text: "Nafasi →"
                        }
                        MouseArea {
                            anchors.fill: parent
                            onPressed:  _swBook.pressed = true
                            onReleased: _swBook.pressed = false
                            onCanceled: _swBook.pressed = false
                            onClicked:  root.showToastMessage("Piga simu au WhatsApp 0789 081 122 kuhifadhi nafasi yako!")
                        }
                    }
                }
                Item { width: 1; height: 4 }
            }
        }
    }

    // ── CLIENT ADS — add your client Component + pool/lang entries here ───
    // Component { id: adClient1 … }

    // ── Tangazo: Daftari la Madeni ──
    Component {
        id: adDaftari
        Rectangle {
            id: adDaftariCard
            width: parent ? parent.width : 0
            height: adDaftariCol.height + 24
            radius: 12
            clip: true
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#0b6e4f" }
                GradientStop { position: 1.0; color: "#063d2c" }
            }
            scale: adDaftariTap.pressed ? 0.98 : 1.0
            Behavior on scale { NumberAnimation { duration: 100 } }

            Column {
                id: adDaftariCol
                anchors.top: parent.top; anchors.topMargin: 12
                anchors.left: parent.left; anchors.right: parent.right
                anchors.leftMargin: 12; anchors.rightMargin: 12
                spacing: 8

                Text {
                    text: "Tangazo"; color: "#ccffffff"
                    font.pointSize: Qt.platform.os === "android" ? 9 : 7
                }
                Row {
                    width: parent.width
                    spacing: 10
                    Rectangle {
                        id: adDaftariIcon
                        width: 52; height: 52; radius: 12; color: "#0c6e4e"
                        border.width: 1; border.color: "#66ffffff"
                        // app icon drawn on a 512 x 512 grid
                        Item {
                            width: 512; height: 512
                            scale: 52 / 512; transformOrigin: Item.TopLeft
                            Rectangle { x: 116; y: 74; width: 56; height: 364; color: "#ffc107"; antialiasing: true }
                            Rectangle { x: 172; y: 74; width: 224; height: 364; color: "#ffffff"; antialiasing: true }
                            Rectangle { x: 214; y: 158; width: 140; height: 28; color: "#0c6e4e"; antialiasing: true }
                            Rectangle { x: 214; y: 242; width: 140; height: 28; color: "#0c6e4e"; antialiasing: true }
                            Rectangle { x: 214; y: 326; width: 98; height: 28; color: "#0c6e4e"; antialiasing: true }
                        }
                    }
                    Column {
                        width: parent.width - adDaftariIcon.width - 10
                        spacing: 2
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffffff"
                            font.pointSize: Qt.platform.os === "android" ? 14 : 11
                            text: "Daftari la Madeni"
                        }
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffd54a"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10
                            text: "Unakopesha wateja? Usisahau deni hata moja!"
                        }
                    }
                }
                Text {
                    width: parent.width; wrapMode: Text.WordWrap; color: "#ffffff"
                    font.pointSize: Qt.platform.os === "android" ? 11 : 9
                    lineHeight: 1.2
                    text: "✅ Andika madeni na malipo kwa sekunde chache\n✅ Jua jumla unayodai papo hapo\n✅ Kumbusha wateja kwa WhatsApp au SMS"
                }
                Rectangle {
                    width: parent.width
                    height: adDaftariBtn.implicitHeight + 18
                    radius: height / 2
                    color: "#ffc107"
                    Text {
                        id: adDaftariBtn
                        anchors.centerIn: parent; font.bold: true; color: "#1b1b1b"
                        font.pointSize: Qt.platform.os === "android" ? 13 : 11
                        text: "⬇ Pakua BURE kwenye Google Play"
                    }
                }
            }

            MouseArea {
                id: adDaftariTap
                anchors.fill: parent
                onClicked: Qt.openUrlExternally("https://play.google.com/store/apps/details?id=com.magabelab.daftari&referrer=utm_source%3Dmatokeo%26utm_medium%3Dmenu_ad")
            }
        }
    }

    // ── Tangazo: Kikoba Changu ──
    Component {
        id: adKikoba
        Rectangle {
            id: adKikobaCard
            width: parent ? parent.width : 0
            height: adKikobaCol.height + 24
            radius: 12
            clip: true
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#5b3cc4" }
                GradientStop { position: 1.0; color: "#2a1a5e" }
            }
            scale: adKikobaTap.pressed ? 0.98 : 1.0
            Behavior on scale { NumberAnimation { duration: 100 } }

            Column {
                id: adKikobaCol
                anchors.top: parent.top; anchors.topMargin: 12
                anchors.left: parent.left; anchors.right: parent.right
                anchors.leftMargin: 12; anchors.rightMargin: 12
                spacing: 8

                Text {
                    text: "Tangazo"; color: "#ccffffff"
                    font.pointSize: Qt.platform.os === "android" ? 9 : 7
                }
                Row {
                    width: parent.width
                    spacing: 10
                    Rectangle {
                        id: adKikobaIcon
                        width: 52; height: 52; radius: 12; color: "#291b5e"
                        border.width: 1; border.color: "#66ffffff"
                        // app icon drawn on a 512 x 512 grid
                        Item {
                            width: 512; height: 512
                            scale: 52 / 512; transformOrigin: Item.TopLeft
                            Rectangle { x: 167; y: 192; width: 28; height: 76; color: "#ffffff"; antialiasing: true; rotation: 27 }
                            Rectangle { x: 317; y: 192; width: 28; height: 76; color: "#ffffff"; antialiasing: true; rotation: -27 }
                            Rectangle { x: 220; y: 334; width: 72; height: 24; color: "#ffffff"; antialiasing: true; rotation: 0 }
                            Rectangle { x: 196; y: 106; width: 120; height: 120; color: "#ffb703"; antialiasing: true; radius: 60 }
                            Rectangle { x: 88; y: 274; width: 120; height: 120; color: "#ffb703"; antialiasing: true; radius: 60 }
                            Rectangle { x: 304; y: 274; width: 120; height: 120; color: "#ffb703"; antialiasing: true; radius: 60 }
                        }
                    }
                    Column {
                        width: parent.width - adKikobaIcon.width - 10
                        spacing: 2
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffffff"
                            font.pointSize: Qt.platform.os === "android" ? 14 : 11
                            text: "Kikoba Changu"
                        }
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffd54a"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10
                            text: "Acha hesabu za kikoba zikuumize kichwa!"
                        }
                    }
                }
                Text {
                    width: parent.width; wrapMode: Text.WordWrap; color: "#ffffff"
                    font.pointSize: Qt.platform.os === "android" ? 11 : 9
                    lineHeight: 1.2
                    text: "✅ Hisa, mfuko wa jamii na faini mahali pamoja\n✅ Riba na salio la mikopo vinakokotolewa\n✅ Nakala salama kwenye Google Drive yako"
                }
                Rectangle {
                    width: parent.width
                    height: adKikobaBtn.implicitHeight + 18
                    radius: height / 2
                    color: "#ffc107"
                    Text {
                        id: adKikobaBtn
                        anchors.centerIn: parent; font.bold: true; color: "#1b1b1b"
                        font.pointSize: Qt.platform.os === "android" ? 13 : 11
                        text: "⬇ Pakua BURE kwenye Google Play"
                    }
                }
            }

            MouseArea {
                id: adKikobaTap
                anchors.fill: parent
                onClicked: Qt.openUrlExternally("https://play.google.com/store/apps/details?id=com.magabelab.kikoba&referrer=utm_source%3Dmatokeo%26utm_medium%3Dmenu_ad")
            }
        }
    }

    // ── Tangazo: Michango Yetu ──
    Component {
        id: adMichango
        Rectangle {
            id: adMichangoCard
            width: parent ? parent.width : 0
            height: adMichangoCol.height + 24
            radius: 12
            clip: true
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#c2461b" }
                GradientStop { position: 1.0; color: "#6e0f2e" }
            }
            scale: adMichangoTap.pressed ? 0.98 : 1.0
            Behavior on scale { NumberAnimation { duration: 100 } }

            Column {
                id: adMichangoCol
                anchors.top: parent.top; anchors.topMargin: 12
                anchors.left: parent.left; anchors.right: parent.right
                anchors.leftMargin: 12; anchors.rightMargin: 12
                spacing: 8

                Text {
                    text: "Tangazo"; color: "#ccffffff"
                    font.pointSize: Qt.platform.os === "android" ? 9 : 7
                }
                Row {
                    width: parent.width
                    spacing: 10
                    Rectangle {
                        id: adMichangoIcon
                        width: 52; height: 52; radius: 12; color: "#6e0f2e"
                        border.width: 1; border.color: "#66ffffff"
                        // app icon drawn on a 512 x 512 grid
                        Item {
                            width: 512; height: 512
                            scale: 52 / 512; transformOrigin: Item.TopLeft
                            Rectangle { x: 135; y: 135; width: 242; height: 242; color: "#fcd116"; antialiasing: true; rotation: 45 }
                            Rectangle { x: 178; y: 178; width: 157; height: 157; color: "#6e0f2e"; antialiasing: true; rotation: 45 }
                            Rectangle { x: 217; y: 217; width: 78; height: 78; color: "#fff4dc"; antialiasing: true; rotation: 45 }
                            Rectangle { x: 232; y: 48; width: 48; height: 48; color: "#1e8a4c"; antialiasing: true; rotation: 45 }
                            Rectangle { x: 232; y: 416; width: 48; height: 48; color: "#1e8a4c"; antialiasing: true; rotation: 45 }
                            Rectangle { x: 48; y: 232; width: 48; height: 48; color: "#1e8a4c"; antialiasing: true; rotation: 45 }
                            Rectangle { x: 416; y: 232; width: 48; height: 48; color: "#1e8a4c"; antialiasing: true; rotation: 45 }
                        }
                    }
                    Column {
                        width: parent.width - adMichangoIcon.width - 10
                        spacing: 2
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffffff"
                            font.pointSize: Qt.platform.os === "android" ? 14 : 11
                            text: "Michango Yetu"
                        }
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffd54a"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10
                            text: "Harusi, send-off au msiba? Michango bila kuchanganyikiwa!"
                        }
                    }
                }
                Text {
                    width: parent.width; wrapMode: Text.WordWrap; color: "#ffffff"
                    font.pointSize: Qt.platform.os === "android" ? 11 : 9
                    lineHeight: 1.2
                    text: "✅ Jua nani ametoa na nani bado\n✅ Matumizi na salio vinahesabiwa\n✅ Tuma orodha kwenye WhatsApp mara moja"
                }
                Rectangle {
                    width: parent.width
                    height: adMichangoBtn.implicitHeight + 18
                    radius: height / 2
                    color: "#ffc107"
                    Text {
                        id: adMichangoBtn
                        anchors.centerIn: parent; font.bold: true; color: "#1b1b1b"
                        font.pointSize: Qt.platform.os === "android" ? 13 : 11
                        text: "⬇ Pakua BURE kwenye Google Play"
                    }
                }
            }

            MouseArea {
                id: adMichangoTap
                anchors.fill: parent
                onClicked: Qt.openUrlExternally("https://play.google.com/store/apps/details?id=com.magabelab.michango&referrer=utm_source%3Dmatokeo%26utm_medium%3Dmenu_ad")
            }
        }
    }

    // ── Tangazo: Duka Langu ──
    Component {
        id: adDuka
        Rectangle {
            id: adDukaCard
            width: parent ? parent.width : 0
            height: adDukaCol.height + 24
            radius: 12
            clip: true
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#12807a" }
                GradientStop { position: 1.0; color: "#0b4f4a" }
            }
            scale: adDukaTap.pressed ? 0.98 : 1.0
            Behavior on scale { NumberAnimation { duration: 100 } }

            Column {
                id: adDukaCol
                anchors.top: parent.top; anchors.topMargin: 12
                anchors.left: parent.left; anchors.right: parent.right
                anchors.leftMargin: 12; anchors.rightMargin: 12
                spacing: 8

                Text {
                    text: "Tangazo"; color: "#ccffffff"
                    font.pointSize: Qt.platform.os === "android" ? 9 : 7
                }
                Row {
                    width: parent.width
                    spacing: 10
                    Rectangle {
                        id: adDukaIcon
                        width: 52; height: 52; radius: 12; color: "#0b4f4a"
                        border.width: 1; border.color: "#66ffffff"
                        // app icon painted on a 512 x 512 grid
                        Canvas {
                            anchors.fill: parent
                            onPaint: {
                                var c = getContext("2d")
                                c.reset()
                                c.scale(width / 512, height / 512)
                                function shape(color, points) {
                                    c.fillStyle = color
                                    c.beginPath()
                                    c.moveTo(points[0], points[1])
                                    for (var i = 2; i < points.length; i += 2) c.lineTo(points[i], points[i + 1])
                                    c.closePath()
                                    c.fill()
                                }
                                shape("#fff6e8", [131, 228, 381, 228, 381, 421, 131, 421])
                                shape("#0b4f4a", [222, 296, 290, 296, 290, 421, 222, 421])
                                shape("#f28c28", [131, 91, 381, 91, 415, 193, 97, 193])
                                shape("#ffffff", [193, 91, 256, 91, 256, 193, 176, 193])
                                shape("#ffffff", [319, 91, 381, 91, 415, 193, 336, 193])
                                var colors = ["#f28c28", "#ffffff", "#f28c28", "#ffffff"]
                                for (var k = 0; k < 4; k++) {
                                    c.fillStyle = colors[k]
                                    c.beginPath()
                                    c.arc(137 + k * 79.5, 193, 40, 0, Math.PI, false)
                                    c.fill()
                                }
                            }
                        }
                    }
                    Column {
                        width: parent.width - adDukaIcon.width - 10
                        spacing: 2
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffffff"
                            font.pointSize: Qt.platform.os === "android" ? 14 : 11
                            text: "Duka Langu"
                        }
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffd54a"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10
                            text: "Unajua duka lako limepata faida kiasi gani leo?"
                        }
                    }
                }
                Text {
                    width: parent.width; wrapMode: Text.WordWrap; color: "#ffffff"
                    font.pointSize: Qt.platform.os === "android" ? 11 : 9
                    lineHeight: 1.2
                    text: "✅ Mauzo na faida ya kila siku\n✅ Onyo bidhaa zikikaribia kuisha\n✅ Uza kwa kipande, kilo au lita"
                }
                Rectangle {
                    width: parent.width
                    height: adDukaBtn.implicitHeight + 18
                    radius: height / 2
                    color: "#ffc107"
                    Text {
                        id: adDukaBtn
                        anchors.centerIn: parent; font.bold: true; color: "#1b1b1b"
                        font.pointSize: Qt.platform.os === "android" ? 13 : 11
                        text: "⬇ Pakua BURE kwenye Google Play"
                    }
                }
            }

            MouseArea {
                id: adDukaTap
                anchors.fill: parent
                onClicked: Qt.openUrlExternally("https://play.google.com/store/apps/details?id=com.magabelab.duka&referrer=utm_source%3Dmatokeo%26utm_medium%3Dmenu_ad")
            }
        }
    }

    // ── Tangazo: Kuku Wangu ──
    Component {
        id: adKuku
        Rectangle {
            id: adKukuCard
            width: parent ? parent.width : 0
            height: adKukuCol.height + 24
            radius: 12
            clip: true
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#8b541a" }
                GradientStop { position: 1.0; color: "#4f2e10" }
            }
            scale: adKukuTap.pressed ? 0.98 : 1.0
            Behavior on scale { NumberAnimation { duration: 100 } }

            Column {
                id: adKukuCol
                anchors.top: parent.top; anchors.topMargin: 12
                anchors.left: parent.left; anchors.right: parent.right
                anchors.leftMargin: 12; anchors.rightMargin: 12
                spacing: 8

                Text {
                    text: "Tangazo"; color: "#ccffffff"
                    font.pointSize: Qt.platform.os === "android" ? 9 : 7
                }
                Row {
                    width: parent.width
                    spacing: 10
                    Rectangle {
                        id: adKukuIcon
                        width: 52; height: 52; radius: 12; color: "#4f2e10"
                        border.width: 1; border.color: "#66ffffff"
                        // app icon (hen) painted on a 512 x 512 grid
                        Canvas {
                            anchors.fill: parent
                            onPaint: {
                                var c = getContext("2d")
                                c.reset()
                                c.scale(width / 512, height / 512)
                                function dot(color, x, y, r) {
                                    c.fillStyle = color
                                    c.beginPath()
                                    c.arc(x, y, r, 0, 2 * Math.PI, false)
                                    c.fill()
                                }
                                dot("#d62f1f", 213, 120, 40)
                                dot("#d62f1f", 262, 94, 43)
                                dot("#d62f1f", 303, 120, 40)
                                c.fillStyle = "#fff5dd"
                                c.beginPath()
                                c.arc(256, 256, 131, Math.PI, 2 * Math.PI, false)
                                c.lineTo(387, 300)
                                c.arc(256, 300, 131, 0, Math.PI, false)
                                c.closePath()
                                c.fill()
                                dot("#2b1a08", 202, 234, 22)
                                dot("#2b1a08", 310, 234, 22)
                                c.save()
                                c.translate(256, 344)
                                c.scale(22, 32)
                                dot("#d62f1f", 0, 0, 1)
                                c.restore()
                                c.fillStyle = "#f28c28"
                                c.beginPath()
                                c.moveTo(213, 272)
                                c.lineTo(256, 245)
                                c.lineTo(299, 272)
                                c.lineTo(256, 321)
                                c.closePath()
                                c.fill()
                            }
                        }
                    }
                    Column {
                        width: parent.width - adKukuIcon.width - 10
                        spacing: 2
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffffff"
                            font.pointSize: Qt.platform.os === "android" ? 14 : 11
                            text: "Kuku Wangu"
                        }
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffd54a"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10
                            text: "Unafuga kuku? Unajua kundi lako lina faida kiasi gani?"
                        }
                    }
                }
                Text {
                    width: parent.width; wrapMode: Text.WordWrap; color: "#ffffff"
                    font.pointSize: Qt.platform.os === "android" ? 11 : 9
                    lineHeight: 1.2
                    text: "✅ Vikumbusho vya chanjo\n✅ Chakula, mayai na vifo\n✅ Faida ya kila kundi"
                }
                Rectangle {
                    width: parent.width
                    height: adKukuBtn.implicitHeight + 18
                    radius: height / 2
                    color: "#ffc107"
                    Text {
                        id: adKukuBtn
                        anchors.centerIn: parent; font.bold: true; color: "#1b1b1b"
                        font.pointSize: Qt.platform.os === "android" ? 13 : 11
                        text: "⬇ Pakua BURE kwenye Google Play"
                    }
                }
            }

            MouseArea {
                id: adKukuTap
                anchors.fill: parent
                onClicked: Qt.openUrlExternally("https://play.google.com/store/apps/details?id=com.magabelab.kuku&referrer=utm_source%3Dmatokeo%26utm_medium%3Dmenu_ad")
            }
        }
    }

    // ── Layout ────────────────────────────────────────────────────────────
    Rectangle {
        id: topLine
        color: root.christmasMode ? "#d4a017" : "cyan"
        width: parent.width
        height: 2
        anchors.top: parent.top
    }

    Column {
        id: menu
        anchors.top: topLine.bottom
        anchors.topMargin: 8
        anchors.left: parent.left
        anchors.right: parent.right
        spacing: 0                          // items manage their own spacing

        // ── Bango la Krismasi lenye taa zinazowaka ───────────────────────
        Item {
            id: xmasBanner
            width: root.width
            height: root.christmasMode ? bannerCard.height + 38 : 0
            visible: root.christmasMode

            readonly property int swags: 4
            readonly property real swagWidth: width / swags
            function wireY(px) {
                return 2 + 11 * Math.sin(Math.PI * (px % swagWidth) / swagWidth);
            }

            Canvas {
                width: parent.width; height: 22
                onWidthChanged: requestPaint()
                onPaint: {
                    var ctx = getContext("2d");
                    ctx.clearRect(0, 0, width, height);
                    ctx.strokeStyle = "#1f8a4c";
                    ctx.lineWidth = 3;
                    ctx.beginPath();
                    ctx.moveTo(0, xmasBanner.wireY(0));
                    for (var px = 4; px <= width; px += 4) {
                        ctx.lineTo(px, xmasBanner.wireY(px));
                    }
                    ctx.stroke();
                }
            }

            Repeater {
                model: Math.floor(xmasBanner.width / 24)
                Item {
                    x: index * 24 + 12
                    y: xmasBanner.wireY(x)
                    readonly property color bulbColor: root.lightColors[index % 4]
                    readonly property bool lit: (index + root.lightPhase) % 3 !== 0

                    Rectangle {          // mwanga unaozunguka balbu
                        x: -9; y: -3; width: 18; height: 18; radius: 9
                        color: parent.bulbColor
                        opacity: parent.lit ? 0.25 : 0.0
                        Behavior on opacity { NumberAnimation { duration: 250 } }
                    }
                    Rectangle {          // kishikio
                        x: -2; y: 0; width: 4; height: 4; color: "#8a8a8a"
                    }
                    Rectangle {          // balbu
                        x: -4; y: 3; width: 8; height: 11; radius: 4
                        color: parent.bulbColor
                        opacity: parent.lit ? 1.0 : 0.4
                        Behavior on opacity { NumberAnimation { duration: 250 } }
                    }
                }
            }

            Rectangle {
                id: bannerCard
                x: 8; y: 30
                width: parent.width - 16
                height: bannerCol.height + 18
                radius: 12
                border.color: "#ffd54a"; border.width: 1
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#c62828" }
                    GradientStop { position: 1.0; color: "#7f1015" }
                }

                Column {
                    id: bannerCol
                    anchors.centerIn: parent
                    width: parent.width - 20
                    spacing: 2
                    Text {
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap
                        text: root.christmasTitle()
                        color: "white"; font.bold: true
                        font.pointSize: Qt.platform.os === "android" ? 15 : 12
                    }
                    Text {
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap
                        text: "Tunakutakia sikukuu njema na Mwaka Mpya " + root.newYear + " wenye mafanikio ✨"
                        color: "#ffe9a8"
                        font.pointSize: Qt.platform.os === "android" ? 10 : 8
                    }
                }
            }
        }

        // ── Tangazo la juu: Kadi Yangu (linakaa peke yake, haliko kwenye mzunguko) ──
        Item {
            id: kadiTopAd
            readonly property bool sw: true
            width: root.width
            height: kadiTopCard.height + 12

            Rectangle {
                id: kadiTopCard
                x: 6; y: 6
                width: parent.width - 12
                height: kadiTopRow.height + 20
                radius: 14
                border.width: 1; border.color: "#ffc857"
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#6d2077" }
                    GradientStop { position: 1.0; color: "#2a1038" }
                }
                scale: kadiTopTap.pressed ? 0.98 : 1.0
                Behavior on scale { NumberAnimation { duration: 100 } }

                Row {
                    id: kadiTopRow
                    x: 10; y: 10
                    width: parent.width - 20
                    spacing: 10

                    Rectangle {
                        id: kadiTopIcon
                        width: 56; height: 56; radius: 12; color: "#5a1630"
                        border.width: 1; border.color: "#66ffffff"
                        // app icon (envelope with a heart) painted on a 72 x 72 grid
                        Canvas {
                            anchors.fill: parent
                            onPaint: {
                                var c = getContext("2d")
                                c.reset()
                                c.scale(width / 72, height / 72)
                                c.translate(-18, -18)
                                c.fillStyle = "#fff4dc"
                                c.fillRect(27, 40, 54, 36)
                                c.strokeStyle = "#e8c069"
                                c.lineWidth = 2.5
                                c.beginPath()
                                c.moveTo(27, 41)
                                c.lineTo(54, 62)
                                c.lineTo(81, 41)
                                c.stroke()
                                c.fillStyle = "#c43a57"
                                c.beginPath()
                                c.moveTo(54, 65)
                                c.bezierCurveTo(48, 61, 43, 57, 43, 52)
                                c.bezierCurveTo(43, 46, 51, 44, 54, 49)
                                c.bezierCurveTo(57, 44, 65, 46, 65, 52)
                                c.bezierCurveTo(65, 57, 60, 61, 54, 65)
                                c.closePath()
                                c.fill()
                            }
                        }
                    }

                    Column {
                        width: parent.width - kadiTopIcon.width - 10
                        spacing: 3
                        Text {
                            text: kadiTopAd.sw ? "Tangazo · MPYA" : "Ad · NEW"; color: "#ccffffff"
                            font.pointSize: Qt.platform.os === "android" ? 9 : 7
                        }
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; font.bold: true; color: "#ffffff"
                            font.pointSize: Qt.platform.os === "android" ? 15 : 12
                            text: "Kadi Yangu"
                        }
                        Text {
                            width: parent.width; wrapMode: Text.WordWrap; color: "#ffc857"
                            font.pointSize: Qt.platform.os === "android" ? 11 : 9
                            text: kadiTopAd.sw ? "Kadi za harusi, send-off na mchango. Kila mgeni na jina lake!"
                                               : "Wedding, send-off and contribution cards, with each guest's name!"
                        }
                        Rectangle {
                            width: kadiTopBtn.implicitWidth + 24
                            height: kadiTopBtn.implicitHeight + 12
                            radius: height / 2
                            color: "#ffc107"
                            Text {
                                id: kadiTopBtn
                                anchors.centerIn: parent; font.bold: true; color: "#1b1b1b"
                                font.pointSize: Qt.platform.os === "android" ? 11 : 9
                                text: kadiTopAd.sw ? "⬇ Pakua BURE" : "⬇ Get it FREE"
                            }
                        }
                    }
                }

                MouseArea {
                    id: kadiTopTap
                    anchors.fill: parent
                    onClicked: Qt.openUrlExternally("https://play.google.com/store/apps/details?id=com.magabelab.kadi&referrer=utm_source%3Dmatokeo%26utm_medium%3Dmenu_top")
                }
            }
        }

        // ── Tangazo la website ya Magabe Lab (limechorwa kwa QML, halitumii network) ──
        Item {
            id: magabeWebAd
            width: root.width
            height: magabeWebCard.height * magabeWebCard.k + 12
            property int slide: 0

            Timer {
                interval: 2500; repeat: true
                running: magabeWebAd.visible
                onTriggered: magabeWebAd.slide = (magabeWebAd.slide + 1) % 3
            }

            Rectangle {
                id: magabeWebCard
                // imechorwa kwa vipimo vya 320 x 100, kisha inakuzwa kulingana na simu
                readonly property real k: (magabeWebAd.width - 12) / 320
                x: 6; y: 6
                width: 320; height: 100
                transformOrigin: Item.TopLeft
                scale: k
                radius: 10
                border.width: 1; border.color: "#3f7d5a"
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#0f3a24" }
                    GradientStop { position: 0.55; color: "#07130d" }
                    GradientStop { position: 1.0; color: "#0d2c44" }
                }

                function paintIcon(c, kind, width, height) {
                    c.reset()
                    c.scale(width / 72, height / 72)
                    function box(x, y, w, h, col) { c.fillStyle = col; c.fillRect(x, y, w, h) }
                    function dot(x, y, r, col) { c.fillStyle = col; c.beginPath(); c.arc(x, y, r, 0, 2 * Math.PI); c.fill() }
                    if (kind === "daftari") {
                        box(0, 0, 72, 72, "#0b6e4f")
                        box(17, 11, 38, 50, "#ffffff"); box(17, 11, 7, 50, "#ffc107")
                        box(29, 23, 20, 4, "#0b6e4f"); box(29, 34, 20, 4, "#0b6e4f"); box(29, 45, 14, 4, "#0b6e4f")
                    } else if (kind === "duka") {
                        box(0, 0, 72, 72, "#0b4f47")
                        box(17, 33, 38, 28, "#fff4dc"); box(30, 44, 12, 17, "#0b4f47")
                        for (var i = 0; i < 4; i++) {
                            var col = i % 2 ? "#ffffff" : "#f28c28"
                            box(14 + i * 11, 14, 11, 17, col); dot(19.5 + i * 11, 31, 5.5, col)
                        }
                    } else if (kind === "kikoba") {
                        box(0, 0, 72, 72, "#2b1b5e")
                        c.strokeStyle = "#ffffff"; c.lineWidth = 4
                        c.beginPath(); c.moveTo(36, 20); c.lineTo(19, 50); c.lineTo(53, 50); c.closePath(); c.stroke()
                        dot(36, 20, 11, "#ffc107"); dot(19, 50, 11, "#ffc107"); dot(53, 50, 11, "#ffc107")
                    } else {
                        box(0, 0, 72, 72, "#7ff0f0")
                        c.strokeStyle = "#046a70"; c.lineWidth = 4; c.strokeRect(14, 22, 44, 27)
                        box(24, 36, 6, 10, "#046a70"); box(34, 30, 6, 16, "#046a70"); box(44, 33, 6, 13, "#046a70")
                        c.fillStyle = "#003c46"; c.textAlign = "center"; c.font = "bold 13px sans-serif"
                        c.fillText(kind === "k4" ? "KIDATO" : "DARASA", 36, 16)
                        c.fillText(kind === "k4" ? "CHA" : "LA", 20, 65)
                        c.fillStyle = "#2e8b3a"; c.font = "bold 36px sans-serif"
                        c.fillText(kind === "d7" ? "7" : "4", 52, 68)
                    }
                }

                // 1: matokeo
                Item {
                    anchors.fill: parent
                    opacity: magabeWebAd.slide === 0 ? 1 : 0
                    Behavior on opacity { NumberAnimation { duration: 350 } }
                    Text { x: 12; y: 17; text: "Magabe Lab"; color: "#8fd14f"; font.pixelSize: 14; font.bold: true }
                    Text { x: 12; y: 40; text: "App za Kitanzania"; color: "#ffffff"; font.pixelSize: 16; font.bold: true }
                    Text { x: 12; y: 66; text: "Elimu • Matokeo"; color: "#f7c948"; font.pixelSize: 11 }
                    Row {
                        x: 164; y: 30; spacing: 8
                        Repeater {
                            model: ["d7", "k4", "d4"]
                            Canvas {
                                property string kind: modelData
                                width: 42; height: 42
                                onPaint: magabeWebCard.paintIcon(getContext("2d"), kind, width, height)
                            }
                        }
                    }
                }

                // 2: biashara
                Item {
                    anchors.fill: parent
                    opacity: magabeWebAd.slide === 1 ? 1 : 0
                    Behavior on opacity { NumberAnimation { duration: 350 } }
                    Text { x: 12; y: 30; text: "Kwa biashara yako"; color: "#ffffff"; font.pixelSize: 15; font.bold: true }
                    Text { x: 12; y: 56; text: "Duka • Madeni • Kikoba"; color: "#a5e6b4"; font.pixelSize: 11 }
                    Row {
                        x: 164; y: 30; spacing: 8
                        Repeater {
                            model: ["daftari", "duka", "kikoba"]
                            Canvas {
                                property string kind: modelData
                                width: 42; height: 42
                                onPaint: magabeWebCard.paintIcon(getContext("2d"), kind, width, height)
                            }
                        }
                    }
                }

                // 3: tembelea
                Item {
                    anchors.fill: parent
                    opacity: magabeWebAd.slide === 2 ? 1 : 0
                    Behavior on opacity { NumberAnimation { duration: 350 } }
                    Text { x: 14; y: 27; text: "App zetu zote"; color: "#ffffff"; font.pixelSize: 19; font.bold: true }
                    Text { x: 14; y: 57; text: "magabelab-tz.web.app"; color: "#cfe3d6"; font.pixelSize: 11 }
                    Rectangle {
                        x: 188; y: 32; width: 118; height: 36; radius: 18; color: "#8fd14f"
                        Text { anchors.centerIn: parent; text: "Tembelea sasa ›"; color: "#06200d"; font.pixelSize: 13; font.bold: true }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: Qt.openUrlExternally("https://magabelab-tz.web.app/")
                }
            }
        }

        Repeater {
            model: root.extraMenu

            Column {
                width: root.width
                spacing: 0
                visible: modelData.cmd1 !== ""

                // ── Section divider (shown when section changes) ──────────
                Rectangle {
                    width: parent.width
                    height: modelData.section === "video" && index > 0 ? 1 : 0
                    color: "#007070"
                    visible: height > 0
                }

                // ── Menu row ──────────────────────────────────────────────
                Rectangle {
                    id: menuRow
                    width: root.width
                    height: 68
                    color: root.christmasMode ? (rowMA.containsPress ? "#072a1f" : "#0b3d2e")
                                              : (rowMA.containsPress ? "#003535" : "#004d4d")
                    readonly property real iconWidth: 68

                    // Left accent stripe — colour by section
                    Rectangle {
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.bottom: parent.bottom
                        width: 3
                        color: {
                            var s = modelData.section;
                            if (s === "video")   return "#00b3b3";
                            if (s === "links")   return "#4caf50";
                            if (s === "content") return "#00e6e6";
                            return "transparent";
                        }
                        opacity: 0.85
                        visible: !root.christmasMode
                    }

                    // Mstari wa "pipi ya fimbo" (candy cane)
                    Column {
                        visible: root.christmasMode
                        Repeater {
                            model: 8
                            Rectangle {
                                width: 5; height: menuRow.height / 8
                                color: index % 2 === 0 ? "#e53935" : "#ffffff"
                            }
                        }
                    }

                    Image {
                        width: parent.iconWidth
                        height: parent.iconWidth
                        sourceSize.width: width
                        sourceSize.height: height
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 10
                        source: getIconSource(modelData.icon,
                                              root.christmasMode ? (rowMA.containsPress ? "white" : "#ffd54a")
                                                                 : (rowMA.containsPress ? "cyan" : "#00cccc"))
                    }

                    Text {
                        anchors.left: parent.left
                        anchors.leftMargin: parent.iconWidth + 22
                        anchors.right: parent.right
                        anchors.rightMargin: 28
                        wrapMode: Text.WordWrap
                        maximumLineCount: 2
                        elide: Text.ElideRight
                        anchors.verticalCenter: parent.verticalCenter
                        color: rowMA.containsPress ? "white" : Qt.lighter("gray", 1.7)
                        text: modelData.text
                        font.pointSize: Qt.platform.os === "android" ? 12 : 10
                    }

                    // Chevron hint for items with two commands
                    Text {
                        anchors.right: parent.right
                        anchors.rightMargin: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: modelData.cmd2 !== "" ? "⇄" : "›"
                        color: root.christmasMode ? "#d4a017" : "#007070"
                        font.pointSize: Qt.platform.os === "android" ? 12 : 10
                        visible: modelData.cmd1 !== ""
                    }

                    MouseArea {
                        id: rowMA
                        anchors.fill: parent
                        property string cmd: modelData.cmd1
                        onClicked: {
                            root.executeCommand(cmd, []);
                            if (modelData.cmd2 !== "") {
                                if (cmd === modelData.cmd1) {
                                    cmd = modelData.cmd2;
                                } else {
                                    cmd = modelData.cmd1;
                                }
                            }
                        }
                    }

                    Behavior on color { ColorAnimation { duration: 80 } }
                }

                // ── Thin separator below every row ───────────────────────
                Rectangle {
                    width: parent.width
                    height: 1
                    color: root.christmasMode ? "#1d5c40" : "#005a5a"
                }

                // ── Ad banner — inserted after the middle item ────────────
                Item {
                    id: adSlot
                    readonly property bool isAdSlot: index === Math.floor(root.extraMenu.length / 2) - 1
                    width: root.width
                    height: isAdSlot && adBannerLoader.adIdx >= 0 ? adBannerLoader.height + 16 : 0
                    visible: height > 0

                    Loader {
                        id: adBannerLoader
                        property int adIdx: adSlot.isAdSlot ? root.pickAd("sw") : -1
                        active: adIdx >= 0
                        width: root.width - 16
                        height: item ? item.height : 0
                        x: (parent.width - width) / 2
                        anchors.top: parent.top
                        anchors.topMargin: 8
                        sourceComponent: adIdx >= 0 ? root.adsPool[adIdx] : null

                        Connections {
                            target: root
                            onAdRandomSeedChanged: {
                                if (adSlot.isAdSlot) adBannerLoader.adIdx = root.pickAd("sw");
                            }
                        }
                    }
                }
            }
        }


        // ── Frog programmer in a pond ────────────────────────────────────
        Item {
            id: frogScene
            width: root.width
            height: frogScene.greetMode === "promo" ? 460 : 300
            Behavior on height { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
            clip: true

            // ── Sky color shift (dusk → night → dawn loop) ────────────────
            Rectangle {
                id: skyBg
                anchors.fill: parent
                radius: 10
                z: 0
                color: "#0a1a0a"
                SequentialAnimation on color {
                    loops: Animation.Infinite
                    ColorAnimation { to: "#0a0a2a"; duration: 4000 }
                    ColorAnimation { to: "#1a0a2a"; duration: 4000 }
                    ColorAnimation { to: "#2a1a0a"; duration: 4000 }
                    ColorAnimation { to: "#0a1a0a"; duration: 4000 }
                }
            }

            // Moon
            Rectangle {
                width: 18; height: 18; radius: 9
                x: parent.width - 36; y: 10
                color: "#fffde7"
                opacity: 0.85
                SequentialAnimation on opacity {
                    loops: Animation.Infinite
                    NumberAnimation { to: 0.5; duration: 6000 }
                    NumberAnimation { to: 0.85; duration: 6000 }
                }
                // Crescent shadow
                Rectangle {
                    width: 14; height: 14; radius: 7
                    x: 6; y: -2
                    color: skyBg.color
                }
            }

            // Stars
            Repeater {
                model: 14
                Rectangle {
                    x: (index * 73 + 17) % (frogScene.width - 10)
                    y: (index * 41 + 5)  % 44
                    width: 2; height: 2; radius: 1
                    color: "white"
                    opacity: 0.0
                    SequentialAnimation on opacity {
                        loops: Animation.Infinite
                        PauseAnimation  { duration: index * 320 }
                        NumberAnimation { to: 0.9; duration: 600 }
                        NumberAnimation { to: 0.1; duration: 700 }
                    }
                }
            }

            // Rain drops
            Repeater {
                model: root.christmasMode ? 0 : 18
                Rectangle {
                    id: rainDrop
                    property real startX: (index * 43 + 7) % (frogScene.width - 4)
                    x: startX
                    y: -12
                    width: 1; height: 8
                    color: "#88ccff"
                    opacity: 0.0
                    radius: 1
                    SequentialAnimation on y {
                        loops: Animation.Infinite
                        PauseAnimation  { duration: index * 190 + 100 }
                        NumberAnimation { from: -12; to: frogScene.height; duration: 900; easing.type: Easing.Linear }
                    }
                    SequentialAnimation on opacity {
                        loops: Animation.Infinite
                        PauseAnimation  { duration: index * 190 + 100 }
                        NumberAnimation { to: 0.55; duration: 100 }
                        NumberAnimation { to: 0.55; duration: 700 }
                        NumberAnimation { to: 0.0;  duration: 100 }
                    }
                }
            }

            // ── Pond ──────────────────────────────────────────────────────
            Rectangle {
                id: pond
                x: 8
                anchors.bottom: parent.bottom
                width: parent.width - 16
                height: 90
                color: root.christmasMode ? "#16506b" : "#0d3b2e"
                radius: 14

                // Theluji ukingoni mwa bwawa
                Rectangle {
                    visible: root.christmasMode
                    width: parent.width; height: 9; radius: 5
                    color: "#eef7ff"
                    Repeater {
                        model: 9
                        Rectangle {
                            x: index * (pond.width - 26) / 8
                            y: -4 + (index % 3)
                            width: 26; height: 11; radius: 6
                            color: "#eef7ff"
                        }
                    }
                }

                // Water shimmer overlay
                Rectangle {
                    anchors.fill: parent; radius: parent.radius
                    color: "transparent"
                    Rectangle {
                        width: parent.width * 0.6
                        height: 3; radius: 2
                        anchors.horizontalCenter: parent.horizontalCenter
                        y: 18
                        color: "#1a6a50"; opacity: 0.4
                        SequentialAnimation on width {
                            loops: Animation.Infinite
                            NumberAnimation { to: pond.width * 0.3; duration: 1800; easing.type: Easing.SineCurve }
                            NumberAnimation { to: pond.width * 0.6; duration: 1800; easing.type: Easing.SineCurve }
                        }
                    }
                }

                // Water ripple rings
                Repeater {
                    model: 3
                    Rectangle {
                        property real baseSize: 28 + index * 20
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.verticalCenterOffset: 18
                        width: baseSize; height: baseSize * 0.32
                        radius: width / 2
                        color: "transparent"
                        border.color: "#1a7a5a"; border.width: 1
                        opacity: 0.0
                        SequentialAnimation on opacity {
                            loops: Animation.Infinite
                            PauseAnimation  { duration: index * 700 + 200 }
                            NumberAnimation { to: 0.7; duration: 400 }
                            NumberAnimation { to: 0.0; duration: 900 }
                        }
                        SequentialAnimation on width {
                            loops: Animation.Infinite
                            PauseAnimation  { duration: index * 700 + 200 }
                            NumberAnimation { to: baseSize * 1.7; duration: 1300 }
                            NumberAnimation { to: baseSize;       duration: 0    }
                        }
                    }
                }

                // ── Fish swimming ─────────────────────────────────────────
                Item {
                    id: fish
                    width: 28; height: 12
                    y: 52
                    x: -30

                    SequentialAnimation on x {
                        loops: Animation.Infinite
                        NumberAnimation { from: -30; to: pond.width + 10; duration: 5000; easing.type: Easing.Linear }
                        PauseAnimation  { duration: 800 }
                    }

                    // Fish body
                    Rectangle {
                        width: 20; height: 10; radius: 6
                        anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter
                        color: "#ff8844"
                        // Eye
                        Rectangle {
                            width: 3; height: 3; radius: 2
                            anchors.right: parent.right; anchors.rightMargin: 3
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.verticalCenterOffset: -1
                            color: "black"
                        }
                    }
                    // Tail fin
                    Rectangle {
                        width: 10; height: 12; radius: 3
                        anchors.left: parent.left; anchors.verticalCenter: parent.verticalCenter
                        color: "#ff6622"
                        rotation: 0
                        SequentialAnimation on rotation {
                            loops: Animation.Infinite
                            NumberAnimation { to:  20; duration: 250 }
                            NumberAnimation { to: -20; duration: 250 }
                        }
                    }
                }
            }

            // Lily pad
            Rectangle {
                id: lilyPad
                width: 72; height: 26
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 32
                color: "#2d7a2d"; radius: 36
                Rectangle {
                    width: 16; height: 16; radius: 8
                    color: pond.color
                    anchors.right: parent.right; anchors.rightMargin: -4
                    anchors.verticalCenter: parent.verticalCenter
                }
                SequentialAnimation on anchors.bottomMargin {
                    loops: Animation.Infinite
                    NumberAnimation { to: 30; duration: 900; easing.type: Easing.SineCurve }
                    NumberAnimation { to: 32; duration: 900; easing.type: Easing.SineCurve }
                }
            }

            // ── Frog ──────────────────────────────────────────────────────
            Item {
                id: frog
                width: 54; height: 62
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 40

                // Wobble rotation while typing
                SequentialAnimation on rotation {
                    loops: Animation.Infinite
                    NumberAnimation { to:  2; duration: 200 }
                    NumberAnimation { to: -2; duration: 200 }
                    NumberAnimation { to:  0; duration: 200 }
                    PauseAnimation  { duration: 1400 }
                }

                SequentialAnimation on anchors.bottomMargin {
                    loops: Animation.Infinite
                    NumberAnimation { to: 42; duration: 900; easing.type: Easing.SineCurve }
                    NumberAnimation { to: 40; duration: 900; easing.type: Easing.SineCurve }
                }

                // Body
                Rectangle {
                    id: frogBody
                    width: 44; height: 34
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.bottom; anchors.bottomMargin: 10
                    radius: 18; color: "#3cb043"
                    border.color: "#2a8a30"; border.width: 1

                    // Belly
                    Rectangle {
                        width: 28; height: 20
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom; anchors.bottomMargin: 2
                        radius: 12; color: "#a8e6a0"
                    }

                    // ── Mouth (opens/closes while speaking) ───────────────
                    Rectangle {
                        id: mouthOuter
                        width: 18; height: 6; radius: 3
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom; anchors.bottomMargin: 4
                        color: "#1a5c1a"
                        clip: true

                        Rectangle {
                            id: mouthInner
                            width: parent.width - 4; height: 4; radius: 2
                            anchors.horizontalCenter: parent.horizontalCenter
                            anchors.bottom: parent.bottom; anchors.bottomMargin: 0
                            color: "#cc2222"
                            // Tongue tip
                            Rectangle {
                                width: 6; height: 3; radius: 2
                                anchors.horizontalCenter: parent.horizontalCenter
                                anchors.bottom: parent.bottom
                                color: "#ff4444"
                            }
                        }

                        // Mouth open/close sync with typing
                        SequentialAnimation on height {
                            loops: Animation.Infinite
                            NumberAnimation { to: 10; duration: 150 }
                            NumberAnimation { to: 3;  duration: 150 }
                            NumberAnimation { to: 8;  duration: 150 }
                            NumberAnimation { to: 3;  duration: 150 }
                            PauseAnimation  { duration: 1800 }
                        }
                    }
                }

                // Left eye
                Rectangle {
                    width: 12; height: 12; radius: 6
                    x: frogBody.x - 2
                    anchors.bottom: frogBody.top; anchors.bottomMargin: -6
                    color: "#3cb043"; border.color: "#2a8a30"; border.width: 1
                    Rectangle {
                        width: 7; height: 7; radius: 4
                        anchors.centerIn: parent; color: "black"
                        Rectangle {
                            width: 2; height: 2; radius: 1
                            anchors.top: parent.top; anchors.left: parent.left
                            anchors.topMargin: 1; anchors.leftMargin: 1
                            color: "white"
                        }
                    }
                }

                // Right eye — blinks
                Rectangle {
                    id: rightEyeBall
                    width: 12; height: 12; radius: 6
                    x: frogBody.x + frogBody.width - 10
                    anchors.bottom: frogBody.top; anchors.bottomMargin: -6
                    color: "#3cb043"; border.color: "#2a8a30"; border.width: 1
                    Rectangle {
                        width: 7; height: 7; radius: 4
                        anchors.centerIn: parent; color: "black"
                        Rectangle {
                            width: 2; height: 2; radius: 1
                            anchors.top: parent.top; anchors.left: parent.left
                            anchors.topMargin: 1; anchors.leftMargin: 1
                            color: "white"
                        }
                    }
                    SequentialAnimation on height {
                        loops: Animation.Infinite
                        PauseAnimation  { duration: 3200 }
                        NumberAnimation { to: 1;  duration: 80 }
                        NumberAnimation { to: 12; duration: 80 }
                    }
                }

                // Left arm
                Rectangle {
                    id: leftArm
                    width: 18; height: 7; radius: 4
                    color: "#3cb043"
                    anchors.left: frogBody.left; anchors.leftMargin: -12
                    anchors.bottom: frogBody.bottom; anchors.bottomMargin: 12
                    rotation: -30
                    // Left finger tap
                    SequentialAnimation on anchors.bottomMargin {
                        loops: Animation.Infinite
                        NumberAnimation { to: 14; duration: 160 }
                        NumberAnimation { to: 12; duration: 160 }
                        PauseAnimation  { duration: 480 }
                    }
                }

                // Kofia ya Santa
                Item {
                    visible: root.christmasMode
                    width: 34; height: 24
                    x: 10; y: -5
                    z: 2
                    Canvas {
                        anchors.fill: parent
                        onPaint: {
                            var ctx = getContext("2d");
                            ctx.clearRect(0, 0, width, height);
                            ctx.fillStyle = "#d62828";
                            ctx.beginPath();
                            ctx.moveTo(5, 19);
                            ctx.quadraticCurveTo(14, -4, 31, 8);
                            ctx.lineTo(27, 19);
                            ctx.closePath();
                            ctx.fill();
                        }
                    }
                    Rectangle { x: 3;  y: 17; width: 28; height: 7; radius: 4; color: "white" }
                    Rectangle { x: 27; y: 5;  width: 8;  height: 8; radius: 4; color: "white" }
                }

                // Right arm
                Rectangle {
                    id: rightArm
                    width: 18; height: 7; radius: 4
                    color: "#3cb043"
                    anchors.right: frogBody.right; anchors.rightMargin: -12
                    anchors.bottom: frogBody.bottom; anchors.bottomMargin: 12
                    rotation: 30
                    // Right finger tap (offset timing)
                    SequentialAnimation on anchors.bottomMargin {
                        loops: Animation.Infinite
                        PauseAnimation  { duration: 320 }
                        NumberAnimation { to: 14; duration: 160 }
                        NumberAnimation { to: 12; duration: 160 }
                        PauseAnimation  { duration: 320 }
                    }
                }
            }

            // ── Laptop ────────────────────────────────────────────────────
            Item {
                id: laptop
                width: 52; height: 36
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom; anchors.bottomMargin: 36

                SequentialAnimation on anchors.bottomMargin {
                    loops: Animation.Infinite
                    NumberAnimation { to: 38; duration: 900; easing.type: Easing.SineCurve }
                    NumberAnimation { to: 36; duration: 900; easing.type: Easing.SineCurve }
                }

                Rectangle {
                    id: laptopScreen
                    width: 46; height: 28
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    radius: 3; color: "#1a1a2e"
                    border.color: "#555"; border.width: 1

                    // Cursor blink
                    Rectangle {
                        id: cursor
                        width: 2; height: 8
                        x: 6; y: 6
                        color: "#00ff88"
                        SequentialAnimation on opacity {
                            loops: Animation.Infinite
                            NumberAnimation { to: 0.0; duration: 500 }
                            NumberAnimation { to: 1.0; duration: 500 }
                        }
                        // Cursor moves right as frog "types"
                        SequentialAnimation on x {
                            loops: Animation.Infinite
                            NumberAnimation { from: 6; to: 38; duration: 3000; easing.type: Easing.Linear }
                            NumberAnimation { to: 6; duration: 0 }
                        }
                    }

                    // Code lines that grow as typed
                    Repeater {
                        model: 3
                        Rectangle {
                            x: 6
                            y: 6 + index * 7
                            width: 0
                            height: 2
                            color: ["#00ff88","#66aaff","#ffaa44"][index]
                            opacity: 0.85
                            SequentialAnimation on width {
                                loops: Animation.Infinite
                                PauseAnimation  { duration: index * 1000 }
                                NumberAnimation { from: 0; to: [24, 32, 20][index]; duration: 1200; easing.type: Easing.OutCubic }
                                PauseAnimation  { duration: 3000 - index * 1000 }
                                NumberAnimation { to: 0; duration: 0 }
                            }
                        }
                    }
                }

                // Laptop base
                Rectangle {
                    width: 52; height: 5
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.bottom
                    radius: 2; color: "#888"
                    border.color: "#555"; border.width: 1
                }
            }

            // ── QSettings — kukumbuka jina na phrases zilizosomwa ─────────
            Settings {
                id: frogSettings
                category: "FrogGreeting"
                property string savedName: ""
                property string seenPhrases: ""  // phrases zilizosomwa, separator "||"
            }

            // ── State: "ask" | "chat" ─────────────────────────────────────
            property string greetMode: "ask"
            property string userName: ""

            // ── Contacts (badilisha maelezo hapa) ─────────────────────────
            readonly property string contactWhatsApp: "https://wa.me/255789081122?text=Habari%2C%20nataka%20kujua%20zaidi%20kuhusu%20huduma%20zako"
            readonly property string contactWebsite:  "https://magabelab-tz.web.app"
            readonly property string contactEmail:    "mailto:magabelab.tz@gmail.com?subject=Nahitaji%20Huduma%20za%20Tech"

            function showPromo() {
                typeTimer.stop();
                pauseTimer.stop();
                frogScene.greetMode = "promo";
            }

            function hidePromo() {
                frogScene.greetMode = "chat";
                if (frogScene.sessionPhrases.length > 0) {
                    frogScene.typeNextPhrase();
                }
            }

            // ── Pool kubwa ya phrases (elimu + sayansi) ───────────────────
            // Zinachanganywa kwa nasibu kila app inapoanza
            property var allPhrases: [
                // --- KOMPYUTA, CODING NA AI ---
                "Coding ni kutatua matatizo kwa herufi! ⌨️",
                "Usihofu 'Error', hiyo ni fursa ya kujifunza 🐛",
                "AI haitachukua kazi yako, mtu anayeijua AI ndiye atakayeichukua! 🤖",
                "Kila programu kubwa ilianza na 'Hello World' 🌍",
                "Programmer ni mchawi anayetumia 'logic' badala ya fimbo! ✨",
                "Python siyo nyoka tu, ni lugha ya kutajirika! 🐍",
                "Data ndiyo dhahabu mpya ya karne hii 💎",
                "Keyboard yako ni silaha ya ukombozi wa fikra ⚔️",
                "Algorithm ndiyo ramani ya kuelekea kwenye jibu 🗺️",
                "Internet ni darasa kubwa zaidi duniani — fungua mlango! 🌐",
                "Simu yako ina nguvu kuliko kompyuta iliyopeleka watu mwezini! 🚀",
                "Jifunze kutoa amri kwa kompyuta, siyo kupewa amri na simu 📱",
                "Kusoma 'Code' za wengine ni kama kusoma kitabu cha siri 📖",
                "Debugging ni kama kuwa mpelelezi kwenye sinema ya kusisimua 🔍",
                "Open Source: Ujuzi wa pamoja unajenga dunia bora 🤝",
                "Usiwe mtumiaji tu wa apps, uwe mtengenezaji! 🛠️",
                "Cloud Computing: Ofisi yako iko popote ulipo ☁️",
                "Cyber Security: Linda taarifa zako, linda mustakabali wako 🛡️",
                "Blockchain siyo Bitcoin tu, ni mfumo wa uaminifu wa kidijitali ⛓️",
                "Kila 'Click' unayofanya ina hesabu nyuma yake 🖱️",

                // --- HISABATI (Lugha ya Ulimwengu) ---
                "Hesabu ni muziki wa akili 🎵",
                "Pi (π) haina mwisho, kama ndoto zako! ♾️",
                "Maisha ni equation; ukitaka matokeo bora, badili 'Variables' 🧮",
                "Kujua hesabu ni kuwa na jicho la tatu la kuona dunia 👁️",
                "Zero (0) kama namba ilikuzwa India ya kale — nguvu ya 'hakuna'! 0️⃣",
                "Asilimia ni mchezo wa namba, uelewe uwe tajiri 📈",
                "Fibonacci yuko kwenye ua, konokono, na hata galaxy! 🌀",
                "Jiometri: Jifunze pembe za dunia ili usichanganywe 📐",
                "Hisabati ni lugha pekee ambayo haina uongo 💯",
                "Ukielewa hesabu, umeelewa jinsi ulimwengu unavyopumua 🌍",

                // --- SAYANSI NA TEKNOLOJIA (General Science) ---
                "Sayansi siyo somo, ni jinsi unavyofikiri 🧠",
                "Atomu ni ndogo, lakini nguvu yake inatikisa dunia 💥",
                "Mvuto wa dunia (Gravity) unatuweka sote pamoja 🌏",
                "Mwanga una kasi, lakini mawazo yako yana kasi zaidi! ⚡",
                "DNA ni 'Source Code' ya mwili wako 🧬",
                "Seli trilioni 37 zinafanya kazi ili wewe uweze kucheka leo 😊",
                "Kila unachokiona kimeundwa na nyota zilizolipuka miaka bilioni iliyopita ✨",
                "Biolojia ni teknolojia ya asili — isome! 🌿",
                "Kemia ni mapenzi kati ya elementi mbili 🧪",
                "Fizikia inakufundisha kwanini ndege inapaa na jiwe linaanguka ✈️",

                // --- MOTISHA NA UJASIRI (Growth Mindset) ---
                "Tanzania inasubiri 'Silicon Valley' yake — ianzishe wewe! 🇹🇿",
                "Hakuna akili ndogo, kuna akili ambayo haijachokozwa tu ⚡",
                "Elimu ni ufunguo, lakini 'Action' ndiyo inayofungua mlango 🔑",
                "Ujuzi ni mali ambayo mwizi hawezi kuiba 📚",
                "Kufeli ni sehemu ya 'Beta Testing' ya maisha yako 🛠️",
                "Usilinganishe 'Step 1' yako na 'Step 100' ya mtu mwingine 🌱",
                "Mtaalamu yeyote alianza kama mgeni anayeuliza maswali ❓",
                "Akili yako ni kama misuli; itumie ili ikue 💪",
                "Soma leo ili uongoze kesho 🎓",
                "Kutaka kujua (Curiosity) ni chanzo cha uvumbuzi wote 🔭",
                "Ubunifu hauna kikomo, labda tu kile unachojiwekea akilini 🌈",
                "Wenye ndoto kubwa hawalali, wanafanya kazi! 🚀",
                "Mazingira yako yasikuamulie ukubwa wa fikra zako 🏔️",
                "Jifunze kitu kipya kila siku, hata kama ni kidogo 🤏",
                "Teknolojia ni daraja la kumtoa kijana wa kijijini na kumpeleka duniani 🌉",
                "Kuwa 'Problem Solver', siyo 'Problem Complainer' 💡",
                "Dunia haina upendeleo, inajali nani ana ujuzi zaidi 🌍",
                "Usiogope kuuliza 'Kwa nini?'; hapo ndipo sayansi huanzia 🧐",
                "Kila kosa ni 'Log' ya kukuonyesha wapi pa kurekebisha 📝",
                "Wewe ni mbunifu wa maisha yako mwenyewe 🎨",

                // --- AI NA FUTURE TRENDS ---
                "AI ni msaidizi wako, mfundishe akusaidie kazi 🤖",
                "Machine Learning: Mashine zinajifunza, na wewe je? 🧠",
                "Magari yanayojiendesha yanakuja, yaandae barabara zetu kidijitali 🚗",
                "Roboti hazitachukua nafasi ya binadamu, zitachukua kazi zenye kuchosha 🦾",
                "Virtual Reality (VR): Tembelea ulimwengu mwingine ukiwa chumbani kwako 🥽",
                "3D Printing: Badili mawazo yako kuwa vitu halisi papo hapo 🖨️",
                "Big Data: Maamuzi bora yanatolewa na namba, siyo hisia 📊",
                "Internet of Things (IoT): Hebu fikiria jokofu likikuambia maziwa yameisha! 🥛",
                "SpaceX inaenda Mars, Tanzania iende wapi? Anza kufikiri 🚀",
                "Teknolojia ya kijani (Green Tech) ndiyo itakayookoa dunia yetu 🌳",

                // --- ZAIDI KWA AJILI YA VIJANA WA TZ (Local Touch) ---
                "Kijana wa kitanzania: Coding ni ajira bila kusubiri barua! 💼",
                "Tumia bando lako kupata ujuzi, siyo kupata 'likes' tu 📱",
                "Mwanza kumenoga kwa mawe, iweke Mwanza kwenye ramani ya tech 💎",
                "Dar es Salaam ina joto, lakini akili yako iwe na 'Cool' ya AI 🧊",
                "Kilimo kwanza, teknolojia mbele — tumia Drone shambani! 🚁",
                "Utalii wetu unaweza kuboreshwa kwa Apps bora zaidi 🦁",
                "Kiswahili ni lugha yetu, kitafsiri kwenye msimbo wa kompyuta 🇹🇿",
                "Usiishie kuwa 'Technician', kuwa 'Engineer' wa fikra 🏗️",
                "Vijana wa Arusha: Chuga ina vipaji, vigeuze kuwa Programu! 🏔️",
                "Kutoka Mbeya hadi Mtwara, internet ni moja — jifunze! 🌊",
                "Biashara ya sasa hivi inahitaji 'Website', siyo bango pekee 🏢",
                "Software Engineering ni biashara isiyohitaji fremu ya duka 🏪",
                "Unajua kurekebisha simu? Jifunze na kutengeneza mifumo yake 📲",
                "Dunia ni kijiji, na wewe ni mkazi wa kidijitali 🏠",
                "Kuwa 'Blogger' ni vizuri, lakini kuwa 'Developer' ni bora zaidi 💻",
                "Afya ya jamii inaweza kuimarishwa na Data unazokusanya 🏥",
                "Elimu ya bure iko YouTube, nidhamu ya kuisoma iko kwako 📺",
                "Usiogope Hesabu, hesabu ndiyo lugha ya mzungu, mwarabu na mwafrika 🤝",
                "Kompyuta haina ubaguzi; inakupa unachostahili kulingana na juhudi zako ⚖️",
                "Kazi za kesho hazijavumbuliwa bado — zivumbue wewe! 🧪",
                "Uvumbuzi ni kuona kile kila mtu anakiona, na kufikiri kile hakuna aliyefikiri 💭",
                "Mwanasayansi wa kwanza wa Tanzania anaweza kuwa wewe 🥇",
                "Tanzania ya kidijitali inajengwa na mistari ya code unayoandika leo 🏗️",
                "Weka 'Comment' kwenye code zako, na weka 'Impact' kwenye jamii yako ✍️",
                "Sayansi ni urithi wetu sote, siyo wa watu fulani tu 🏛️",
                "Usiishie kusoma vitabu, anza kuandika historia yako ya tech 🖋️",
                "Kila mtoto wa kitanzania ana uwezo wa kuwa Elon Musk wa Afrika 🦁",
                "Ubunifu ni kutumia rasilimali chache kupata matokeo makubwa 💡",
                "Nguvu ya atomu iko ndani ya elimu unayopata sasa ⚛️",
                "Maisha ni kama mchezo wa video; pambana uende 'Level' inayofuata! 🎮",

                // Sayansi ya jumla
                "Sayansi ni uchawi wa kweli! ✨",
                "Ulimwengu una siri nyingi — tafuta! 🔭",
                "Newton aliona tofaa, akapata sheria! 🍎",
                "DNA ni msimbo wa maisha yetu 🧬",
                "Angani kuna nyota zaidi ya mchanga! 🌌",
                "Mwanga husafiri kwa km 300,000 kwa sekunde ⚡",
                "Octopusi ana akili tisa! 🐙",
                "Mvuto wa dunia hushikilia kila kitu 🌍",
                "Sauti ni mawimbi ya hewa inayotetemeka 🎵",
                "Jua ni nyota — iliyo karibu nawe! ☀️",
                // Kompyuta & coding
                "Msimbo ni lugha ya siku zijazo 💻",
                "Hitilafu ni mwalimu bora wa programu 🐛",
                "Algorithm ni njia ya kufikia jibu 🗺️",
                "Python, Java, C++ — chagua silaha yako! ⚔️",
                "Kila app ilianza na mstari mmoja wa code",
                "Binary: 0 na 1 zinajenga dunia yote 🔢",
                "Internet ilianza na kompyuta 4 tu! 🌐",
                "Debug leo, shangilia kesho 🎉",
                "Open source = ujuzi wa pamoja 🤝",
                "Kompyuta ya kwanza ilikuwa kubwa kama chumba 🏠",
                // Hisabati
                "Hisabati ni lugha ya ulimwengu 📐",
                "Pi = 3.14159... haina mwisho! ♾️",
                "Fibonacci yuko kila mahali asiliani 🌀",
                "Hesabu ni nguvu ya uchumi 💰",
                "Zero ilivumbua nguvu kubwa ya hesabu! 0️⃣",
                // Elimu & motisha
                "Ujuzi ni utajiri usioibwa 📚",
                "Soma leo, ongoza kesho 🎓",
                "Akili ni mali — itumie vizuri! 🧠",
                "Elimu haina mwisho wala kikomo",
                "Swali moja linaweza kubadilisha dunia ❓",
                "Einstein alipofeli — aliendelea tu! 💪",
                "Jifunze kwa makosa, siyo kwa hofu",
                "Kila mtaalamu alikuwa mgeni kwanza 🌱",
                "Soma, jaribu, anguka, simama, rudia ♻️",
                "Tanzania ina akili nyingi — itumie! 🇹🇿",
                // Mazingira & biolojia
                "Miti inazalisha hewa tunayopumua 🌳",
                "Bahari inafunika 71% ya dunia 🌊",
                "Mwili wako una seli trilioni 37! 🦠",
                "Moyo hudunda mara 100,000 kwa siku ❤️",
                "Ubongo wako ni kompyuta bora zaidi 🧠"
            ]

            // Huonekana mwanzoni mwa maongezi wakati wa sikukuu
            readonly property var christmasPhrases: [
                "Upendo na amani viwe nawe msimu huu 🎄",
                "Zawadi bora msimu huu ni ujuzi mpya 🎁",
                "Santa angetumia algorithm gani kufika kila nyumba? 🎅",
                "Kula pilau, pumzika, kisha soma kidogo 🍛",
                "Washirikishe wengine furaha na maarifa ✨",
                "Taa za Krismasi ni saketi za umeme — sayansi kila mahali! 💡",
                "Fuwele za theluji zina pande sita ❄️",
                "Mwaka " + root.newYear + " uwe mwaka wako wa kujifunza coding! 💻",
                "Safiri salama msimu huu wa sikukuu 🚌"
            ]

            // Phrases za session hii (hazijasomwa bado)
            property var sessionPhrases: []
            property int phraseIdx: 0

            // ── Seen-set helpers ──────────────────────────────────────────

            // Soma seen set kutoka QSettings → JavaScript Set-like object (plain object)
            function loadSeenSet() {
                var raw = frogSettings.seenPhrases;
                if (raw === "" || raw === undefined) { return {}; }
                var obj = {};
                var parts = raw.split("||");
                for (var i = 0; i < parts.length; i++) {
                    if (parts[i] !== "") { obj[parts[i]] = true; }
                }
                return obj;
            }

            // Hifadhi seen set kwenye QSettings
            function saveSeenSet(obj) {
                var keys = [];
                for (var k in obj) { if (obj.hasOwnProperty(k)) { keys.push(k); } }
                frogSettings.seenPhrases = keys.join("||");
            }

            // Ongeza phrase moja kwenye seen set na hifadhi
            function markSeen(phrase) {
                // Salamu na maneno ya sikukuu hayahifadhiwi
                if (frogScene.allPhrases.indexOf(phrase) < 0) { return; }
                var obj = loadSeenSet();
                obj[phrase] = true;
                saveSeenSet(obj);
            }

            // Chuja phrases ambazo hazijasomwa bado
            function getUnseen() {
                var seen = loadSeenSet();
                var unseen = [];
                for (var i = 0; i < frogScene.allPhrases.length; i++) {
                    var p = frogScene.allPhrases[i];
                    if (!seen[p]) { unseen.push(p); }
                }
                return unseen;
            }

            // Fisher-Yates shuffle
            function shufflePhrases(arr) {
                var a = arr.slice();
                for (var i = a.length - 1; i > 0; i--) {
                    var j = Math.floor(Math.random() * (i + 1));
                    var tmp = a[i]; a[i] = a[j]; a[j] = tmp;
                }
                return a;
            }

            // Jenga session — greetings + unseen phrases zilizoshufflewa
            function buildSession(name) {
                var unseen = getUnseen();
                if (unseen.length === 0) {
                    // Bank imeisha — futa seen set, anza upya na zote
                    frogSettings.seenPhrases = "";
                    unseen = frogScene.allPhrases.slice();
                }
                var greetings = [
                    "Habari " + name + "! 😊",
                    "Karibu " + name + "! 🐸",
                    name + ", tujifunze pamoja! 📚",
                    name + ", wewe ni programu inayokua! 💻"
                ];
                if (root.christmasMode) {
                    greetings = ["Krismasi Njema " + name + "! 🎅"]
                                .concat(shufflePhrases(frogScene.christmasPhrases));
                }
                return greetings.concat(shufflePhrases(unseen));
            }

            // Anza maongezi
            function startChat(name) {
                frogScene.userName = name;
                frogScene.greetMode = "chat";
                frogScene.sessionPhrases = buildSession(name);
                frogScene.phraseIdx = 0;
                typeNextPhrase();
            }

            // Andika phrase — inaita markSeen BAADA ya phrase kukamilika (katika pauseTimer)
            function typeNextPhrase() {
                if (frogScene.sessionPhrases.length === 0) { return; }
                var p = frogScene.sessionPhrases[frogScene.phraseIdx];
                if (p === undefined) { return; }
                bubbleText.startTypewriter(p);
            }

            // confirmName iko katika frogScene scope — inafanya kazi!
            function confirmName() {
                var name = nameInput.text.trim();
                if (name.length === 0) { return; }
                frogSettings.savedName = name;
                frogSettings.seenPhrases = "";  // anza upya kwa jina jipya
                nameInput.text = "";
                nameInput.focus = false;
                Qt.inputMethod.hide();
                frogScene.startChat(name);
            }

            // Badili jina — rudi kwenye ask mode
            function resetName() {
                typeTimer.stop();
                pauseTimer.stop();
                frogSettings.savedName = "";
                frogSettings.seenPhrases = "";
                nameInput.text = "";
                bubbleText.fullText = "";
                bubbleText.charCount = 0;
                frogScene.greetMode = "ask";
                Qt.callLater(function() {
                    bubbleText.startTypewriter("Unaitwa nani? 🐸");
                });
            }

            // Angalia QSettings wakati wa kuanza
            Component.onCompleted: {
                if (frogSettings.savedName !== "") {
                    // Jina linajulikana — ruka moja kwa moja kwenye chat
                    frogScene.startChat(frogSettings.savedName);
                } else {
                    // Uliza jina
                    frogScene.greetMode = "ask";
                    bubbleText.startTypewriter("Unaitwa nani? 🐸");
                }
            }

            // ── Santa na kulungu wakipita angani ──────────────────────────
            Text {
                id: santaRide
                visible: root.christmasMode
                text: "🦌🦌🎅🎁"
                font.pointSize: Qt.platform.os === "android" ? 14 : 11
                x: frogScene.width
                y: 48
                SequentialAnimation {
                    running: root.christmasMode && root.visible
                    loops: Animation.Infinite
                    PauseAnimation { duration: 2500 }
                    NumberAnimation {
                        target: santaRide; property: "x"
                        from: frogScene.width; to: -santaRide.width
                        duration: 7000
                    }
                    PauseAnimation { duration: 6000 }
                }
            }

            // ── Mti wa Krismasi na zawadi ─────────────────────────────────
            Item {
                id: xmasTree
                visible: root.christmasMode
                width: 72; height: 104
                x: 18
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 62

                Canvas {
                    anchors.fill: parent
                    onPaint: {
                        var ctx = getContext("2d");
                        ctx.clearRect(0, 0, width, height);
                        ctx.fillStyle = "#6d4c2f";
                        ctx.fillRect(31, 86, 10, 18);
                        function tier(top, bottom, half, shade) {
                            ctx.fillStyle = shade;
                            ctx.beginPath();
                            ctx.moveTo(36, top);
                            ctx.lineTo(36 + half, bottom);
                            ctx.lineTo(36 - half, bottom);
                            ctx.closePath();
                            ctx.fill();
                        }
                        tier(40, 90, 36, "#1b7a3d");
                        tier(26, 66, 29, "#229049");
                        tier(12, 42, 21, "#2aa655");
                    }
                }

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: -4
                    text: "★"
                    color: "#ffd54a"
                    font.pixelSize: 22
                    scale: root.lightPhase === 0 ? 1.2 : 1.0
                    Behavior on scale { NumberAnimation { duration: 250 } }
                }

                Repeater {
                    model: [ [34,28], [27,39], [44,49], [28,59], [52,62], [17,83], [36,75], [55,83] ]
                    Rectangle {
                        x: modelData[0]; y: modelData[1]
                        width: 6; height: 6; radius: 3
                        color: root.lightColors[index % 4]
                        opacity: (index + root.lightPhase) % 3 !== 0 ? 1.0 : 0.3
                        Behavior on opacity { NumberAnimation { duration: 250 } }
                    }
                }

                // Zawadi
                Rectangle {
                    x: 2; y: 90; width: 18; height: 14; color: "#d62828"
                    Rectangle { x: 7; width: 4; height: parent.height; color: "#ffd54a" }
                }
                Rectangle {
                    x: 52; y: 93; width: 14; height: 11; color: "#1565c0"
                    Rectangle { x: 5; width: 4; height: parent.height; color: "white" }
                }
            }

            // ── Mtu wa theluji ────────────────────────────────────────────
            Item {
                visible: root.christmasMode
                width: 40; height: 66
                anchors.right: parent.right; anchors.rightMargin: 22
                anchors.bottom: parent.bottom; anchors.bottomMargin: 68

                Rectangle { x: 2;  y: 30; width: 36; height: 36; radius: 18; color: "#f4faff" }
                Rectangle { x: 8;  y: 12; width: 24; height: 24; radius: 12; color: "#ffffff" }
                Rectangle { x: 11; y: 0;  width: 18; height: 13; color: "#222222" }
                Rectangle { x: 6;  y: 12; width: 28; height: 3;  color: "#222222" }
                Rectangle { x: 14; y: 19; width: 3;  height: 3;  radius: 2; color: "black" }
                Rectangle { x: 23; y: 19; width: 3;  height: 3;  radius: 2; color: "black" }
                Rectangle { x: 19; y: 24; width: 11; height: 3;  radius: 1; color: "#ff7a1a" }
                Rectangle { x: 9;  y: 32; width: 22; height: 5;  radius: 2; color: "#d62828" }
                Rectangle { x: 18; y: 43; width: 4;  height: 4;  radius: 2; color: "#333333" }
                Rectangle { x: 18; y: 52; width: 4;  height: 4;  radius: 2; color: "#333333" }
            }

            // ── Speech bubble ─────────────────────────────────────────────
            Item {
                id: speechBubble
                // Max upana = scene - margins pande zote
                width: Math.min(bubbleRect.width, frogScene.width - 24)
                height: bubbleRect.height + 12
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 96

                SequentialAnimation on anchors.bottomMargin {
                    loops: Animation.Infinite
                    NumberAnimation { to: 100; duration: 1200; easing.type: Easing.SineCurve }
                    NumberAnimation { to: 96;  duration: 1200; easing.type: Easing.SineCurve }
                }

                Rectangle {
                    id: bubbleRect
                    // Upana unazingatia scene — maneno marefu yatafanya wrap
                    width: Math.min(bubbleText.implicitWidth + 24,
                                    frogScene.width - 24)
                    height: bubbleText.implicitHeight + 18
                    anchors.horizontalCenter: parent.horizontalCenter
                    radius: 12; color: "white"
                    border.color: "#3cb043"; border.width: 2
                    Behavior on height { NumberAnimation { duration: 150 } }
                    Behavior on width  { NumberAnimation { duration: 150 } }

                    Text {
                        id: bubbleText
                        anchors {
                            left: parent.left;   leftMargin: 12
                            right: parent.right; rightMargin: 12
                            top: parent.top;     topMargin: 9
                            bottom: parent.bottom; bottomMargin: 9
                        }
                        color: "#1a1a1a"
                        font.pointSize: Qt.platform.os === "android" ? 11 : 9
                        font.bold: true
                        wrapMode: Text.WordWrap
                        horizontalAlignment: Text.AlignHCenter

                        property string fullText: ""
                        property int charCount: 0
                        text: fullText.substring(0, charCount)

                        function startTypewriter(txt) {
                            if (txt === undefined || txt === null) { return; }
                            fullText = txt;
                            charCount = 0;
                            typeTimer.restart();
                        }

                        Timer {
                            id: typeTimer
                            interval: 72
                            repeat: true
                            running: false
                            onTriggered: {
                                if (bubbleText.charCount < bubbleText.fullText.length) {
                                    var step = 1;
                                    var code = bubbleText.fullText.charCodeAt(bubbleText.charCount);
                                    if (code >= 0xD800 && code <= 0xDBFF) { step = 2; }
                                    bubbleText.charCount += step;
                                } else {
                                    stop();
                                    if (frogScene.greetMode === "chat") {
                                        pauseTimer.restart();
                                    }
                                }
                            }
                        }

                        Timer {
                            id: pauseTimer
                            interval: 5500
                            repeat: false
                            onTriggered: {
                                // Hifadhi phrase iliyosomwa kikamilifu
                                var current = frogScene.sessionPhrases[frogScene.phraseIdx];
                                if (current !== undefined) {
                                    frogScene.markSeen(current);
                                }

                                var nextIdx = frogScene.phraseIdx + 1;

                                if (nextIdx >= frogScene.sessionPhrases.length) {
                                    // Session imeisha — jenga upya na phrases mpya (unseen)
                                    frogScene.sessionPhrases = frogScene.buildSession(frogScene.userName);
                                    nextIdx = 0;
                                }

                                frogScene.phraseIdx = nextIdx;
                                frogScene.typeNextPhrase();
                            }
                        }
                    }
                }

                // Bubble tail
                Canvas {
                    width: 14; height: 12
                    anchors.left: bubbleRect.left; anchors.leftMargin: 8
                    anchors.top: bubbleRect.bottom; anchors.topMargin: -2
                    onPaint: {
                        var ctx = getContext("2d");
                        ctx.clearRect(0, 0, width, height);
                        ctx.fillStyle   = "white";
                        ctx.strokeStyle = "#3cb043";
                        ctx.lineWidth   = 2;
                        ctx.beginPath();
                        ctx.moveTo(0, 0);
                        ctx.lineTo(14, 0);
                        ctx.lineTo(4, 12);
                        ctx.closePath();
                        ctx.fill();
                        ctx.stroke();
                    }
                }
            }

            // ── Input ya jina (inaonekana tu mode "ask") ──────────────────
            Item {
                id: inputPanel
                width: nameField.width + okBtn.width + 14
                height: 48
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 10
                visible: frogScene.greetMode === "ask"

                onVisibleChanged: {
                    if (visible) {
                        nameInput.forceActiveFocus();
                    }
                }

                Rectangle {
                    id: nameField
                    width: 180; height: 44; radius: 8
                    color: "#1a2e1a"
                    border.color: nameInput.activeFocus ? "#00ff88" : "#3cb043"
                    border.width: nameInput.activeFocus ? 2 : 1
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    Behavior on border.width { NumberAnimation { duration: 100 } }

                    TextInput {
                        id: nameInput
                        anchors.fill: parent; anchors.margins: 10
                        color: "#00ff88"
                        font.pointSize: Qt.platform.os === "android" ? 15 : 12
                        font.bold: true
                        maximumLength: 18; clip: true
                        verticalAlignment: TextInput.AlignVCenter

                        Text {
                            anchors.fill: parent
                            text: "Jina lako..."
                            color: "#336633"
                            font.pointSize: Qt.platform.os === "android" ? 15 : 12
                            verticalAlignment: Text.AlignVCenter
                            visible: nameInput.text.length === 0 && !nameInput.activeFocus
                        }

                        Keys.onReturnPressed: { frogScene.confirmName(); }
                        Keys.onEnterPressed:  { frogScene.confirmName(); }
                    }
                }

                Rectangle {
                    id: okBtn
                    width: okTxt.implicitWidth + 22; height: 44; radius: 8
                    color: okMA.pressed ? "#2a8a30" : "#3cb043"
                    anchors.left: nameField.right; anchors.leftMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    Behavior on color { ColorAnimation { duration: 100 } }

                    Text {
                        id: okTxt
                        anchors.centerIn: parent
                        text: "Sawa ✓"; color: "white"
                        font.pointSize: Qt.platform.os === "android" ? 15 : 12
                        font.bold: true
                    }
                    MouseArea {
                        id: okMA
                        anchors.fill: parent
                        onClicked: { frogScene.confirmName(); }
                    }
                }
            }

            // ── Kitufe cha "Badili jina" (chat mode tu) ───────────────────
            Rectangle {
                id: changeNameBtn
                visible: frogScene.greetMode === "chat"
                z: 10
                width: changeTxt.implicitWidth + 22
                height: 34
                radius: 17
                color: changeMA.pressed ? "#1a4a1a" : "#0d2e0d"
                border.color: "#3cb043"
                border.width: 1
                anchors.right: parent.right
                anchors.rightMargin: 10
                anchors.top: parent.top
                anchors.topMargin: 8
                Behavior on color { ColorAnimation { duration: 100 } }

                Text {
                    id: changeTxt
                    anchors.centerIn: parent
                    text: "✏️ " + frogScene.userName
                    color: "#00cc66"
                    font.pointSize: Qt.platform.os === "android" ? 12 : 10
                    font.bold: true
                }
                MouseArea {
                    id: changeMA
                    anchors.fill: parent
                    onClicked: { frogScene.resetName(); }
                }
            }

            // ── Kitufe cha promo — juu-kushoto (ask + chat mode) ─────────
            Rectangle {
                id: promoTriggerBtn
                visible: frogScene.greetMode === "chat" || frogScene.greetMode === "ask"
                z: 10
                width: promoTriggerTxt.implicitWidth + 22
                height: 34
                radius: 17
                color: promoTrigMA.pressed ? "#002244" : "#001a33"
                border.color: "#00aaff"
                border.width: 1
                anchors.left: parent.left
                anchors.leftMargin: 10
                anchors.top: parent.top
                anchors.topMargin: 8
                Behavior on color { ColorAnimation { duration: 100 } }

                Text {
                    id: promoTriggerTxt
                    anchors.centerIn: parent
                    text: "🌐 Huduma zangu"
                    color: "#00aaff"
                    font.pointSize: Qt.platform.os === "android" ? 12 : 10
                    font.bold: true
                }
                MouseArea {
                    id: promoTrigMA
                    anchors.fill: parent
                    onClicked: { frogScene.showPromo(); }
                }
            }

            // ── Panel ya promo ────────────────────────────────────────────
            Rectangle {
                id: promoPanel
                visible: frogScene.greetMode === "promo"
                anchors.fill: parent
                radius: 10
                color: "#050f1a"

                Column {
                    anchors.centerIn: parent
                    spacing: 10
                    width: parent.width - 32

                    // Kichwa
                    Text {
                        width: parent.width
                        text: "🐸 Je, unahitaji tovuti au aplikesheni?"
                        color: "#00ff88"
                        font.pointSize: Qt.platform.os === "android" ? 14 : 11
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.WordWrap
                    }

                    // Mstari mdogo wa maelezo
                    Text {
                        width: parent.width
                        text: "Wasiliana nami kupitia:"
                        color: "#558866"
                        font.pointSize: Qt.platform.os === "android" ? 10 : 8
                        horizontalAlignment: Text.AlignHCenter
                    }

                    // Vitufe vitatu vya contacts
                    // ── Website ───────────────────────────────────────────
                    Rectangle {
                        width: parent.width
                        height: webRow.implicitHeight + 18
                        radius: 10
                        color: webMA.pressed ? "#003322" : "#001a11"
                        border.color: "#00cc66"; border.width: 2
                        Behavior on color { ColorAnimation { duration: 100 } }

                        Row {
                            id: webRow
                            anchors.centerIn: parent
                            spacing: 10

                            Text {
                                text: "🌐"
                                font.pointSize: Qt.platform.os === "android" ? 20 : 16
                                anchors.verticalCenter: parent.verticalCenter
                            }
                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 2
                                Text {
                                    text: "Tovuti / Website"
                                    color: "#00cc66"
                                    font.pointSize: Qt.platform.os === "android" ? 13 : 10
                                    font.bold: true
                                }
                                Text {
                                    text: "https://magabelab-tz.web.app"
                                    color: "#447755"
                                    font.pointSize: Qt.platform.os === "android" ? 10 : 8
                                }
                            }
                        }
                        MouseArea {
                            id: webMA
                            anchors.fill: parent
                            onClicked: { Qt.openUrlExternally(frogScene.contactWebsite); }
                        }
                    }

                    // ── WhatsApp ──────────────────────────────────────────
                    Rectangle {
                        width: parent.width
                        height: waRow.implicitHeight + 18
                        radius: 10
                        color: waMA2.pressed ? "#1a4d2e" : "#0a2e1a"
                        border.color: "#25D366"; border.width: 2
                        Behavior on color { ColorAnimation { duration: 100 } }

                        Row {
                            id: waRow
                            anchors.centerIn: parent
                            spacing: 10

                            Text {
                                text: "💬"
                                font.pointSize: Qt.platform.os === "android" ? 20 : 16
                                anchors.verticalCenter: parent.verticalCenter
                            }
                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 2
                                Text {
                                    text: "WhatsApp"
                                    color: "#25D366"
                                    font.pointSize: Qt.platform.os === "android" ? 13 : 10
                                    font.bold: true
                                }
                                Text {
                                    text: "+255 789 081 122"
                                    color: "#1a7a40"
                                    font.pointSize: Qt.platform.os === "android" ? 10 : 8
                                }
                            }
                        }
                        MouseArea {
                            id: waMA2
                            anchors.fill: parent
                            onClicked: { Qt.openUrlExternally(frogScene.contactWhatsApp); }
                        }
                    }

                    // ── Email ─────────────────────────────────────────────
                    Rectangle {
                        width: parent.width
                        height: emailRow.implicitHeight + 18
                        radius: 10
                        color: emailMA.pressed ? "#1a1a33" : "#0a0a22"
                        border.color: "#aaaaff"; border.width: 2
                        Behavior on color { ColorAnimation { duration: 100 } }

                        Row {
                            id: emailRow
                            anchors.centerIn: parent
                            spacing: 10

                            Text {
                                text: "📧"
                                font.pointSize: Qt.platform.os === "android" ? 20 : 16
                                anchors.verticalCenter: parent.verticalCenter
                            }
                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 2
                                Text {
                                    text: "Barua pepe / Email"
                                    color: "#aaaaff"
                                    font.pointSize: Qt.platform.os === "android" ? 13 : 10
                                    font.bold: true
                                }
                                Text {
                                    text: "magabelab.tz@gmail.com"
                                    color: "#555588"
                                    font.pointSize: Qt.platform.os === "android" ? 10 : 8
                                }
                            }
                        }
                        MouseArea {
                            id: emailMA
                            anchors.fill: parent
                            onClicked: { Qt.openUrlExternally(frogScene.contactEmail); }
                        }
                    }

                    // ── Kitufe cha kurudi ─────────────────────────────────
                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: backTxt.implicitWidth + 30
                        height: 36
                        radius: 18
                        color: backMA.pressed ? "#1a1a1a" : "#0d0d0d"
                        border.color: "#444"; border.width: 1
                        Behavior on color { ColorAnimation { duration: 100 } }

                        Text {
                            id: backTxt
                            anchors.centerIn: parent
                            text: "← Rudi"
                            color: "#888888"
                            font.pointSize: Qt.platform.os === "android" ? 12 : 10
                            font.bold: true
                        }
                        MouseArea {
                            id: backMA
                            anchors.fill: parent
                            onClicked: { frogScene.hidePromo(); }
                        }
                    }
                }
            }

            // Fireflies
            Repeater {
                model: 6
                Rectangle {
                    x: (index * 57 + 30) % (frogScene.width - 40) + 10
                    y: 50 + (index * 23) % 55
                    width: 3; height: 3; radius: 2
                    color: "#ccff66"
                    opacity: 0.0
                    SequentialAnimation on opacity {
                        loops: Animation.Infinite
                        PauseAnimation  { duration: index * 900 + 400 }
                        NumberAnimation { to: 0.9; duration: 400 }
                        PauseAnimation  { duration: 300 }
                        NumberAnimation { to: 0.0; duration: 600 }
                    }
                    SequentialAnimation on x {
                        loops: Animation.Infinite
                        NumberAnimation { to: (index * 57 + 30) % (frogScene.width - 40) + 18; duration: 2000; easing.type: Easing.SineCurve }
                        NumberAnimation { to: (index * 57 + 30) % (frogScene.width - 40) + 10; duration: 2000; easing.type: Easing.SineCurve }
                    }
                }
            }
        }
    }

    // ── Theluji inayoanguka ───────────────────────────────────────────────
    Item {
        id: snowLayer
        anchors.top: menu.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: menu.height
        clip: true
        z: 20
        visible: root.christmasMode

        Repeater {
            model: root.christmasMode ? 30 : 0
            Rectangle {
                property real fall: 0
                readonly property real pos: (fall + ((index * 37) % 100) / 100) % 1
                width: 2 + index % 4; height: width; radius: width / 2
                color: "white"
                opacity: 0.3 + (index % 4) * 0.12
                x: ((index * 61 + 13) % 101) / 101 * snowLayer.width
                   + Math.sin(pos * Math.PI * 6) * (6 + (index % 5) * 3)
                y: pos * (snowLayer.height + 10) - 10
                NumberAnimation on fall {
                    from: 0; to: 1
                    duration: 16000 + (index % 7) * 3000
                    loops: Animation.Infinite
                    running: root.visible
                }
            }
        }
    }

    // Bottom cyan line — always sits just below the Column
    Rectangle {
        color: root.christmasMode ? "#d4a017" : "cyan"
        width: parent.width
        height: 2
        anchors.top: menu.bottom
        anchors.topMargin: 8
    }
}
