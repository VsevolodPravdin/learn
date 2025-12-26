# VS Code Online (GitHub Codespaces) — всё в одном репозитории

Поддержка языков:
- C, C++
- C#
- Java
- JavaScript (Node.js)
- Go
- Pascal (FreePascal/FPC)
- Python

Также:
- Live Share
- High Contrast + крупный шрифт
- **Один простой запуск текущего открытого файла**:
  - кнопка **Run Code** (расширение Code Runner)
  - горячая клавиша **Ctrl+Alt+Enter**

## Как запустить
1. Загрузите этот репозиторий на GitHub.
2. Repo → **Code → Codespaces → Create codespace**.

## Как запускать код
### Вариант 1 (рекомендуется): кнопка и Ctrl+Alt+Enter
1) Откройте файл (например `cpp/hello.cpp` или `python/hello.py`)  
2) Нажмите **Run Code** (кнопка в правом верхнем углу редактора)  
или **Ctrl+Alt+Enter**

### Вариант 2 (резерв): VS Code Task
`Terminal → Run Task... → Run Active File`

## Как это работает технически
- `.vscode/run-active.sh` определяет расширение текущего файла и выполняет нужную команду:
  - C/C++: компилирует в `.run/` и запускает
  - Java: `javac` → `java` (ожидается `public class` = имя файла и без `package`)
  - C#: создаёт разовый проект `.run/csharp/Runner`, копирует текущий `.cs` в `Program.cs` и делает `dotnet run`
  - Pascal: `fpc` → запуск
  - Python/JS/Go: прямой запуск

Сгенерировано: 2025-12-26
