import std;
import workflow_services from "..";

fn main() {
    let ok = workflow_services::plan_services("postgres:16", 5432, 30, 1, 3);
    assert(ok.ok && ok.services_after == 2);

    let full = workflow_services::plan_services("redis:7", 6379, 10, 3, 3);
    assert(!full.ok && full.rc == 2);
    assert(workflow_services::services_diagnostic(full.rc) == "service_container_limit_reached");
    assert(workflow_services::services_diagnostic(99) == "unknown_error");
    let e1 = workflow_services::plan_services("", 5432, 30, 0, 3);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
