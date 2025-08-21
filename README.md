## StaticJinjaPlus Docker Port
  Этот репозиторий содержит Docker-порт приложения StaticJinjaPlus.\
  Порт позволяет быстро собирать Docker-образы разных версий приложения на разных базовых образах (Ubuntu или Python-slim).

### Поддерживаемые образы
  | Тег образа     | Версия StaticJinjaPlus                | Базовый образ    |
| -------------- | ------------------------- | ---------------- |
| `0.1.0`        | 0.1.0                     | ubuntu:24.04     |
| `0.1.1`        | 0.1.1                     | ubuntu:24.04     |
| `0.1.0-slim`   | 0.1.0                     | python:3.12-slim |
| `0.1.1-slim`   | 0.1.1                     | python:3.12-slim |
| `develop`      | main branch               | ubuntu:24.04     |
| `develop-slim` | main branch               | python:3.12-slim |
| `latest`       | последняя релизная версия | ubuntu:24.04     |
| `slim`         | последняя релизная версия | python:3.12-slim |

### Сборка образов
Все сборки выполняются через Docker CLI. С использованием различных файлов `Dockerfile` с параметрами ARG для версии и хэша.

Аргументы сборки:
 - `BASE_IMAGE` — базовый образ (например, ubuntu:24.04 или python:3.12-slim).
 - `SJP_VERSION` версия StaticJinjaPlus (например, 0.1.0, 0.1.1).
 - `SJP_CHECKSUM` - контрольная сумма архива выбранной версии (SHA256).
    - для версии 0.1.0: sha256:3555bcfd670e134e8360ad934cb5bad1bbe2a7dad24ba7cafa0a3bb8b23c6444
    - для версии 0.1.1: sha256:30d9424df1eddb73912b0e2ad5375fa2c876c8e30906bec91952dfb75dcf220b

Пример сборки образа версии 0.1.1 на Ubuntu 24.04:  
Windows (PowerShell):
```powershell
docker build -t static-jinja-plus:0.1.1 `
  --build-arg BASE_IMAGE=ubuntu:24.04 `
  --build-arg SJP_VERSION=0.1.1 `
  --build-arg SJP_CHECKSUM=sha256:30d9424df1eddb73912b0e2ad5375fa2c876c8e30906bec91952dfb75dcf220b `
  .
  ```
  Linux/macOS (bash):
  ```bash
  docker build -t static-jinja-plus:0.1.1 \
  --build-arg BASE_IMAGE=ubuntu:24.04 \
  --build-arg SJP_VERSION=0.1.1 \
  --build-arg SJP_CHECKSUM=sha256:30d9424df1eddb73912b0e2ad5375fa2c876c8e30906bec91952dfb75dcf220b \
  .
  ```
  После выполнения этой команды будет создан образ `static-jinja-plus:0.1.1`, основанный на Ubuntu 24.04.

Для сборки образов develop и develop-slim используется `Dockerfile_dev` так как там не нужны аргументы `SJP_VERSION` и `SJP_CHECKSUM`.
Пример комады:
Windows (PowerShell):
```powershell
docker build -t static-jinja-plus:develop `
  -f Dockerfile_dev `
  --build-arg BASE_IMAGE=ubuntu:24.04 `
  .
```
Linux/macOS (bash):
```bash
  docker build -t static-jinja-plus:develop-slim \
  -f Dockerfile_dev \
  --build-arg BASE_IMAGE=python:3.12-slim \
  .
```

Для сборки `latest` и `slim` используются теже аргументы что и для версии 0.1.1 так как это последняя версия.\ 
Пример команды:
Windows (PowerShell):
```powershell
docker build -t static-jinja-plus:latest `
  --build-arg BASE_IMAGE=ubuntu:24.04 `
  --build-arg SJP_VERSION=0.1.1 `
  --build-arg SJP_CHECKSUM=sha256:30d9424df1eddb73912b0e2ad5375fa2c876c8e30906bec91952dfb75dcf220b `
  .
  ```
  Linux/macOS (bash):
  ```bash
  docker build -t static-jinja-plus:slim \
  --build-arg BASE_IMAGE=python:3.12-slim \
  --build-arg SJP_VERSION=0.1.1 \
  --build-arg SJP_CHECKSUM=sha256:30d9424df1eddb73912b0e2ad5375fa2c876c8e30906bec91952dfb75dcf220b \
  .
  ```

### Запуск контейнера

Чтобы запустить контейнер и попасть в интерактивную консоль, используйте команду:
```powershell
docker run -it --rm <image>:<tag> bash
```

где:
- `<image>` — имя образа, например `static-jinja-plus`.
- `<tag>` — тег версии образа (`0.1.0`, `0.1.1`, `0.1.0-slim`, `develop`, `latest` и т.д.).

Пример запуска образа версии 0.1.1 на Ubuntu:
```powershell
docker run -it --rm static-jinja-plus:0.1.1 bash
```
