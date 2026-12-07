#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickStyle>
#include <QIcon>
#include <QStandardPaths>
#include <QDir>
#include <QFile>
#include <QTextStream>

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);
    QGuiApplication::setApplicationName("FILYA");
    QGuiApplication::setOrganizationName("FILYA");
    QGuiApplication::setApplicationVersion("0.5.0");
    QGuiApplication::setWindowIcon(QIcon(":/FILYA/resources/icons/filya.png"));
    QQuickStyle::setStyle("Basic");
    QQmlApplicationEngine engine;
    engine.loadFromModule("FILYA", "Main");
    if (engine.rootObjects().isEmpty()) return 1;
    return app.exec();
}
