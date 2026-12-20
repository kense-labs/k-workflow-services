import std;
import workflow_services from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ports: i64[3] = [0, 5432, 70000];
    for ii in 0..2 {
        for pi in 0..3 {
            for cur in 0..4 {
                let img = if ii == 1 { "pg:16" } else { "" };
                let pt = ports[pi];
                let exp = ii == 1 && pi == 1 && cur < 2;
                let r = workflow_services::plan_services(img, pt, 10, cur, 2);
                let post = if exp { r.rc == 0 && r.services_after == cur + 1 } else { r.rc > 0 && r.services_after == cur };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
