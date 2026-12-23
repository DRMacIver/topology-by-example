# Preparing a pull request for the merge queue

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Open pull requests are reviewed and merged in
batches by one coordinating agent, following the [merge playbook](merge-open-prs.md), when the owner asks for it.
Several pull requests are usually in flight at once. These rules keep yours easy to review, combine and merge.

## Who merges

Never merge a pull request, your own included, unless the owner explicitly asks (`AGENTS.md`, "Git"). A merge in
the middle of a batch changes `main` under work that has already been tested, so the combination on `main` may
never have been checked.

## Integrate the results first

Making a result ready for a pull request includes integrating it into the main content (owner, 2026-12-22). A
Lean proof on its own, or one that lives only under `OpenProblems/`, is not finished work. Before marking a pull
request ready:

1. **Reusable mathematics is in the main library.** Spaces go to `lean/TopologyByExample/Spaces/`, theorems to
   `Theorems/`, consistency results to `Axioms/Independence/`, each registered in `lean/TopologyByExample.lean`. A file
   in `OpenProblems/Resolved/` only applies them to the catalogue statement. Look for an existing definition
   before adding one (operators and glossary included).
2. **Every relevant page exists.** Each example has a space page with a value file for every property that was
   proved, each theorem a theorem page, each new operator, axiom or notion its own page. Existing pages that the
   result improves (an axiom page, a base space, an open problem with cells that are now settled) are updated.
3. **A fresh subagent has checked the pages.** It gets the pages and the Lean files, not your conclusions, and
   checks every definition, statement and proof step. Fix what it finds.
4. **The results are wired into the machinery.** Go through this list and do what applies: `content check`;
   `tools/redundant_values.py --changed-since origin/main`; the catalogue check of claims; space groups;
   `content/consistency.yaml`; study replay; open-problem awards (`tools/check_awards.py --orphans`); monograph
   appendices and versions; computed counts in tests; `lean/README.md` and `docs/agents/state.md`; the bounds count
   and row awards. Confirm from `content/` alone, by the deduction engine, that the claims you make in the
   description follow.

A caveat such as "not checked by anyone" or "not yet added to `content/`" is not something to report. It names
a step that is still to be done. If a step cannot be done, keep the pull request a draft and say what blocks it.

## Draft until it passes, then mark it ready yourself

1. **Open it as a draft** (`gh pr create --draft`, or `-F draft=true` with the REST API). Drafts get the same full
   Checks run as any other pull request.
2. **Watch it.** The agent that opened the draft owns it until it is ready. Subscribe to its activity or schedule
   a check if your tools allow it, and otherwise look at Checks at natural points in your work. Never wait in a
   blocking or polling loop: carry on with other work meanwhile.
3. **Fix what fails**, along with any review comments and conflicts, and push again. Finish adding to the work now.
4. **Mark it ready** as soon as Checks are green on the current head, the integration above is complete and
   nothing is left to fix:
   ```sh
   gh pr ready <PR>
   # where gh pr is refused in a cloud session
   gh api -X POST repos/{owner}/{repo}/pulls/<PR>/ccr/ready_for_review
   ```
   Then confirm that the pull request is no longer a draft.

**The task is not finished while its pull request is a draft.** Drafts are left out of merge batches, so a forgotten
draft is lost work. If you must stop before it is ready, tell the owner that it is still a draft, what is
missing and who should finish it, and put the same in the description. A draft that is abandoned on purpose should
be closed with a reason, if the owner agrees.

## Once it is ready, leave it alone

- A ready pull request may already be under review or in a batch. Push to it only to fix a fault or a conflict, and
  add a line to the description saying what changed.
- For anything larger, or if you find that the work is wrong, return it to draft (`gh pr ready <PR> --undo`), say
  why, and go through the steps above again.
- Put further work in a new pull request, even when it continues the same subject. If it needs the earlier one,
  branch from that branch and begin the description with `Stacked on #N`.
- Do not merge `main` into a ready branch just to refresh it. Each push moves the head, which needs a new review.
  Merge `main` when there is a real conflict. Never rewrite the history of a ready branch.

## Checks that catch what most often breaks a batch

The Python tests do not compile claims, so these faults pass locally and fail only in the Lean job.

- **Monograph versions.** A new theorem about properties that a monograph covers changes its generated appendix, and
  CI then requires a higher version. Regenerate, raise the version once, and check:
  ```sh
  uv run python monographs/build.py --all --check
  uv run python monographs/build.py --check-versions-against origin/main
  ```
- **Claims against the compiled library.** With the whole library built, check each space you added or changed. Leave
  out the arguments to check every claim, theorem pages included. Without a full build, rely on the Lean job of
  the draft and fix what it reports:
  ```sh
  uv run python -m topology_by_example.catalogue spaces --only <space-id>
  ```
- **False values of a property that is itself a negation.** `second-category` is defined as `¬ IsMeagre univ`, so
  its value `false` needs a proof of `¬¬ IsMeagre univ`. A theorem stating `IsMeagre univ` needs the extra line
  ```yaml
  lean_proof: "fun h => h TopologyByExample.MySpace.isMeagre_univ"
  ```
  Look at the `lean` field in `content/properties/<id>.md` before recording a false value.
- **Declaration names.** Two modules that each build can still break the library root if both declare the same full
  name. Search `lean/` on the latest `origin/main` for the names you add, and look at open pull requests on the
  same subject. Reuse an existing definition by importing it, and make helpers `private`.
- **Computed constants.** Recompute expected counts, such as those in `tests/test_full_cubes.py`, together with any
  note that quotes them. Say in the description how to recompute them, because the coordinator must do it again if
  another pull request in the batch changes the same count.
- **Claims of completeness.** Support "all", "every" or "exactly n" with a theorem or a quick test over the recorded
  data. Such a claim can fail because a true implication was never recorded.

## What the description should say

- What changed and why, and which checks ran on which commit. Name anything you left to CI.
- `Stacked on #N`, or any other pull request it depends on or overlaps with.
- Whether it changes the inputs to the [bounds count](../../data/row-awards/README.md) (properties, spaces, families,
  operators, or theorems other than `kind: general`), and the contributor, agent and model to credit.
- Mathematical questions that remain open. Unfinished integration or checking does not belong here: finish it.

## Stale branches

If `main` has moved so far that the branch has many conflicts, port the work to a fresh branch from `origin/main`,
drop what `main` already has, and list what you dropped. Preserve the original authorship and disclosures.
