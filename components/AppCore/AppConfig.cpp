#include "AppConfig.hpp"

#include "esp_chip_info.h"
#include "esp_log.h"
#include "esp_system.h"

namespace
{
    constexpr char ProjectName[] = "EspIdfApplication";
    constexpr std::uint32_t LoopDelayMs = 1000U;
    constexpr const char* LogTag = "AppCore";
}

namespace AppCore
{
    const char* GetProjectName()
    {
        return ProjectName;
    }

    std::uint32_t GetLoopDelayMs()
    {
        return LoopDelayMs;
    }

    void PrintStartupBanner()
    {
        esp_chip_info_t chipInfo{};
        esp_chip_info(&chipInfo);

        ESP_LOGI(LogTag, "Template firmware startup");
        ESP_LOGI(
            LogTag,
            "Chip cores: %d, features mask: 0x%x, revision: %d",
            chipInfo.cores,
            static_cast<unsigned>(chipInfo.features),
            chipInfo.revision
        );
    }

    void RunPeriodicTask()
    {
        ESP_LOGI(LogTag, "Heartbeat");
    }
}
