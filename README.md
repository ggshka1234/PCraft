# PCraft 2.4.0.1 для Windows x64

В этой версии исправлена ошибка подготовки Horizon. Таблицы для Minecraft 26.4.1 используют формат 6. При обновлении через ZIP распакуйте архив в отдельную папку.

В разделе Releases доступны два варианта установки.

- **PCraft-2.4.0.1-Setup-x64.exe** устанавливает лаунчер для текущего пользователя и включает Temurin 21. Запуск через ярлык использует комплектную Java даже при наличии Java 8 в PATH.
- **PCraft-2.4.0.1-win.zip** содержит исправленный Windows-билд. Распакуйте архив и запустите PCraft.exe с Java 21 или новее.

Для проверки загрузки сравните результат `Get-FileHash .\PCraft-2.4.0.1-Setup-x64.exe -Algorithm SHA256` с записью в SHA256SUMS.txt.

## Сборка установщика

Потребуются Windows x64, компилятор C# из .NET Framework 4.x и Inno Setup 6.7.4 с русским языковым файлом.

1. Распакуйте PCraft-2.4.0.1-win.zip в корень репозитория. Проверьте наличие `PCraft\PCraft.exe`.
2. Загрузите [Temurin 21.0.13.1+2 JRE x64](https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jre_x64_windows_hotspot_21.0.13.1_2.zip). SHA-256 архива — `e15ee1e54a5a3b38027a09cedfa87bc3348d7dd3ce50866dd3d9671d7fffc6c1`.
3. Распакуйте Java в `installer\runtime\`, сохранив каталог `jdk-21.0.13.1+2-jre`.
4. Запустите `.\installer\build.ps1 -Compiler 'C:\Program Files (x86)\Inno Setup 6\ISCC.exe'`, указав путь к своему компилятору. Установщик появится в папке `outputs`.

В установленной версии оригинальный EXE называется PCraft-native.exe. Программа запуска из Start.cs задаёт JAVA_HOME и PATH для дочернего процесса. Файлы игры хранятся в `%USERPROFILE%\.privacraft`.
