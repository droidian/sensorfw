QT += network

TEMPLATE = lib
TARGET = hybrissensorfw

include( ../common-config.pri )

SENSORFW_INCLUDEPATHS = .. \
                        ../include \
                        ../filters \
                        ../datatypes

DEPENDPATH += $$SENSORFW_INCLUDEPATHS
INCLUDEPATH += $$SENSORFW_INCLUDEPATHS

SOURCES += hybrisadaptor.cpp hybrisbackend.cpp
HEADERS += hybrisadaptor.h hybrisbackend.h
LIBS += -L$$[QT_INSTALL_LIBS] -L../datatypes -lsensordatatypes-qt$${QT_MAJOR_VERSION} -L. -lsensorfw-qt$${QT_MAJOR_VERSION}

CONFIG += link_pkgconfig

contains(CONFIG,binder) {
    SOURCES += hybrisbackend_binder.cpp hybrisbackend_binder_aidl.cpp hybrisbackend_binder_hidl.cpp
    HEADERS += hybrisbackend_binder.h hybrisbackend_binder_aidl.h hybrisbackend_binder_hidl.h
}

!contains(CONFIG,binder) {
    SOURCES += hybrisbackend_hal.cpp
    HEADERS += hybrisbackend_hal.h
    INCLUDEPATH += /usr/include/android
    LIBS += -lhybris-common -lhardware
} else {
    INCLUDEPATH += /usr/include/gbinder /usr/include/gutil /usr/include/glib-2.0
    INCLUDEPATH += /usr/lib/x86_64-linux-gnu/glib-2.0/include /usr/lib/arm-linux-gnueabihf/glib-2.0/include /usr/lib/aarch64-linux-gnu/glib-2.0/include
    LIBS += -lgbinder
}

include(../common-install.pri)
target.path = $$SHAREDLIBPATH
INSTALLS += target
