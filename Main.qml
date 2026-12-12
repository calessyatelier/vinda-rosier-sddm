import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    width: 1366; height: 768
    color: "#092D23"
    gradient: Gradient {
        GradientStop { position: 0; color: "#245740" }
        GradientStop { position: 1; color: "#061D16" }
    }
    Rectangle { anchors.fill: parent; anchors.margins: 16; color: "transparent"; border.color: "#000000"; border.width: 2 }
    Rectangle { anchors.fill: parent; anchors.margins: 23; color: "transparent"; border.color: "#000000" }
    
    Image {
        anchors.fill: parent
        source: config.Background || "background.svg"
        fillMode: Image.PreserveAspectCrop
        clip: true
    }

    Rectangle {
        anchors.fill: parent
        color: "#000000"
        opacity: 0.0
    }

    Rectangle {
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: parent.width * 0.25
        width: Math.min(500, parent.width - 40)
        height: loginPanel.implicitHeight + 60
        radius: 18
        color: "transparent"
        border.color: "#000000"
        border.width: 0
    }

ColumnLayout {
        id: loginPanel
        anchors.horizontalCenterOffset: parent.width * 0.25
        anchors.centerIn: parent
        width: Math.min(460, root.width - 80)
        spacing: 12
        Text { Layout.alignment: Qt.AlignHCenter; text: "V I N D A"; font.family: "serif"; font.pixelSize: 48; color: "#D4BC85" }
        Text { Layout.alignment: Qt.AlignHCenter; text: "R O S I E R"; font.pixelSize: 20; color: "#D4BC85" }
        Rectangle {
            Layout.alignment: Qt.AlignHCenter; Layout.preferredWidth: 76; Layout.preferredHeight: 76; radius: 38; color: "#123D2E"; border.color: "#000000"; border.width: 2
            Text { anchors.centerIn: parent; text: "R"; font.family: "serif"; font.pixelSize: 48; color: "#D4BC85" }
        }
        Text { Layout.alignment: Qt.AlignHCenter; text: username.text.trim().length > 0 ? "Bienvenue, " + username.text.trim().charAt(0).toUpperCase() + username.text.trim().slice(1) : "Bienvenue"; font.family: "serif"; font.pixelSize: 30; color: "#FAF8F1" }
        TextField {
            id: username
            Layout.fillWidth: true; Layout.preferredHeight: 48
            text: userModel.lastUser; placeholderText: "Nom d’utilisateur"; font.pixelSize: 22; color: "#182B22"
            background: Rectangle { color: "#FAF8F1"; radius: 5; border.color: "#000000" }
            onAccepted: password.forceActiveFocus()
        }
        TextField {
            id: password
            Layout.fillWidth: true; Layout.preferredHeight: 54
            placeholderText: "Mot de passe"; echoMode: TextInput.Password; font.pixelSize: 24; color: "#182B22"; focus: true
            background: Rectangle { color: "#FAF8F1"; radius: 5; border.color: "#000000"; border.width: 2 }
            onAccepted: root.submit()
        }
        ComboBox { id: sessions; Layout.fillWidth: true; Layout.preferredHeight: 42; model: sessionModel; textRole: "name"; currentIndex: sessionModel.lastIndex; font.pixelSize: 18 }
        Button {
            id: loginButton
            Layout.fillWidth: true; Layout.preferredHeight: 54; text: "Se connecter"
            contentItem: Text { text: loginButton.text; color: "#092D23"; font.pixelSize: 22; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
            background: Rectangle { color: loginButton.down ? "#A68B52" : "#D4BC85"; radius: 5; border.color: loginButton.activeFocus ? "white" : "#B89B62" }
            onClicked: root.submit()
        }
        Text { id: status; Layout.alignment: Qt.AlignHCenter; color: "#FFD0C8"; font.pixelSize: 18 }
        Text { Layout.alignment: Qt.AlignHCenter; text: "Élégance · Pouvoir · Distinction"; font.family: "serif"; font.italic: true; font.pixelSize: 20; color: "#D4BC85" }
    }
    function submit() {
        status.text = ""
        if (username.text.length && sessions.currentIndex >= 0) sddm.login(username.text, password.text, sessions.currentIndex)
    }
    Connections {
        target: sddm
        function onLoginFailed() { status.text = "Échec de l’authentification"; password.clear(); password.forceActiveFocus() }
    }
    Row {
        anchors.bottom: parent.bottom; anchors.bottomMargin: 36; anchors.horizontalCenter: parent.horizontalCenter; spacing: 18
        Button { text: "Redémarrer"; enabled: sddm.canReboot; onClicked: sddm.reboot() }
        Button { text: "Éteindre"; enabled: sddm.canPowerOff; onClicked: sddm.powerOff() }
    }
    Component.onCompleted: password.forceActiveFocus()
}
