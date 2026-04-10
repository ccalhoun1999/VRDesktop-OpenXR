#include <openxr/openxr.h>
#include <iostream>

int main() {
    XrInstance instance;
    XrInstanceCreateInfo createInfo = {XR_TYPE_INSTANCE_CREATE_INFO};
    strncpy(createInfo.applicationInfo.applicationName, "Test", XR_MAX_APPLICATION_NAME_SIZE);
    createInfo.applicationInfo.apiVersion = XR_CURRENT_API_VERSION;
    
    XrResult result = xrCreateInstance(&createInfo, &instance);
    if (result == XR_SUCCESS) {
        std::cout << "OpenXR Instance created successfully" << std::endl;
        xrDestroyInstance(instance);
    } else {
        std::cout << "Failed to create OpenXR instance: " << result << std::endl;
    }
    return 0;
}
