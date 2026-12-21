# Playbook: Reviewing and Unifying Open Pull Requests

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Follow this playbook whenever the owner asks
to review all non-draft open pull requests, fix minor issues, resolve conflicts, adjudicate open-problem
priority clashes, and merge them into one unified pull request on top of the latest `main`.

## 1. Fetch and discover open PRs

1. Fetch the latest `origin/main` and list all open PRs:
   ```sh
   git fetch origin
   gh pr list --state open --limit 1000 \
     --json number,title,isDraft,author,createdAt,headRefName,headRefOid,mergeable,statusCheckRollup,url
   ```
2. Exclude draft PRs (`isDraft: true`) and sort the remaining non-draft PRs in **chronological order of
   `createdAt`** (oldest first).
3. Fetch each non-draft PR's head ref locally so you can inspect full diffs in git (`gh pr list --json files`
   truncates at 100 files):
   ```sh
   git fetch origin pull/<N>/head:pr-<N> ...
   ```
4. Verify each fetched SHA against `headRefOid` and check for stacked heads with
   `git merge-base --is-ancestor`. Review shared commits once. Recheck the heads before merging and
   never close a PR whose current head is missing from the merged history.
5. Inspect commit counts, file overlaps across open PRs, and file overlaps with `origin/main` since each PR's
   `merge-base`:
   - `git merge-base origin/main pr-<N>`
   - `git diff --name-only <base>..pr-<N>` vs `git diff --name-only <base>..origin/main`
   - Highlight any overlapping `data/open-problems/solutions/*.yaml` files (both across open PRs and against
     `origin/main`).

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
    updated base. Keep the original opening order for award priority.
- **Content, monographs, and journal**:
  - Every finite space needs an exact size and a Lean-verified finite cardinal profile. Check
    `content/cardinals.yaml` and `content/finite-cardinals.yaml` when a PR adds a finite space or
    establishes finiteness for an existing one. Include any new exact size in the ordered
    `SMALL` constants in `src/topology_by_example/cardinals.py`. After building, run
    `uv run python -m topology_by_example.catalogue cardinals --only <space-id>` for the new claims.
  - No hand-edited generated files, no files under `work/` or `references/`.
  - No modified or deleted existing journal release PDFs (`journal/build.py --check-releases`).
- **Scope of fixes**:
  - Fix minor mechanical issues directly on the integration branch (stale imports after bundle consolidation,
    minor identifier renames, metadata version conflicts, trivial linter warnings).
  - If a PR has a fundamental mathematical flaw, uncertified axiom, or an unresolvable broken refactor, exclude
    it from the unified PR, leave it open, and document the reason clearly in the PR summary and handoff.

## 3. Adjudicate open-problem priority clashes

**Priority rule**: Priority for an open-problem award **always goes to whichever PR opened first
(`createdAt`) with a valid solution — even if a later PR merged to `main` first.**

Whenever two PRs (either two open PRs, or an open PR and a PR already merged to `main`) touch the same
`data/open-problems/solutions/<ID>.yaml`, inspect the `side` and `createdAt` of both PRs (find the merged PR
for `main`'s file with `git log --ancestry-path <commit>..origin/main --merges` and `gh pr view`):

1. **Same side (or full resolution vs same-side half)** — *true clash*:
   - Compare `createdAt` of the two valid PRs.
   - If the **earlier PR is already on `main`**: keep `origin/main`'s solution YAML (`git checkout --ours`).
     The later PR's Lean proof may remain if it builds cleanly (e.g., an alternative proof from a weaker
     hypothesis), or be removed if redundant.
   - If the **earlier PR is open and a later PR merged to `main` first**: the earlier PR wins priority.
     Because `tools/check_solution_points.py --base origin/main` guards existing awards on `main` against
     silent edits, flag this explicitly to the owner so the award swap / bonus ledger adjustment is approved
     cleanly.
   - If **both PRs are open**: merge in `createdAt` order and keep the earlier PR's solution YAML.
2. **Opposite sides (`consistent` vs `consistent_not`)** — *complementary half-awards, not a clash*:
   - Both half-awards are valid and together prove independence. Combine them under `awards:` in `<ID>.yaml`,
     with the earlier PR's half-award first (`rating // 2`) and the completing PR's award second
     (`rating - already_paid`).
3. **ZFC proof or refutation on a half-solved problem** — *completion, not a clash*:
   - Keep the earlier half-award and append the completing ZFC award (`rating - already_paid`) under `awards:`.

## 4. Merge in chronological order and resolve conflicts

1. Reset or create the integration branch from the latest `origin/main` and seed the Lean cache:
   ```sh
   git checkout -B <integration-branch> origin/main
   uv run tools/lean_cache.py seed
   ```
2. Take the earliest opened valid PR whose prerequisites are already present, breaking ties by PR
   number. For mixed bounds work, save the reviewed PR metadata and run
   `uv run tools/attribute_bounds.py work/prs.json --plan` before integration. Include dependencies
   beyond Git ancestry. Keep each marked cumulative revision and run the
   [intermediate counts](../../data/row-awards/README.md#sharing-one-interval-between-contributors)
   on it. They can run in parallel while the remaining work proceeds.
   Use `--no-ff` so every PR's commit history and authorship are preserved.
   ```sh
   git merge --no-ff pr-<N> -m "Merge PR #<N>: <title>"
   ```
3. Resolve common conflict patterns cleanly:
   - **Modify/delete conflicts on consolidated Lean files**: `main` periodically consolidates leaf modules
     into `LeafBundle*.lean`. Keep the deleted files deleted (`git rm`), inspect `git diff <base>..pr-<N>` for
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
4. Commit any post-merge mechanical fixes as a separate, clearly described commit on the integration branch.

## 5. Push, open the unified PR, and cancel superseded CI runs

Open the unified PR **before** waiting on the full local Lean build and pytest suite so CI and local
verification run in parallel:

1. Commit all conflict resolutions and mechanical fixes. When the batch adds awards, run
   `uv run tools/check_solution_points.py --base origin/main` before pushing to catch catalogue dependencies
   early. Reuse that result in Section 6 if the base and award inputs are unchanged. Push the integration
   branch and open a pull request against `main` with `gh pr create`.
2. Structure the PR description with:
   - A table of all included PRs (`#N`, content summary, conflicts/fixes applied, and any priority
     adjudications).
   - A "Not included" section listing any skipped draft PRs or excluded invalid PRs with clear reasons.
   - A "Verification" section (updated as local checks finish).
   - A `Supersedes #...` line listing all consolidated PR numbers.
   - The standard AI disclosure sentence (`AGENTS.md`).
3. **Do not** run `gh pr merge --auto`: because the repository ruleset / branch protection on `main` is
   disabled, `--auto` merges immediately without waiting for CI. Leave the unified PR open while CI and local
   verification run, and merge it manually once all checks are green (Section 7).
4. Cancel only superseded pull-request Checks runs. Branch names can coincide across forks.
   For each included PR, use its reviewed head SHA and verify the PR number in the run details
   before cancelling. Leave unrelated workflows and runs for newer commits alone.
   ```sh
   gh run list --workflow Checks --event pull_request --commit "$sha" --json databaseId,status,url
   gh api "repos/{owner}/{repo}/actions/runs/$run_id" --jq '.pull_requests[].number'
   # Only for a confirmed match still queued or in progress
   gh run cancel "$run_id"
   ```

## 6. Run the full local verification suite in parallel with CI

Run all checks that CI enforces (`.github/workflows/checks.yml`) for the changed inputs while CI runs:

```sh
# 1. Build Lean and lint
uv run tools/lean_cache.py build
(cd lean && lake lint)

# 2. Check open-problem awards, pinned points, and Wip imports
uv run tools/check_awards.py
uv run tools/scoring.py check
uv run tools/check_solution_points.py --base origin/main
uv run tools/check_no_wip_imports.py

# 3. Rust query-engine tests (when rust/ or query engine files changed)
# Refresh the catalogue used by the Rust integration tests after merging content.
uv run python -m topology_by_example.query --compile-kb work/query_kb.json
cargo test --manifest-path rust/Cargo.toml -p tbe-query-core

# 4. Check the journal and monographs when their files or data/sources/index.yaml change.
# A newly indexed source may replace a local extra_refs.bib entry in a cited work.
uv run python journal/build.py --check
uv run python journal/build.py --check-releases --base origin/main
uv run python monographs/build.py --check-versions-against origin/main
uv run python monographs/build.py --all --check

# 5. Full Python test suite (includes content validation, slice replay, strict/draft site builds)
TBX_SITE_JOBS=1 uv run pytest
```

If any local or CI check fails, fix the issue, commit, and push so CI restarts promptly.

## 7. Monitor CI, merge manually, and close superseded PRs

1. Monitor the unified PR's CI checks until every required check is green (use `schedule` timers or periodic
   checks rather than tight polling loops; if a check fails, investigate, push a fix, and keep monitoring).
   If cold Lean workers time out waiting for a wave, check whether sibling workers are still queued.
   If several workers report HTTP 403 or 429 while listing artifacts, inspect the failed logs for
   the first error and check for overlapping cold builds. Cancel redundant Checks on superseded
   heads as in Section 5. A successful upload can precede a failed listing of the same artifact.
   Once runners are available, rerun the full Checks workflow for that commit. The workers calibrate
   and redistribute modules together, so retrying individual failed workers can mix assignments.
2. Once all CI checks and local verification pass, merge the unified PR manually with `--merge` so commit
   ancestry is preserved (and GitHub automatically marks superseded PRs as merged):
   ```sh
   gh pr merge <UNIFIED-PR> --merge
   ```
3. Once the unified PR is merged onto `main`, verify that every superseded PR is closed; for any that remain
   open, close them explicitly with a comment pointing to the merged unified PR:
   ```sh
   gh pr close <N> --comment "Superseded by and merged via #<UNIFIED-PR>."
   ```
4. Clean up temporary local `pr-<N>` refs (`git branch -D pr-<N> ...` if created as branches).
5. Changes to counting code alone can alter the bounds without triggering a snapshot.
   If the reviewed change affects the count and no run covers it, dispatch
   `gh workflow run bounds-snapshot.yml --ref main -f force=true` after merge.
   Queued runs check out main when they start. Use the commit recorded in the snapshot
   to identify the measured inputs, since more PRs may have landed since the trigger.
6. When the bounds snapshot lands, check `uv run tools/scoring.py check` on the updated
   checkout for unclaimed gains. Review the actual inputs against the preceding snapshot, including
   any intervening branch measurements. Record [bounds credit](../../data/row-awards/README.md)
   for each paying step. For multiple contributors, supply the cumulative counts to
   `tools/attribute_bounds.py` and check the resulting shared award. If a checkpoint is missing or
   the base changed, reconstruct the cumulative inputs in the same dependency and opening order.
