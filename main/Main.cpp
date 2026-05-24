#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "esp_log.h"

#include "AppConfig.hpp"

static const char* LogTag = "Main";

extern "C" void app_main(void)
{
    AppCore::PrintStartupBanner();
    ESP_LOGI(LogTag, "Project name: %s", AppCore::GetProjectName());

    while (true)
    {
        AppCore::RunPeriodicTask();
        vTaskDelay(pdMS_TO_TICKS(AppCore::GetLoopDelayMs()));
    }
}
