QT       += widgets network dbus gui core
TEMPLATE = lib
CONFIG += plugin

include(../component/drownlabel.pri)
include(../component/addbtn.pri)
include(../../common/common.pri)
include(../../pub/pub.pri)

TARGET = $$qtLibraryTarget(wlanconnect)
DESTDIR = ../..

CONFIG(release, debug|release) {
    !system($$PWD/translate_generation.sh): error("Failed to generate translation")
}

target.path = $$[QT_INSTALL_LIBS]/ukui-control-center
trans.files = translations/*
trans.path = /usr/share/kylin-nm/wlanconnect/

INCLUDEPATH   +=  \
                 $$PROJECT_COMPONENTSOURCE \
                 $$PROJECT_ROOTDIR \
                 /usr/include/ukcc/interface \
                 /usr/include/ukcc/widgets

LIBS          +=  -L$$[QT_INSTALL_LIBS] -lgsettings-qt -lukcc

CONFIG += c++11 \
          link_pkgconfig \


PKGCONFIG += gsettings-qt \
             kysdk-qtwidgets \
             kysdk-sysinfo

#DEFINES += QT_DEPRECATED_WARNINGS

SOURCES += \
    deviceframe.cpp \
#    drownlabel.cpp \
    itemframe.cpp \
    wlanconnect.cpp \
    wlanitem.cpp

HEADERS += \
    deviceframe.h \
#    drownlabel.h \
    itemframe.h \
    wlanconnect.h \
    wlanitem.h

FORMS += \
    wlanconnect.ui

INSTALLS += target \
            trans

TRANSLATIONS += \
        translations/zh_HK.ts \
        translations/zh_CN.ts \
        translations/tr.ts \
        translations/bo.ts \
        translations/bo_CN.ts \
        translations/en_US.ts \
        translations/vi.ts \
        translations/th.ts \
        translations/ms.ts \
        translations/mn.ts \
        translations/ug.ts \
        translations/kk.ts \
        translations/ky.ts \
        translations/ko_KP.ts \
        translations/khb_CN.ts \
        translations/ar.ts \
        translations/id.ts \
        translations/lo.ts \
        translations/my.ts
