"""Sum GitHub Actions runner time for every eval-open run (free public-repo runners), by model.
Counts every job that started, including failed, cancelled and smoke-test runs, so the figure is the compute actually used."""
import json, subprocess, collections
from datetime import datetime
def api(p): return json.loads(subprocess.check_output(["gh", "api", "--paginate", "--slurp", p]))
runs = [r for page in api("repos/mahtahg/rare-trials-ai/actions/workflows/eval-open.yml/runs?per_page=100") for r in page["workflow_runs"]]
hours = collections.Counter(); jobs = collections.Counter()
ts = lambda s: datetime.fromisoformat(s.replace("Z", "+00:00"))
for r in runs:
    title = r.get("display_title") or ""
    for page in api(f"repos/mahtahg/rare-trials-ai/actions/runs/{r['id']}/jobs?per_page=100&filter=all"):
        for j in page["jobs"]:
            if j.get("started_at") and j.get("completed_at"):
                hours[r["id"]] += (ts(j["completed_at"]) - ts(j["started_at"])).total_seconds() / 3600; jobs[r["id"]] += 1
tot = sum(hours.values())
print(json.dumps({"runs": len(runs), "jobs": sum(jobs.values()), "runner_hours": round(tot, 1)}, indent=1))
