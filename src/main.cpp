#include <cppgram/bot.h>
#include <chrono>
#include <cstdlib>
#include <iostream>
#include <string>

using namespace cppgram::bot;
using Clock = std::chrono::steady_clock;

int main() {
    const char* token = std::getenv("BOT_TOKEN");

    if (!token || !*token) {
        std::cerr << "BOT_TOKEN is missing!\n";
        return 1;
    }

    try {
        Bot bot(token);

        bot.getEvents().onCommand("start",
            [&bot](Message::Ptr msg) {
                bot.getApi().sendMessage(
                    msg->chat->id,
                    "🚀 Welcome to CppBot!\n\n"
                    "/ping - Check latency\n"
                    "/alive - Check bot status\n\n"
                    "Powered by CppGram."
                );
            });

        bot.getEvents().onCommand("ping",
            [&bot](Message::Ptr msg) {
                const auto start = Clock::now();

                bot.getApi().getMe();

                const auto ping =
                    std::chrono::duration<double, std::milli>(
                        Clock::now() - start
                    ).count();

                bot.getApi().sendMessage(
                    msg->chat->id,
                    "🏓 Pong!\n\n"
                    "⚡ Ping: " + std::to_string(ping) +
                    " ms\n"
                    "📦 CppGram: 1.0.0\n"
                    "💻 Language: C++20"
                );
            });

        bot.getEvents().onCommand("alive",
            [&bot](Message::Ptr msg) {
                bot.getApi().sendMessage(
                    msg->chat->id,
                    "🟢 CppBot is alive!\n\n"
                    "Engine: CppGram 1.0.0\n"
                    "Language: Native C++20\n"
                    "Developer: Badxd"
                );
            });

        bot.getApi().getMe();
        bot.getApi().deleteWebhook();

        std::cout << "CppBot started!\n";

        TgLongPoll poll(bot);

        poll.startLoop([](const std::exception&) {
            std::cerr << "Polling error.\n";
        });

    } catch (const std::exception&) {
        std::cerr << "Bot failed.\n";
        return 1;
    }

    return 0;
}
