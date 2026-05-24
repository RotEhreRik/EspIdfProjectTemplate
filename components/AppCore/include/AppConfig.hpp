#pragma once

#include <cstdint>

namespace AppCore
{
    const char* GetProjectName();
    std::uint32_t GetLoopDelayMs();
    void PrintStartupBanner();
    void RunPeriodicTask();
}
