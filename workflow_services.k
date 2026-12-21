namespace workflow_services;

import std;
import .internal.workflow_services_core;

struct ServicePlan {
    ok:             bool = false,
    rc:             i64  = 0,
    services_after: i64  = 0,
}

inline fn services_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_service_image_or_port"; }
    if rc == 2 { return "service_container_limit_reached"; }
    return "unknown_error";
}

inline fn plan_services(image: const u8[:], port: i64, health_timeout: i64, cur_services: i64, max_services: i64) -> ServicePlan {
    if image.len == 0 || !workflow_services_core::valid_port(port) || health_timeout <= 0 || cur_services < 0 || max_services <= 0 {
        return ServicePlan { ok: false, rc: 1, services_after: cur_services };
    }
    if cur_services >= max_services {
        return ServicePlan { ok: false, rc: 2, services_after: cur_services };
    }
    return ServicePlan { ok: true, rc: 0, services_after: cur_services + 1 };
}
