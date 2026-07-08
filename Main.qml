// import QtQuick
// import QtQuick.Layouts
// import QtQuick.Controls.Basic


// ApplicationWindow {
//     id: window
//     width: 640
//     height: 480
//     minimumWidth: 200
//     minimumHeight: 250
//     visible: true
//     title: qsTr("Hello World")
//     property bool lightMode: Application.styleHints.colorScheme === Qt.Light
//     property color reallyDark: "#1f1f1f"
//     property color dark: "#262626"
//     property color reallyLight: "#e7e7e7"
//     property color light: "#e0e0e0"

//     GridLayout {
//         id: grid
//         columns: width < 400 ? 1 : 2
//         rowSpacing: 0
//         columnSpacing: 0
//         anchors.fill: parent

//         Rectangle {
//             id: rectangle1
//             color: window.lightMode ? window.reallyLight : window.reallyDark
//             Layout.fillHeight: true
//             Layout.fillWidth: true

//             ColumnLayout {
//                 anchors.fill: parent
//                 Layout.alignment: Qt.AlignHCenter | Qt.AlignTop

//                 Label {
//                     id: text1
//                     color: window.lightMode ? window.dark : window.light
//                     font.pixelSize: 120
//                     fontSizeMode: Text.Fit
//                     text: qsTr("Hello World")
//                     Layout.fillWidth: true
//                     Layout.fillHeight: true
//                     Layout.margins: 16
//                     horizontalAlignment: Text.AlignHCenter
//                     verticalAlignment: Text.AlignVCenter
//                 }
//             }
//         }

//         Rectangle {
//             id: rectangle2
//             color: window.lightMode ? window.light : window.dark
//             Layout.fillHeight: true
//             Layout.fillWidth: true

//             ColumnLayout {
//                 anchors.fill: parent
//                 Layout.alignment: Qt.AlignHCenter | Qt.AlignTop

//                 Button {
//                     id: button1
//                     text: window.lightMode ? qsTr("\u263D  Dark mode")
//                                            : qsTr("\u263C  Light mode")
//                     Layout.bottomMargin: 16
//                     Layout.alignment: Qt.AlignHCenter | Qt.AlignBottom

//                     contentItem: Text {
//                         text: button1.text
//                         color: window.lightMode ? window.light : window.dark
//                         font: button1.font
//                         horizontalAlignment: Text.AlignHCenter
//                         verticalAlignment: Text.AlignVCenter
//                     }

//                     background: Rectangle {
//                         implicitWidth: 120
//                         implicitHeight: 36
//                         radius: 8
//                         color: window.lightMode ? window.dark : window.light
//                     }

//                     onClicked: window.lightMode = !window.lightMode
//                 }
//             }
//         }
//     }

// }




// import QtQuick
// import QtQuick.Layouts
// import QtQuick.Controls.Basic

// Window{
//     id: window

//     width: 1600
//     height: 900
//     visible: true
//     title: qsTr("VoltFlow伏流")

//     color: "#1f1f1f"

//     Text{
//         anchors.centerIn: parent
//         text:"VoltFlow"
//         color: "#00FF7F"
//         font.pixelSize: 28
//         font.bold: true
//         font.family: "Consolas"
//     }

//     Item{//布局 组合其他元素
//         Row{
//             Rectangle{//绘制矩形
//                 z:1  //默认是0 越高越优先显示
//                 id:rect1
//                 width:100
//                 height:100
//                 color:"red"
//             }
//             Rectangle{
//                 id:rect2
//                 width:100
//                 height:100
//                 color:"blue"
//             }
//         }
//     }

// }










import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 900
    height: 650
    minimumWidth: 800
    minimumHeight: 550
    visible: true
    title: qsTr("伏流 (VoltFlow) - 自律内核管理系统")

    // 保留你们的明暗色调变量，默认使用炫酷暗黑科技风
    property bool lightMode: false
    property color backgroundDark: "#121212"    // 深黑背景
    property color backgroundLight: "#f5f5f5"   // 浅白背景
    property color panelDark: "#1e1e1e"         // 面板暗黑
    property color panelLight: "#ffffff"        // 面板纯白
    property color neonGreen: "#00FF7F"         // 荧光绿电池/电容

    background: Rectangle {
        color: window.lightMode ? window.backgroundLight : window.backgroundDark
    }

    // 主布局：左右一分为二
    RowLayout {
        anchors.fill: parent
        anchors.margins: 15
        spacing: 15

        // ==========================================
        // 【左半部分】：学习任务模块 (宽度占比 45%)
        // ==========================================
        Rectangle {
            id: leftPanel
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredWidth: parent.width * 0.45
            radius: 12
            color: window.lightMode ? window.panelLight : window.panelDark
            border.color: window.lightMode ? "#e0e0e0" : "#2d2d2d"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 12

                Text {
                    text: "任务多级调度中心"
                    color: window.lightMode ? "#333" : "#fff"
                    font.pixelSize: 18
                    font.bold: true
                }

                // 快捷添加区（手绘图：输入框+优先级+添加按钮）
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    TextField {
                        placeholderText: "新注入任务进程..."
                        Layout.fillWidth: true
                        background: Rectangle {
                            radius: 6
                            color: window.lightMode ? "#e8e8e8" : "#2a2a2a"
                        }
                        color: window.lightMode ? "#000" : "#fff"
                    }

                    Button {
                        text: "添加"
                        background: Rectangle {
                            implicitWidth: 60
                            implicitHeight: 32
                            radius: 6
                            color: window.neonGreen
                        }
                        contentItem: Text {
                            text: parent.text
                            color: "#121212"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }

                // 任务列表模拟占位区
                ListView {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    clip: true
                    model: ["⚡ [高压] 撰写软工说明书 (18:00截止)", "⏰ [中压] 预习C++优先队列", "☕ [低压] 飞书文档整理"]
                    delegate: Rectangle {
                        width: parent.width
                        height: 50
                        radius: 8
                        color: window.lightMode ? "#f9f9f9" : "#252525"
                        border.color: index === 0 ? "#ff4d4d" : "transparent" // 高压任务红框
                        anchors.horizontalCenter: parent.horizontalCenter

                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 10
                            Text {
                                text: modelData
                                color: window.lightMode ? "#333" : "#e0e0e0"
                                Layout.fillWidth: true
                            }
                            CheckBox {
                                text: "击穿" // 完成任务打卡
                            }
                        }
                    }
                }
            }
        }

        // ==========================================
        // 【右半部分】：蓄能电容与图表数据区 (宽度占比 55%)
        // ==========================================
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredWidth: parent.width * 0.55
            spacing: 15

            // 右上：日核心电池条 + 周蓄能电容条
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: parent.height * 0.4
                radius: 12
                color: window.lightMode ? window.panelLight : window.panelDark
                border.color: window.lightMode ? "#e0e0e0" : "#2d2d2d"

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 15

                    Text {
                        text: "能量舱状态 (Volt Core)"
                        color: window.lightMode ? "#333" : "#fff"
                        font.pixelSize: 18
                        font.bold: true
                    }

                    // 1. 日电池蓄能条 (手绘图：进度条)
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 4
                        Text { text: "今日主频效能 (Daily Battery): 70%"; color: "#aaa"; font.pixelSize: 12 }
                        Rectangle {
                            Layout.fillWidth: true
                            height: 25
                            color: "#2a2a2a"
                            radius: 6
                            Rectangle {
                                width: parent.width * 0.70 // 模拟70%电量
                                height: parent.height
                                color: window.neonGreen
                                radius: 6
                            }
                        }
                    }

                    // 2. 周蓄能电容条 (手绘图：周打卡/电容)
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 4
                        Text { text: "周电容滤波蓄能 (Weekly Capacitor): 40%"; color: "#aaa"; font.pixelSize: 12 }
                        Rectangle {
                            Layout.fillWidth: true
                            height: 25
                            color: "#2a2a2a"
                            radius: 6
                            Rectangle {
                                width: parent.width * 0.40 // 模拟40%周蓄能
                                height: parent.height
                                color: "#00BFFF" // 电容冰蓝色
                                radius: 6
                            }
                        }
                    }
                }
            }

            // 右下：7天效能折线图与任务分析区
            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: 12
                color: window.lightMode ? window.panelLight : window.panelDark
                border.color: window.lightMode ? "#e0e0e0" : "#2d2d2d"

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 15

                    RowLayout {
                        Layout.fillWidth: true
                        Text {
                            text: "7天效能滤波波动图"
                            color: window.lightMode ? "#333" : "#fff"
                            font.pixelSize: 18
                            font.bold: true
                        }
                        Item { Layout.fillWidth: true } // 占位隔离
                        // 保留你们的明暗模式切换按钮，扔在图表右上角
                        Button {
                            text: window.lightMode ? "🌙 极客暗黑" : "☀️ 护眼明亮"
                            onClicked: window.lightMode = !window.lightMode
                        }
                    }

                    // 临时图表占位（后续第5步用QtCharts替换）
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        color: window.lightMode ? "#e8e8e8" : "#191919"
                        radius: 8
                        border.color: "#333"

                        Text {
                            anchors.centerIn: parent
                            text: "[ 7天效能数据低通滤波折线图 占位区域 ]\n(完成率统计: 85%)"
                            horizontalAlignment: Text.AlignHCenter
                            color: "#666"
                            font.family: "Consolas"
                        }
                    }
                }
            }
        }
    }
}









