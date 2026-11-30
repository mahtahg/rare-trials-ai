#!/usr/bin/env bash
# Push one shard's result files to the branch from a separate worktree.
# The main checkout is never rebased or reset, so the harness's open results file is never replaced
# (a `git pull --rebase` in the main checkout rewrote that file and lost every row written afterwards).
# Usage: eval/ci_save.sh <run_id> <shard> <branch> <message>
set -u
RUN="$1"; S="$2"; REF="$3"; MSG="$4"
SAVE="${RUNNER_TEMP:-/tmp}/save-wt"
DIR="eval/results/$RUN"
[ -d "$SAVE" ] || git worktree add -q --detach "$SAVE" HEAD
for i in $(seq 1 12); do
  if git -C "$SAVE" fetch -q origin "$REF" && git -C "$SAVE" reset -q --hard FETCH_HEAD; then
    mkdir -p "$SAVE/$DIR"
    for f in "$DIR"/*shard"${S}"of* "$DIR"/provenance.shard"${S}".json; do
      [ -f "$f" ] || continue
      if [[ "$f" == *.jsonl ]]; then  # copy complete lines only: the harness may be mid-write
        python3 -c 'import sys; b=open(sys.argv[1],"rb").read(); open(sys.argv[2],"wb").write(b[:b.rfind(b"\n")+1])' "$f" "$SAVE/$f"
      else
        cp "$f" "$SAVE/$f"
      fi
    done
    git -C "$SAVE" add "$DIR"
    if git -C "$SAVE" diff --cached --quiet; then echo "nothing new to save"; exit 0; fi
    git -C "$SAVE" -c user.name=eval-bot -c user.email=eval-bot@users.noreply.github.com commit -q -m "$MSG" \
      && git -C "$SAVE" push -q origin HEAD:"$REF" && { echo "saved: $MSG"; exit 0; }
  fi
  sleep $((RANDOM % 20 + i * 3))
done
echo "save failed after 12 attempts"; exit 1
