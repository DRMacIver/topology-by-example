# Verified open-problem resolutions

Each file in this directory records the Lean-verified awards on one problem from
`notes/open-problems-survey/catalogue.json`, named `<PROBLEM-ID>.yaml` (for example,
`TBE-OP-4824.yaml`). Using one file per problem avoids merge conflicts when multiple
contributors or pull requests work on different problems concurrently.

## What counts

Every problem is a plain statement `P` (its catalogue Lean `Prop`); the catalogue's logical type
(Type A/B/C) does not change what counts.

* A problem is **resolved** when `P` is proved in ZFC, refuted in ZFC (`¬ P`), or both `P` and
  `¬ P` are shown to follow from certified ZFC-consistent hypotheses (either via a direct
  `IndependentOfZFC P` bundle or across two half awards).
* Showing **one direction consistent** is a **half award**: it pays half the problem's rating and
  the problem stays open ("half solved"). Accepted evidence for `P` (symmetrically for `¬ P`): a
  direct `ConsistentWithZFC P` bundle (or `ConsistentRelativeToSupercompact P`); or a Lean proof of
  `H → P` paired with a `forcing_declaration` certifying `H` as `ConsistentWithZFC H`,
  `IndependentOfZFC H` (or `IndependentOfZFC H'` with `H = ¬ H'`), or
  `ConsistentRelativeToSupercompact H` (PFA and the like count the same). Note the metamathematical
  caveat in `lean/TopologyByExample/Forcing/Certificates/Basic.lean`: a Lean proof of `H → P` is a
  theorem of Lean's type theory rather than a syntactic derivation of a first-order sentence for
  `P` from ZFC plus `H`, so combining two such half awards yields a split by certified consistent
  hypotheses rather than a mechanised syntactic independence proof of `P` itself.
* An **equivalence** `P ↔ Q` (or `P ↔ ¬ Q`) with another problem `Q`, both open when it is
  recorded, closes the **lower-rated** of the two (on a tie, the later-numbered ID) and pays its
  rating. The record goes in the merged problem's file and names the survivor in `equivalent_to`,
  which fixes the decision against later re-ratings. The merged problem shows as resolved by
  equivalence, linked to the survivor, and takes the survivor's eventual answer (flipped through a
  negated equivalence); it pays nothing further. Chains of merges must end at one survivor;
  cycles are rejected, and an equivalence with an already-resolved problem is just an ordinary
  solution.
* A **model question** carries `"model_question": "consistent_not"` (or `"consistent"`) in its
  catalogue entry: what its source asks for is one model, not a decision in ZFC. "Does axiom `A`
  imply `Q`?" is stated as `A → Q` with `consistent_not` (the answer is a certified `H` with
  `H → ¬ (A → Q)`, i.e. `H` implies `A ∧ ¬ Q`; any certified `H` that provably implies `A` will
  do); "is it consistent that `X` exists?" is stated as `∃ X` with `consistent`. An award on the
  named side (the same evidence as a half award on that side) **closes it in full** and pays the
  whole rating; a ZFC proof or refutation closes it as usual. It has no half state: an award on
  the opposite side is rejected (by the loader, the points guard and the link-check generator),
  and so is any equivalence into or out of a model question (merging would mix its one-sided
  answer with an ordinary problem's two halves). Such questions are usually follow-ups
  (`follow_up_to`) of a plain statement `Q` that is scored in the ordinary way.

## Who gets the award

If several people solve the same problem, the award goes to whoever first had a complete, valid Lean proof
on GitHub, in this repository or a fork, going by GitHub's record of when it was pushed. Opening a draft
pull request as soon as a proof is complete makes that date easy to see. The full rule is in
[`docs/agents/merge-open-prs.md`](../../../docs/agents/merge-open-prs.md#3-adjudicate-open-problem-priority-clashes).

## Points (bounties)

Every open problem in `notes/open-problems-survey/catalogue.json` carries a fixed
per-problem `bounty` (calibrated from historical tier/difficulty ratings and pinned
per problem rather than recomputed by a formula; importance and difficulty tags
remain in the catalogue for browsing and filtering — see
[`notes/open-problems-survey/README.md`](../../../notes/open-problems-survey/README.md#bounties-and-ratings)).
Leave bounties and ratings out of solution submissions. Every award pins its points
in `points` when it is made, and never changes afterwards, whatever happens to the
problem's bounty later:

* a full resolution with nothing paid before pins the problem's bounty;
* a half award pins half the bounty, rounded down (`bounty // 2`: odd bounties such
  as 5, 15, 45 and 135 round down);
* the award that completes a problem (the other direction's consistency, or a ZFC proof or
  refutation, or an equivalence) pins the problem's bounty at that time minus the total already
  paid on it;
* an equivalence pins the merged problem's bounty minus anything already paid on it (normally
  nothing);
* an award on a model question's named side pins the full bounty.

The bounty is the catalogue's as it stands before the change that makes the award. A
half-solved problem's bounty may be raised, but loading the catalogue fails if its bounty falls
to or below what was already paid, so the remainder stays positive. With `points_waived: true`
an award counts for the problem's state but adds 0 points to every leaderboard total; its page
shows the points as waived. Solutions recorded before awards were pinned keep their original
points through the catalogue's `legacy_points` and need no `points` key.

Open-problem bounties stack cleanly with combinatorial bounds awards (`data/row-awards/`,
3,000 points per effective bit closed across all tracked properties — see
[`data/row-awards/README.md`](../../row-awards/README.md)).

On pull requests CI runs `tools/check_solution_points.py --base <base>` and
`tools/scoring.py check`, which fail if an existing award, bonus, or row award changes
value or if a new award's pin differs from what the rules above give against the base
catalogue (so editing a problem's bounty in the change that claims it gains nothing).
Both leaderboards use the same awards.

### Bonus ledger

`data/open-problems/bonuses/<ID>.yaml` holds discrete bonus events issued by the maintainer, one
per file. Bonuses count towards the contributor and model totals on the leaderboard and are
listed on the problems they name, but they are not part of any problem's award (so not
"already paid" when a problem is completed). The guard reports every new bonus; an existing
award may be reduced only when new bonuses to the same contributor and model cover the
difference exactly (how one-sided awards made under the earlier rule were reopened as halves).

```yaml
id: TBE-OP-0555-reopened           # must match the filename stem
contributor: "Deklan Webster"
github: "deklanw"                  # optional
agent: "Codex"                     # optional
model: "Claude Opus 5.5 / GPT-6.3 Astra"
points: 90
date: "2026-12-14"
problem_ids: [TBE-OP-0555]
note: >-                           # mandatory: why the bonus exists
  Awarded in full under the earlier rule, which counted a one-sided consistency result as a
  resolution; the problem was reopened as half-solved on 2026-12-14 and the original award
  preserved.
```

## How to add an award

1. Formalize a complete Lean 4 proof in a new file under
   `lean/TopologyByExample/OpenProblems/Resolved/` (without modifying the target statement),
   with zero `sorry` and only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
   For consistency or independence results, build on the CTM forcing library under
   `lean/TopologyByExample/Forcing/` (its `ConsistentWithZFC` and `IndependentOfZFC` bundles in
   `Forcing/Certificates/Basic.lean`) and/or `lean/Textbooks/Halbeisen/`.
   - Use **your own name** in `Copyright` and `Authors:`, and an honest AI disclosure in the
     module docstring naming the AI system and the human who directed it (see `AGENTS.md`).
   - Do **not** edit `lean/TopologyByExample.lean` or `lean/TopologyByExample/OpenProblems/Solutions.lean`:
     `lean/lakefile.toml` discovers and builds all modules under `OpenProblems/` automatically.
2. Verify locally:
   ```sh
   cd lean
   lake exe cache get
   lake build --wfail
   lake lint -- --no-build TopologyByExample.OpenProblems.Resolved.<YourModule>
   ```
3. Add or extend `data/open-problems/solutions/<PROBLEM-ID>.yaml`, then run
   `uv run tools/check_awards.py` and `uv run tools/check_solution_points.py --base origin/main`
   from the repository root. `check_awards.py` checks that the
   compiled theorem proves the recorded side of the catalogue statement. Use
   `--only TBE-OP-4633` to focus on one record. CI checks the whole ledger.

A full resolution (a single YAML mapping):

```yaml
problem_id: TBE-OP-4633
resolution: disproved            # proved | disproved | independent | consistent | equivalent | literature_resolution
date: "2026-12-08"
contributor: "Your Name"
github: "your-github-handle"     # optional
agent: "Claude Code"             # optional harness (e.g. "Claude Code", "Codex", "Antigravity", "Human only")
model: "Claude Opus 5.5"         # model name(s) only; see formatting rules below
lean_declaration: "TopologyByExample.OpenProblems.Resolved.TbeOp4633.disproved"   # type ¬ P
forcing_declaration: ""          # optional; required for `independent`
pr_url: "https://github.com/..." # optional
notes: "Short description of the proof or formalization."
points: 120                      # the bounty, pinned when made; see "Points (bounties)"
points_waived: false             # optional
```

`side` records what an award establishes: `proved` (`P`), `disproved` (`¬ P`), `independent`,
`consistent`, `consistent_not` or `equivalent`. It follows from `resolution` for `proved`,
`disproved`, `independent` and `equivalent`; `resolution: consistent` must give it; a
`literature_resolution` (formalizing a published proof rather than a new discovery) without a
`side` must be a full resolution (`P`, `¬ P` or independence of either).

A half award (here: CH implies `¬ P`, with CH certified consistent):

```yaml
problem_id: TBE-OP-0012
resolution: literature_resolution   # or `consistent` for a new result
side: consistent_not                # consistent: P is consistent; consistent_not: ¬ P is
date: "2026-12-13"
contributor: "Your Name"
model: "Claude Opus 5.5"
lean_declaration: "TopologyByExample.OpenProblems.Resolved.TsabanDSpace.not_vanDouwen_of_ch"   # H → ¬ P
forcing_declaration: "TopologyByExample.OpenProblems.Resolved.TsabanDSpace.chConsistent"      # ConsistentWithZFC H
notes: "..."
points: 270                         # half the bounty, rounded down
```

Several awards on one problem (a later award appended; earlier ones never change):

```yaml
problem_id: TBE-OP-0012
awards:
  - resolution: literature_resolution
    side: consistent_not
    date: "2026-12-13"
    contributor: "First Contributor"
    lean_declaration: "..."
    forcing_declaration: "..."
    points: 270
  - resolution: consistent
    side: consistent              # the other direction: the problem is now independent
    date: "2027-01-05"
    contributor: "Second Contributor"
    lean_declaration: "...TbeOp0012.consistent"      # ConsistentWithZFC P
    points: 270                   # the rating then, minus the 270 already paid
```

An equivalence, recorded on the lower-rated problem:

```yaml
problem_id: TBE-OP-5678          # the lower-rated (or, on a tie, later-numbered) problem
resolution: equivalent
equivalent_to: TBE-OP-1234       # the survivor, which stays open
negated: true                    # the declaration is P ↔ ¬ Q (default false: P ↔ Q); Q ↔ ¬ P also checks
date: "2026-12-14"
contributor: "Your Name"
model: "Claude Opus 5.5"
lean_declaration: "TopologyByExample.OpenProblems.Resolved.TbeOp5678.iff_not"
points: 60                       # the merged problem's bounty
```

The filename stem must match `problem_id` exactly (`TBE-OP-4633.yaml` ↔ `problem_id: TBE-OP-4633`).
The site build, leaderboard, and `tools/pick_problem.py` aggregate every `*.yaml` file in this
directory automatically; `tools/pick_problem.py` treats half-solved problems as open and merged
ones as solved.

### Formatting the `model` field

The leaderboard displays and groups entries by `model` (falling back to `agent` only when `model` is omitted):

- List **only the AI model name(s)**, including the version when known (e.g. `"Claude Opus 5.5"`, `"Gemini 4 Neon"`, `"GPT-6"`).
- Do **not** include the agent harness (put that in `agent` if you want to record it), reasoning-effort settings (such as `(High)` or `(XHigh)`), or role/workflow parentheticals (such as `(coordinator)`, `(workers)`, or `(proof)` — record detailed role attribution in `notes` instead).
- When multiple models contributed, list the distinct model names separated by ` / ` in alphabetical order (e.g. `"Claude Fable 5.2 / Claude Opus"` or `"Claude Fable 5.2 / Claude Opus / GPT-6.2 Astra"`).
- For purely human proofs with no AI assistance, omit `model` and set `agent: "Human only"`.

## When the catalogue and the source differ

Submit the proof of the published Lean statement unchanged. A verified resolution
or half-resolution earns its usual credit even if we misstated the question.
Explain any discrepancy in the award notes. If a different statement is needed,
keep the original award and add the corrected question under a fresh ID with a
new Lean declaration and `follow_up_to` pointing to the original. When the source
omits a likely hypothesis, first check whether the strengthened version is already
settled.

On an ordinary problem either certified consistency direction counts. For example,
if the statement is `A → Q`, a model satisfying `¬ A` proves the positive half.
The remaining consistency direction requires a model satisfying `A ∧ ¬ Q`.
For `A ∧ Q`, a model satisfying `¬ A` proves the negative half. The positive
half requires both conjuncts together. When that remaining direction is what
the source asks for, spell it out on the same entry. Explicit `model_question`
entries have their own one-sided rule above.

## Allowed keys

A record may use only these keys (an unknown key, such as `summary:` for `notes:`, is an error, since it would
otherwise be silently dropped): `problem_id`, `resolution`, `date`, `contributor`, `github`, `agent`, `model`,
`lean_declaration`, `forcing_declaration`, `pr_url`, `notes`, `points`, `points_waived`, `side`, `equivalent_to`,
`negated`; plus the legacy keys `resolved`, `answer`, `lean_file`, `references` found in early records. A
multi-award file has only `problem_id` and `awards`, each award using the keys above. Bonus records
(`data/open-problems/bonuses/`) allow `id`, `contributor`, `github`, `agent`, `model`, `points`, `date`,
`problem_ids`, `note`.
