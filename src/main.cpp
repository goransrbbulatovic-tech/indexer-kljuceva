#include <QApplication>
#include <QFont>
#include "mainwindow.h"

// Ugrađeni Windows manifest — DPI awareness, Windows 10/11 kompatibilnost
// Ovo eliminira potrebu za vanjskim .manifest fajlom
#ifdef _WIN32
#pragma comment(linker, "\"/manifestdependency:type='win32' \
name='Microsoft.Windows.Common-Controls' version='6.0.0.0' \
processorArchitecture='*' publicKeyToken='6595b64144ccf1df' language='*'\"")
#endif

int main(int argc, char *argv[])
{
    // DPI podrška mora biti postavljena PRIJE kreiranja QApplication
    QApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
    QApplication::setAttribute(Qt::AA_UseHighDpiPixmaps);

    QApplication app(argc, argv);
    app.setApplicationName("EvidencijaKCBar");
    app.setOrganizationName("KC Bar");
    app.setApplicationVersion("1.0.0");

    QFont font("Segoe UI", 10);
    app.setFont(font);

    MainWindow window;
    window.show();

    return app.exec();
}
