# Preparing a pull request for the merge queue

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Open pull requests are reviewed and merged in
batches by one coordinating agent, following the [merge playbook](merge-open-prs.md), when the owner asks for it.
Several pull requests are usually in flight at once. These rules keep yours easy to review, combine and merge.

## Who merges

Never merge a pull request, your own included, unless the owner explicitly asks (`AGENTS.md`, "Git"). A merge in
the middle of a batch changes `main` under work that has already been tested, so the combination on `main` may
never have been checked.

## Draft while you work, ready when you have finished

A draft says "do not merge this yet". A ready pull request says "I have finished, merge it when you like". Neither
says anything about CI: **do not wait for green Checks before marking a pull request ready.**

1. **Open it as a draft** if you still mean to add to it or change it. If the work is already finished and checked,
   open it ready.
2. **Check it locally** in proportion to the change (the validation matrix in
   [`working-method.md`](working-method.md)), and write in the description what ran on which commit and what you
   left to CI. Never leave out a failure that you know about.
3. **Mark it ready** as soon as you have nothing more to add and know of nothing that is wrong:
   ```sh
   gh pr ready <PR>
   # where gh pr is refused in a cloud session
   gh api -X POST repos/{owner}/{repo}/pulls/<PR>/ccr/ready_for_review
   ```
   Then confirm that the pull request is no longer a draft.
4. **Look at Checks later**, at a natural point in your work and never in a blocking or polling loop. If something
   failed and the pull request is still open, push the fix. The coordinator also fixes small failures in the
   merge batch, and only the batch has to be green before it reaches `main`.

**In a stack, mark each part ready from the bottom up.** A ready pull request declares everything it is stacked on
finished too. If a lower part must not be merged yet, keep the parts above it in draft.

**The task is not finished while its pull request is a draft.** Drafts are left out of merge batches, so a forgotten
draft is lost work. If you must stop before the work is finished, tell the owner that it is still a draft, what is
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
  out the arguments to check every claim, theorem pages included. Without a full build, leave this to the Lean job
  and say so in the description:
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
- Known gaps, and any part that needs a careful independent check.

## Stale branches

If `main` has moved so far that the branch has many conflicts, port the work to a fresh branch from `origin/main`,
drop what `main` already has, and list what you dropped. Preserve the original authorship and disclosures.
