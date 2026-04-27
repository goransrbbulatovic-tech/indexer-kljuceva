QT += core widgets printsupport

CONFIG += c++17
TARGET = EvidencijaKCBar
TEMPLATE = app

SOURCES += \
    src/main.cpp \
    src/mainwindow.cpp \
    src/filmdialog.cpp

HEADERS += \
    src/mainwindow.h \
    src/filmdialog.h

win32 {
    RC_ICONS = $$PWD/icon.ico
    QMAKE_TARGET_COMPANY     = "KC Bar"
    QMAKE_TARGET_PRODUCT     = "Evidencija Kljuceva i Filmova"
    QMAKE_TARGET_DESCRIPTION = "KC Bar Bioskop Evidencija"
    QMAKE_TARGET_COPYRIGHT   = "KC Bar 2025"
}

CONFIG(release, debug|release): DEFINES += QT_NO_DEBUG_OUTPUT
