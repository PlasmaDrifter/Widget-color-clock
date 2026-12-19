import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM
import org.kde.kquickcontrols as KQuickControls

KCM.SimpleKCM {
    id: root

    property alias cfg_useCustomColor: useCustomColorCheckbox.checked
    property bool cfg_useCustomColorDefault
    property alias cfg_fontColor: fontColorButton.color
    property color cfg_fontColorDefault
    property alias cfg_useCustomFont: useCustomFontCheckbox.checked
    property bool cfg_useCustomFontDefault
    property string cfg_fontFamily
    property string cfg_fontFamilyDefault
    property alias cfg_fontBold: fontBoldCheckbox.checked
    property bool cfg_fontBoldDefault
    property alias cfg_fontItalic: fontItalicCheckbox.checked
    property bool cfg_fontItalicDefault
    property alias cfg_timeFontSize: timeFontSizeSpinBox.value
    property int cfg_timeFontSizeDefault
    property alias cfg_dateFontSize: dateFontSizeSpinBox.value
    property int cfg_dateFontSizeDefault
    property alias cfg_spacing: spacingSpinBox.value
    property int cfg_spacingDefault

    Kirigami.FormLayout {
        CheckBox {
            id: useCustomColorCheckbox
            Kirigami.FormData.label: "Custom Font Color:"
            text: "Use custom font color"
        }

        KQuickControls.ColorButton {
            id: fontColorButton
            Kirigami.FormData.label: "Font Color:"
            enabled: useCustomColorCheckbox.checked
        }

        CheckBox {
            id: useCustomFontCheckbox
            Kirigami.FormData.label: "Custom Font Family:"
            text: "Use custom font family"
        }

        ComboBox {
            id: fontFamilyComboBox
            Kirigami.FormData.label: "Font Family:"
            enabled: useCustomFontCheckbox.checked
            readonly property var sortedFamilies: Qt.fontFamilies().sort()
            model: sortedFamilies
            editable: true

            Component.onCompleted: {
                currentIndex = sortedFamilies.indexOf(root.cfg_fontFamily)
            }

            onActivated: {
                root.cfg_fontFamily = currentText
            }

            onEditTextChanged: {
                if (activeFocus && sortedFamilies.indexOf(editText) !== -1) {
                    root.cfg_fontFamily = editText
                }
            }

            Connections {
                target: root
                function onCfg_fontFamilyChanged() {
                    fontFamilyComboBox.currentIndex = fontFamilyComboBox.sortedFamilies.indexOf(root.cfg_fontFamily)
                }
            }
        }

        CheckBox {
            id: fontBoldCheckbox
            Kirigami.FormData.label: "Font Weight:"
            text: "Bold text"
        }

        CheckBox {
            id: fontItalicCheckbox
            Kirigami.FormData.label: "Font Style:"
            text: "Italic text"
        }

        SpinBox {
            id: timeFontSizeSpinBox
            Kirigami.FormData.label: "Time Font Size (px):"
            from: 0
            to: 200
            stepSize: 1
            textFromValue: function(value, locale) {
                if (value === 0) {
                    return "Default (16px)";
                }
                return value + " px";
            }
            valueFromText: function(text, locale) {
                if (text.startsWith("Default")) {
                    return 0;
                }
                var parsed = parseInt(text, 10);
                return isNaN(parsed) ? value : parsed;
            }
        }

        SpinBox {
            id: dateFontSizeSpinBox
            Kirigami.FormData.label: "Date Font Size (px):"
            from: 0
            to: 200
            stepSize: 1
            textFromValue: function(value, locale) {
                if (value === 0) {
                    return "Default (11px)";
                }
                return value + " px";
            }
            valueFromText: function(text, locale) {
                if (text.startsWith("Default")) {
                    return 0;
                }
                var parsed = parseInt(text, 10);
                return isNaN(parsed) ? value : parsed;
            }
        }

        SpinBox {
            id: spacingSpinBox
            Kirigami.FormData.label: "Vertical Spacing:"
            from: -50
            to: 50
            stepSize: 1
            textFromValue: function(value, locale) {
                return value + " px";
            }
            valueFromText: function(text, locale) {
                var parsed = parseInt(text, 10);
                return isNaN(parsed) ? value : parsed;
            }
        }
    }
}
