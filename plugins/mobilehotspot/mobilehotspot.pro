QT       += widgets network dbus gui core
TEMPLATE = lib
CONFIG += plugin

include(../../pub/pub.pri)

TARGET = $$qtLibraryTarget(mobilehotspot)
DESTDIR = ../..

CONFIG(release, debug|release) {
    !system($$PWD/translate_generation.sh): error("Failed to generate translation")
}

target.path = $$[QT_INSTALL_LIBS]/ukui-control-center
trans.files = translations/*
trans.path = /usr/share/kylin-nm/mobilehotspot/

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
    blacklistpage.cpp \
    blacklistitem.cpp \
    connectdevpage.cpp \
    connectdevlistitem.cpp \
    mobilehotspot.cpp \
    mobilehotspotwidget.cpp

HEADERS += \
    blacklistpage.h \
    blacklistitem.h \
    connectdevpage.h \
    connectdevlistitem.h \
    mobilehotspot.h \
    mobilehotspotwidget.h \
    libukcc_global.h


INSTALLS += target \
            trans

TRANSLATIONS += \
        translations/zh_Hant.ts \
        translations/zh_CN.ts \
        translations/zh_HK.ts \
        translations/ug.ts \
        translations/tr.ts \
        translations/mn.ts \
        translations/ky.ts \
        translations/kk.ts \
        translations/fr.ts \
        translations/es.ts \
        translations/en_US.ts \
        translations/de.ts \
        translations/vi.ts \
        translations/ms.ts \
        translations/th.ts \
        translations/bo.ts \
        translations/bo_CN.ts \
        translations/ko_KP.ts \
        translations/khb_CN.ts \
        translations/ar.ts \
        translations/id.ts \
        translations/lo.ts \
        translations/my.ts

