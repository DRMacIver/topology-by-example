# Playbook: Reviewing and Unifying Open Pull Requests

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Follow this playbook whenever the owner asks
to review all non-draft open pull requests, fix minor issues, resolve conflicts, adjudicate open-problem
priority clashes, and merge them into one unified pull request on top of the latest `main`. Never start it on
your own initiative: only the owner's explicit request authorises the merges it describes.

## Batch boundaries and handoff

- **Resume first.** Look for an open integration PR and read its description and latest checks.
  Keep one integration PR open at a time. Its source PRs may still appear separately in the queue.
- **Freeze membership when opening the integration PR.** Save later arrivals and drafts that become
  ready for the next batch. A source update needs fresh review. If it brings in another PR, keep
  that work out of the current batch. A ready PR brings in the PRs it is stacked on, drafts included,
  because marking it ready declares them finished. Review them too. Defer the whole stack only if a
  prerequisite's description or comments say that it is unfinished or must not be merged.
- **Expect the queue to move.** Authors follow [`pull-requests.md`](pull-requests.md), but heads and `main` can
  still change during a batch. Review the next batch while CI runs on the current one.
- **Do not wait for a source's own Checks.** Ready means that the author has finished, not that CI is green
  ([`pull-requests.md`](pull-requests.md)). Read any failure the source already shows, fix small ones in the
  integration branch and list the fixes in its description. If a failure shows that the work itself is wrong or
  incomplete, leave the PR out and say why in a comment. The integration PR must still be green before it is
  merged (Section 7).
- **Report forgotten drafts.** Drafts stay out of the batch, except as prerequisites of a ready PR, but list them at
  each round. Tell the owner about any that looks finished or has had no activity for a few hours, with what seems
  to be missing. Do not mark someone else's draft ready yourself unless the owner asks.
- **For recurring maintenance**, recheck the queue immediately after each merge. If CI is pending
  or the queue is empty, return at the next scheduled check. Report merges, failures and decisions
  that need attention. When asked to pause, pause the schedule and verify its status. Leave open
  PRs and their checks intact. Resume only when asked.
- **Keep a checkpoint** in the integration description or handoff. Record the base, ordered source
  numbers and full SHAs, integration SHA, check run link, local results, exclusions and any bounds
  measurements still due. Keep scratch files under `work/`. On resumption, compare with live GitHub
  state before acting. Another session may already have merged a source or the whole batch.

## 1. Fetch and discover open PRs

1. Fetch the latest `origin/main` and list all open PRs:
   ```sh
   git fetch origin
   gh pr list --state open --limit 1000 \
     --json number,title,isDraft,author,createdAt,headRefName,headRefOid,mergeable,statusCheckRollup,url
   ```
2. Exclude draft PRs (`isDraft: true`), except those that a ready PR is stacked on, and sort the remaining non-draft PRs in **chronological order of
   `createdAt`** (oldest first).
3. Fetch each eligible head into a fresh local ref so you can inspect the complete change even
   when GitHub truncates the file list. Here `n` is the PR number and `sha` its listed head.
   ```sh
   ref="refs/tbe-review/$n/$sha"
   git fetch origin "pull/$n/head:$ref"
   test "$(git rev-parse "$ref")" = "$sha"
   ```
4. If the SHA check fails, refresh the listing and fetch the new head before reviewing it.
   Check for stacked heads with `git merge-base --is-ancestor`. Review shared commits once.
5. Inspect commits and overlapping paths, especially `data/open-problems/solutions/*.yaml`.
   A stacked branch that merged updates from `main` can have multiple merge bases. A three-dot
   diff may then include work already integrated. Preview the actual change against the cumulative
   integration head, starting at `origin/main`. A failed `merge-tree` needs conflict review.
   ```sh
   git merge-base --all HEAD "$sha"
   git log --oneline "HEAD..$sha"
   tree=$(git merge-tree --write-tree HEAD "$sha") && git diff --stat HEAD "$tree"
   ```

## 2. Review each PR for validity

Before merging a PR, verify that it is mathematically and mechanically sound and follows repository rules:

- **Lean proofs**:
  - Zero `sorry` and no uncertified `axiom` declarations (check diffs for `axiom ` / `sorry`).
  - No non-`Wip` imports of `TopologyByExample.Wip` (`uv run tools/check_no_wip_imports.py`).
  - Proper Apache-2.0 header naming the human contributor only (never an AI system in `Copyright` or
    `Authors:`) and an honest AI disclosure in the module docstring.
  - Open-problem proofs live under `lean/TopologyByExample/OpenProblems/Solutions/` or `Resolved/` and do not
    edit `lean/TopologyByExample.lean` or `OpenProblems/Solutions.lean`. Standalone open-problem PRs are exempt
    from main-theory module-structuring rules; PRs modifying main-theory Lean or integrating open-problem results
    into the main library should follow the build-performance and silo rules in
    [`docs/agents/lean.md`](lean.md#cold-build-architecture-main-theory-structure-and-integrating-open-problems).
- **Open-problem solution records (`data/open-problems/solutions/<ID>.yaml`)**:
  - Valid schema, pinned `points`, `forcing_declaration` present for non-ZFC consistency/independence claims.
  - `model` lists only AI model names (alphabetical, separated by ` / `), with no harness name, effort setting,
    or role parentheticals.
  - Judge the submitted proof against the catalogue statement and its recorded award rules.
    Either certified side of an ordinary problem earns half credit even if a premise fails or
    the source asks for the opposite side. Check the notes describe the scope accurately.
    Preserve credit for a misstated target and link a corrected follow-up when a distinct
    statement is needed. If the unpaid half already captures the question, clarify it there.
    Respect explicit `model_question` flags.
  - Compare new solution IDs with the catalogue on `origin/main` at the batch cutoff. If the owner
    both introduces a bounty and resolves it in the same batch, even in separate PRs, keep the
    catalogue entry and checked solution. Set `points_waived: true` and `points: 0` on that award.
    This includes partial resolutions. Preserve the bounty and the resolution side, and list the
    waivers in the integration PR. Splitting a batch does not change this decision.
  - A new paid award needs a bounty already on `main`. For an independent contributor solving a
    newly listed problem, land the checked catalogue first and recheck the solution against the
    updated base. This does not affect award priority (Section 3).
- **Content, monographs, and journal**:
  - Every finite space needs an exact size and a Lean-verified finite cardinal profile. Check
    `content/cardinals.yaml` and `content/finite-cardinals.yaml` when a PR adds a finite space or
    establishes finiteness for an existing one. Include any new exact size in the ordered
    `SMALL` constants in `src/topology_by_example/cardinals.py`. After building, run
    `uv run python -m topology_by_example.catalogue cardinals --only <space-id>` for the new claims.
  - No hand-edited generated files, no files under `work/` or `references/`.
  - No modified or deleted existing journal release PDFs (`journal/build.py --check-releases`).
  - Check the evidence for each `value: false`. When the property's own `lean` expression is a negation, as for
    `second-category`, the claim is a double negation and usually needs an explicit `lean_proof`.
  - Look for the theorem or test behind each claim of completeness or exact count.
- **Independent review**: give each pull request, or each stack, to a fresh agent with its exact SHA and this
  section, read only. Have a different agent check any mathematics or prose written to fix what it finds.
- **Scope of fixes**:
  - Fix minor mechanical issues directly on the integration branch (stale imports after bundle consolidation,
    minor identifier renames, metadata version conflicts, trivial linter warnings).
  - If a PR has a fundamental mathematical flaw, uncertified axiom, or an unresolvable broken refactor, exclude
    it from the unified PR, leave it open, and document the reason clearly in the PR summary and handoff.

## 3. Adjudicate open-problem priority clashes

**Priority rule**: Priority for an open-problem award **goes to whoever first had a complete, valid Lean
proof on GitHub, whichever PR opened or merged first.** The owner's own proofs follow the same rule.

- The date of a proof is when the commit containing it was first pushed to this repository or a fork, as
  shown by GitHub's own records (such as the repository activity log). Commit dates can be set by hand and
  are not evidence. Without a push record, use the PR's `createdAt`.
- A partial proof or shared helper lemmas do not establish priority. Someone who builds on another
  person's lemmas to prove something new earns the award for it.
- Before merging an award, look for earlier proofs on `main`, in open PRs and on unmerged branches. When
  an earlier proof has no PR, ask its author whether they want to submit it.
- State the push times in the integration PR whenever they decide an award.
- PRs opened before 2026-12-27 (UTC) keep the previous rule: the PR that opened first has priority.

Whenever two PRs (either two open PRs, or an open PR and a PR already merged to `main`) touch the same
`data/open-problems/solutions/<ID>.yaml`, inspect the `side` and proof date of both PRs (find the merged PR
for `main`'s file with `git log --ancestry-path <commit>..origin/main --merges` and `gh pr view`):

1. **Same side (or full resolution vs same-side half)** — *true clash*:
   - Compare the proof dates of the two valid PRs. Below, the earlier PR is the one with the earlier proof.
   - If the **earlier PR is already on `main`**: keep `origin/main`'s solution YAML (`git checkout --ours`).
     The later PR's Lean proof may remain if it builds cleanly (e.g., an alternative proof from a weaker
     hypothesis), or be removed if redundant.
   - If the **earlier PR is open and a later PR merged to `main` first**: the earlier PR wins priority.
     Because `tools/check_solution_points.py --base origin/main` guards existing awards on `main` against
     silent edits, flag this explicitly to the owner so the award swap / bonus ledger adjustment is approved
     cleanly.
   - If **both PRs are open**: merge in the usual order and keep the earlier PR's solution YAML.
2. **Opposite sides (`consistent` vs `consistent_not`)** — *complementary half-awards, not a clash*:
   - For an ordinary problem, combine the certified sides under `awards:` in order of proof date.
     Keep `problem_id` at the top level and preserve every field of any existing award.
     The first half normally earns `bounty // 2`. Completion earns the base bounty minus points
     actually paid. A waived half still establishes its side and pays zero, so an eligible
     contributor completing the opposite side receives the full bounty.
3. **ZFC proof or refutation on a half-solved problem** — *completion, not a clash*:
   - Keep the earlier half-award and append the completing ZFC award (`bounty - already_paid`) under `awards:`.

## 4. Merge in chronological order and resolve conflicts

1. For a **new** batch, choose a short branch label in `batch` and start a fresh branch in a
   clean worktree. Seed the Lean cache only if needed.
   ```sh
   git switch --no-track -c "codex/$batch-integration" origin/main
   uv run tools/lean_cache.py seed
   ```
2. Take the earliest opened valid PR whose prerequisites are already present, breaking ties by PR
   number. For bounds credit, include only PRs changing inputs to the global count. A solution
   YAML can trigger a snapshot even when the proof and award affect only the open-problem ledger.
   Check the actual diff, including counting code. For mixed bounds work, save the reviewed PR
   metadata and run `uv run tools/attribute_bounds.py work/prs.json --plan`. Include dependencies
   beyond Git ancestry. Keep each marked cumulative revision and run the
   [intermediate counts](../../data/row-awards/README.md#sharing-one-interval-between-contributors)
   on it. They can run in parallel while the remaining work proceeds.
   Use `--no-ff` to preserve ancestry. Set `title` to the PR title and `coauthor_trailer`
   to the agent's complete `Co-Authored-By:` line.
   ```sh
   git merge --no-ff -m "Merge PR #$n $title" -m "$coauthor_trailer" "$sha"
   ```
3. Resolve common conflict patterns cleanly:
   - **Modify/delete conflicts on consolidated Lean files**: `main` periodically consolidates leaf modules
     into `LeafBundle*.lean`. Keep the deleted files deleted (`git rm`), inspect `git diff <base>..<sha>` for
     any declaration renames or code edits in those deleted files, and port them to the corresponding
     `LeafBundle*.lean` file.
   - **Monograph / journal metadata (`monograph.yaml`, `generated/meta.tex`, `paper.yaml`)**: keep the newer
     version and date from `main` (bump at most once for a merge to `main`; never alter existing release PDFs).
   - **Open-problem solution YAMLs**: apply the priority rules from Section 3.
   - **Independent proofs with the same module name**: check that a new path is unused on
     both branches and in the index before writing to it. Check the root for duplicate imports,
     other callers for declaration collisions, and theorem pages for identical signed implications.
   - **Concurrent bounds snapshots**: keep the complete published history as an unchanged prefix.
     Append the incoming measurements in their original order even if captured earlier. Recompute
     proposed credit from the new record low with `tools/scoring.py diff`, checking the intervening
     commits for attribution. Preserve all awards already on main and explain any change to proposed
     points in the PR.
   - **Expected counts in tests and notes** (for example `tests/test_full_cubes.py`): never pick a side. Recompute
     the value on the merged tree and update every note that quotes it.
4. After all merges, search the combined tree for declarations with the same full name in two modules, including
   work that reached `main` since each source branched. Git merges these cleanly, each module builds alone, and
   only the import of the library root fails. Keep one definition and import it.
5. Port a stale pull request with many conflicts in its own worktree. Keep its head as a merge parent so that
   GitHub closes it, preserve its credits, list what was dropped, and have the result reviewed again. Leave it for
   a later batch if it is not ready.
6. Commit any post-merge mechanical fixes as a separate, clearly described commit on the integration branch.

## 5. Push, open the unified PR, and cancel superseded CI runs

Start CI as soon as the reviewed batch is assembled. Continue local verification while it runs.

In sessions where `gh pr` is refused, use the REST equivalents: `gh api repos/{owner}/{repo}/pulls` to list and
create, `actions/runs?head_sha=$sha` for checks, `actions/runs/$run_id/cancel` to cancel, and
`-X PUT .../pulls/$n/merge -f merge_method=merge -f sha=$reviewed` to merge.

1. Commit all conflict resolutions and mechanical fixes. When the batch adds awards, run
   `uv run tools/check_solution_points.py --base origin/main` before pushing to catch catalogue dependencies
   early. Reuse that result in Section 6 if the base and award inputs are unchanged. Push the integration
   branch and open a pull request against `main` with `gh pr create --draft`. Mark it ready when its Checks are
   green (Section 7).
2. Structure the PR description with:
   - A table of all included PRs (`#N`, reviewed SHA, content summary, conflicts/fixes applied, and any priority
     adjudications).
   - A "Not included" section listing any skipped draft PRs or excluded invalid PRs with clear reasons.
   - A "Verification" section (updated as local checks finish).
   - A `Supersedes #...` line listing all consolidated PR numbers.
   - The standard AI disclosure sentence (`AGENTS.md`).
3. **Do not** run `gh pr merge --auto`: because the repository ruleset / branch protection on `main` is
   disabled, `--auto` merges immediately without waiting for CI. Leave the unified PR open while CI and local
   verification run, and merge it manually once all checks are green (Section 7).
4. You may always cancel CI runs that get in the way of the integration build, drafts included
   (standing permission from the owner). A draft's **Lean plan** job holds a runner while it waits for
   its turn, so many drafts at once can starve the integration build. Never cancel a run whose result
   you need, such as the integration PR's or `main`'s. A cancelled draft needs its Checks rerun
   before it is ready.
5. Once Checks has started on the integration head, cancel superseded pull-request
   Checks runs. Branch names can coincide across forks.
   For each included PR, use its reviewed head SHA and verify the PR number in the run details
   before cancelling. Leave unrelated workflows and runs for newer commits alone.
   ```sh
   gh run list --workflow Checks --event pull_request --commit "$sha" --json databaseId,status,url
   gh api "repos/{owner}/{repo}/actions/runs/$run_id" \
     --jq '[.name, .event, .head_sha, .status, [.pull_requests[].number]]'
   # Only for a confirmed match still queued or in progress
   gh run cancel "$run_id"
   ```

## 6. Verify the integrated changes in parallel with CI

Leave the full Python suite to [Checks](../../.github/workflows/checks.yml). It includes content
validation, study replay and site builds. Run the applicable checks below on the integrated tree.
For mathematical changes, verify the original claims against the compiled library. For reported
search gains, replay the relevant certificates or unseeded search and compare missing assignments
with the previous result. Several new assignments can complete just one face.

```sh
# 1. Build Lean and lint the changed modules (CI lints the rest; full lints are blocked)
uv run tools/lean_cache.py build
(cd lean && lake lint -- --no-build <Module> ...)

# 2. Check open-problem awards, pinned points, and Wip imports
uv run tools/check_awards.py
uv run tools/scoring.py check
uv run tools/check_solution_points.py --base origin/main
uv run tools/check_no_wip_imports.py

# 3. Rust tests when Rust or the query engine changes
# Refresh the catalogue used by the Rust integration tests after merging content.
uv run python -m topology_by_example.query --compile-kb work/query_kb.json
cargo test --manifest-path rust/Cargo.toml -p tbe-query-core -p tbe-kernels -p tbe-site

# 4. Check the journal and monographs when their files or data/sources/index.yaml change.
# A newly indexed source may replace a local extra_refs.bib entry in a cited work.
uv run python journal/build.py --check
uv run python journal/build.py --check-releases --base origin/main
uv run python monographs/build.py --check-versions-against origin/main
uv run python monographs/build.py --all --check
```

**Investigate query deadlines.** Adding constructions can slow the real catalogue even when
the engine code is unchanged. Find the exact query in the failed log or
[`tests/test_query_engine.py`](../../tests/test_query_engine.py). Rebuild the knowledge base
as above and reproduce the query with the same depth and axiom sweep settings. For a one-second
case, try 500 ms locally as a margin check. Use `--no-sweep` only if the case disables the sweep.

```sh
uv run python -m topology_by_example.query --kb work/query_kb.json --timeout-ms 500 "$query"
```

Compare the base and merged catalogues under the same conditions. Profile repeatable slowdowns,
fix the expensive search and confirm the expected answer and proof still hold. Keep the CI
deadline unchanged. Push the fix and verify the new head.

## 7. Recheck the reviewed commits and merge manually

1. Check the unified PR at natural checkpoints. Inspect failures with
   `gh run view "$run_id" --log-failed`. Fix code failures on the integration branch and push.
   If cold Lean workers time out waiting for a wave, check whether sibling workers are still queued.
   If several workers report HTTP 403 or 429 while listing artifacts, inspect the failed logs for
   the first error and check for overlapping cold builds. Cancel redundant Checks on superseded
   heads as in Section 5. A successful upload can precede a failed listing of the same artifact.
   Once runners are available, rerun the full Checks workflow for that commit. The workers calibrate
   and redistribute modules together, so retrying individual failed workers can mix assignments.
2. Refresh `origin/main` and re-read each source's draft status and head SHA. If a head moved,
   fetch it as in Section 1 and read its new commits.
   - **By default, do not chase it.** Merge the integration head that was reviewed and tested, and leave the newer
     commits for the next batch. The source stays open because its new head is not in `main`. Record its reviewed
     and current SHAs in the integration description.
   - Take the update into the current batch only if it fixes a fault in the part being merged, or if the
     integration branch needs another push anyway. Review it, update the description and wait for fresh CI.
   - Stop for review if a source reverted to draft, was rewritten or says its earlier commits are wrong.
3. Set `reviewed` to the full integration SHA you verified locally. If `main` advanced, inspect
   the diff. For a snapshot-only append, verify the published history and recheck scoring and
   pins against the updated base. For changed code or content, integrate the new base, review
   the result and rerun affected checks. Resolve conflicts before proceeding.
   ```sh
   git fetch origin main
   tree=$(git merge-tree --write-tree origin/main "$reviewed") && git diff "$reviewed" "$tree"
   ```
4. Verify the unified PR is ready and mergeable and `headRefOid` equals `reviewed`. Check Python,
   Lean and every other applicable job on **this integration head**. A green source run, a
   previous push or an empty check list is insufficient. Inspect job conditions for skipped
   workers. Check ancestry for every source before merging.
   ```sh
   gh pr view "$unified" --json isDraft,headRefOid,mergeable,reviewDecision,statusCheckRollup
   git merge-base --is-ancestor "$sha" "$reviewed"  # repeat for every source
   ```
5. Once checks pass, pin the manual merge to the full SHA you reviewed. If the head changed,
   return to review. Never substitute an unreviewed SHA to make the command succeed.
   ```sh
   gh pr merge "$unified" --merge --match-head-commit "$reviewed"
   git fetch origin main
   git merge-base --is-ancestor "$reviewed" origin/main
   git diff --stat "$reviewed" origin/main
   ```
   The SHA pins the integration head but not `main`. If the last command shows anything beyond changes you
   already checked, something else landed at the same moment and the combination is untested. At once repeat the
   search for duplicate declarations, `content check` and the affected tests and Lean modules on `origin/main`,
   and follow its Checks run to the end.
6. Verify each source with `gh pr view "$n" --json state,headRefOid,mergedAt` and check
   `git merge-base --is-ancestor "$current_sha" origin/main` using its **current** head.
   GitHub usually marks it merged automatically. Only close a still-open source as superseded
   if that ancestry check succeeds. Leave newer work open. Re-list the queue immediately and
   start the next eligible batch when running a loop.

## 8. Reconcile bounds after publication

1. Track the [bounds workflow](../../.github/workflows/bounds-snapshot.yml) separately from
   integration CI. A newer pending run can replace an older one. Check whether the latest run
   covers the inputs before retrying. Changes to counting code alone can miss the workflow's
   path filters. If no run covers a change affecting the count, dispatch
   `gh workflow run bounds-snapshot.yml --ref main -f force=true`.
   To test a change to the counting code before it lands, dispatch the workflow on its branch.
   That run measures and combines every part but publishes nothing.
2. On an updated checkout run `uv run tools/scoring.py check`, even when the PR queue is empty.
   Queued runs check out `main` when they start. Read the measured commits from the adjacent
   snapshots in [the history](../../data/bounds-history/snapshots.yaml). A single interval can
   span multiple batches. The trigger SHA and the commit publishing the snapshot can both differ
   from the measured commit.
3. Inspect the intervening inputs and run
   `uv run tools/scoring.py diff --base "$base_id" --head "$head_id" --scope all --json`.
   Use the scorer's points directly. For mixed contributions, use the cumulative revisions
   from Section 4 and [the attribution procedure](../../data/row-awards/README.md#sharing-one-interval-between-contributors).
   Reconstruct missing checkpoints against the actual base in dependency and opening order.
4. Record each paying step once. Include the ledger change in the next batch, or open a
   ledger-only PR if the queue is empty. Run both scoring and pin checks. Leave previously
   published awards intact.
