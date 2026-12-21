namespace workflow_services_core;

import std;

inline fn valid_port(p: i64) -> bool {
    return p >= 1 && p <= 65535;
}
