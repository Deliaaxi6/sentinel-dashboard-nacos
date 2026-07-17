package com.alibaba.csp.sentinel.dashboard.rule.nacos;

public final class NacosRuleUtil {

    public static final String GROUP_ID = "DEFAULT_GROUP";

    public static String getFlowDataId(String appName) {
        return appName + "-sentinel-flow-rules.json";
    }

    public static String getDegradeDataId(String appName) {
        return appName + "-sentinel-degrade-rules.json";
    }

    public static String getParamFlowDataId(String appName) {
        return appName + "-sentinel-param-flow-rules.json";
    }

    public static String getSystemDataId(String appName) {
        return appName + "-sentinel-system-rules.json";
    }

    public static String getAuthorityDataId(String appName) {
        return appName + "-sentinel-authority-rules.json";
    }

    public static String getGatewayFlowDataId(String appName) {
        return appName + "-sentinel-gw-flow-rules.json";
    }

    public static String getGatewayApiDataId(String appName) {
        return appName + "-sentinel-gw-api-groups.json";
    }

    private NacosRuleUtil() {}
}
