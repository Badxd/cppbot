# CppBot

A lightweight, native C++20 Telegram bot powered by CppGram 1.0.0.

![Language](https://img.shields.io/badge/Language-C%2B%2B20-blue)
![CppGram](https://img.shields.io/badge/CppGram-1.0.0-orange)
![License](https://img.shields.io/badge/License-AGPL--3.0-green)
![Platform](https://img.shields.io/badge/Platform-Linux-lightgrey)
![Heroku](https://img.shields.io/badge/Heroku-Supported-purple)

## Features

- Native C++20 implementation.
- Powered by CppGram 1.0.0.
- Telegram Bot API integration.
- Long polling.
- API latency measurement.
- Automatic dependency compilation.
- SHA-256 dependency verification.
- Heroku and Docker deployment configuration.
- No Python runtime required.
- No database required.

## Bot Commands

| Command | Description |
|---|---|
| `/start` | Display welcome message |
| `/ping` | Measure Telegram API latency |
| `/alive` | Display bot status |

## Deploy to Heroku

[![Deploy to Heroku](https://www.herokucdn.com/deploy/button.svg)](https://heroku.com/deploy?template=https://github.com/Badxd/cppbot)

### Configuration

| Variable | Description | Required |
|---|---|---|
| `BOT_TOKEN` | Telegram bot token from @BotFather | Yes |

The deployment configuration uses:

- Heroku-24 stack
- Custom C++ buildpack
- APT buildpack
- One worker dyno

A paid Heroku dyno is required for the configured Basic plan.

## VPS Installation

Install the required dependencies on Ubuntu:

```bash
sudo apt update

sudo apt install -y \
  git build-essential cmake make curl \
  ca-certificates pkg-config \
  libboost-all-dev libcurl4-openssl-dev \
  libssl-dev nlohmann-json3-dev \
  zlib1g-dev libsqlite3-dev
```

Clone the repository:

```bash
git clone https://github.com/Badxd/cppbot.git
cd cppbot
```

Build the project:

```bash
make JOBS=1
```

Configure your bot token:

```bash
read -rsp "Bot token: " BOT_TOKEN
export BOT_TOKEN
echo
```

Start the bot:

```bash
./build/cppbot
```

## Docker Deployment

Build the Docker image:

```bash
docker build -t cppbot .
```

Create a private environment file:

```bash
cp .env.example .env
chmod 600 .env
nano .env
```

Set your bot token inside `.env`, then start the container:

```bash
docker run -d \
  --name cppbot \
  --restart unless-stopped \
  --env-file .env \
  cppbot
```

View logs:

```bash
docker logs -f cppbot
```

## Technology Stack

| Component | Technology |
|---|---|
| Language | C++20 |
| Telegram library | CppGram 1.0.0 |
| Build system | CMake and Make |
| Compiler | GCC |
| Deployment | Heroku, Docker, Linux VPS |
| Communication | Telegram Bot API |

## Project Structure

```text
cppbot/
├── src/
│   └── main.cpp
├── CMakeLists.txt
├── Makefile
├── Aptfile
├── .cpp-buildpack
├── Procfile
├── app.json
├── Dockerfile
├── .dockerignore
├── .gitignore
├── .env.example
├── LICENSE
└── README.md
```

## Dependencies

- [CppGram](https://github.com/Badmunda05/cppgram)
- [CppGram 1.0.0 Release](https://github.com/Badmunda05/cppgram/releases/tag/v1.0.0)
- [Heroku C++ Buildpack](https://github.com/Badmunda05/heroku-buildpack-cpp)

## Security

- Never commit your Telegram bot token.
- Store credentials in environment variables.
- Revoke exposed bot tokens through @BotFather.
- Preserve applicable dependency license notices.

## Development Status

Initial implementation. Compilation, deployment and live Telegram integration tests are pending.

## License

Licensed under the GNU Affero General Public License v3.0.

Third-party dependencies retain their respective licenses.

## Developer

Developed by [Badxd](https://github.com/Badxd).

**Powered by CppGram — Native C++ for Telegram.**
