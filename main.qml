import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.12
import QtQuick.Dialogs 1.3
Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
Row{
    Button
    {
        id:mybutton
        text: "open file"

        onClicked:
            myfiledialog.open()
    }
    Button
    {
        id:mybutton1
        text: "open folder"

        onClicked:
            myfolderdialog.open()
    }
}

    FileDialog{
        id:myfiledialog
        modality: Qt.ApplicationModal
        title: "choose a file"
        folder: shortcuts.pictures
        nameFilters: ["images file (*.png *.jpg)"]
        selectMultiple: true
        onAccepted:
            console.log(fileUrls)

    }



    FileDialog
    {
        id:myfolderdialog
        modality: Qt.ApplicationModal
        title: "choose a floder"
        selectMultiple: true
        selectFolder: true
        onAccepted:
            console.log(myfolderdialog.folder)

    }
}
