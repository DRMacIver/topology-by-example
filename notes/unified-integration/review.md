# Review of the combined integration

Date: 1 December 2026. Baseline: `5ad486d9`, the local union of the book,
literature and connectedness-study sessions. Current execution plan:
[unified completion](../../plans/unified-completion.md).

## Review coverage

Three substantial parallel audit parcels covered Lean interfaces and duplication;
Python/study/site integration and performance boundaries; and the complete scope,
content/staging and dependency crosswalk. The coordinator applied shared fixes,
reconciled documents and owns the final verification. This was an integration
review with targeted mathematical checks, not a fresh manual rederivation of
all 123,368 added lines since the earlier grid checkpoint. Kernel compilation,
generated standard-axiom checks and existing independent exposition audits
remain the proof evidence for the wider library.

The audit compared every Wip module with canonical modules, checked the canonical
import graph, classified every staged/canonical Markdown overlap, inspected the
new study generation/validation paths and audited every literature requirement
and book residual. No imported source layer or canonical reader prose was changed.

## Cleanup and fixes

- Removed **73 promoted Lean copies** from Wip. Seventy same-name files were
  identical after import-path substitution; two differed only by canonical
  documentation/naming improvements. The additional lifted-cardinality copy
  matched after its canonical namespace substitution. No surviving Wip file
  imported a removed copy. All nine unique Wip modules were preserved.
- Removed **880 superseded staged files**: 775 exact copies (including a Lean module),
  27 differing only in promoted module paths, 49 individually reviewed older drafts,
  and 29 direct values now proved by the canonical deduction theory. Conditional
  values were checked in both cases; family hypotheses were preserved. Research,
  handbacks, source audits and unpromoted records remain. Live links were redirected
  to canonical files. Earlier implementations remain recoverable from the baseline
  in Git; historical checkpoint hashes were not rewritten.
- `CompleteErdos.tendsto_of_coordinates_and_norm` now calls the shared
  `HilbertNormGraph.tendsto_of_coordinates_norm`. Removed its duplicate finite-head
  proof scaffold while retaining the public declaration, module and content link.
- `NovakDisjointSupports.exists_disjoint_supports` now repackages the shared
  `StoneCechNaturals.exists_disjoint_supports`; its duplicate recursive selection
  scaffold was removed. The public cardinality result and more general ultrafilter
  embedding theory are retained. The added import has no cycle.
- Witness-certificate generation now uses a fresh `Content` with its own space map
  and derived caches. Previously anonymous recipe nodes leaked into the caller's
  canonical space list. Regression tests cover both successful rendering and an
  exception after a recipe is registered; the caller remains unchanged.
- Replaced the roadmap's competing current logs with a short combined state and
  one plan. Preserved the older backlog separately. Marked the three handoffs and
  execution logs historical; updated merged literature credits and corrected the
  false pending ordinary-Erdős construction. Updated worker instructions to one
  coordinator, substantial parcels and one finishing gate per batch.

The reciprocal/dyadic complete Erdős presentations were not merged based on a
matching profile. Their identity/source audit is explicit in A1. The two βℕ
remainder interfaces retain compatible clients; B owns further interface factoring.
Misra's disconnected sparse limit and connected alternative remain distinct.
The preserved generic Luzin construction is assigned to T26 with CH retained.

## Reconciled scope

The unified plan assigns all S01–S34 and T01–T27, both missing concrete book
constructions, all exact source illustrations and the fixed 28-property study.
Completed literature packages are credited. Ordinary Erdős dimension, the stronger
Novák square/pair, Stone's general power theorems, Hahn–Mazurkiewicz, and the
selectivity part of T25 remain precise extensions to existing work.

An independent plan check found no dropped requirement. Its recommendations were
incorporated: one accountable owner for every later dependency, explicit reuse of
the staged generic Luzin theorem, tooling-path ownership, a checkpoint freeze, and
an eventual reproducible sparse-certificate verifier with input digests and pin
tracking. The present six-study publication path enumerates full Boolean tables;
F1 must introduce a sparse path before registering the 28-property study.

## Refreshed study inventory

One shared depth-one search, with the existing saved deeper recipes, gives:

| Item | Combined inventory |
| --- | --- |
| Canonical and source-assisted candidates | 1,077 |
| Canonically witnessed full patterns | 396 |
| Candidates without a recorded witness | 681 |
| Named canonical/source-supported patterns | 110 / 111 |
| Minimal unresolved triples, canonical/source-assisted | 123 / 112 |
| Construction evaluations / retained witnesses | 65,974 / 8,394 |
| Depth search cap / exhaustion | Uncapped; not a fixpoint |

There are no unresolved singles or pairs relative to this evidence. Compared with
the retained 395-pattern inventory, the added full pattern is
`1111111000100000000000000001`, witnessed by the already integrated
Gillman–Jerison Λ. No new space was constructed during this review. The refined
Erdős space remains outside the inventory. These counts describe the available
theory and witnesses; they are not an assertion that every candidate is realizable
or every missing witness is an open literature problem.

The regenerated bundle is kept in ignored `work/unified-review/certificate/` and
must be regenerated from tracked inputs when that directory is unavailable. Its
manifest's generated status is not verification. The final validation section
records the separate Lean checks.

## Validation

- Fresh own-library `lake build --wfail`: all 19,619 jobs passed without errors
  or warnings. The final ultrafilter refactor then rebuilt its affected dependants
  and generated checks successfully; final global `lake lint` passed.
- All nine retained Wip modules compiled through their four endpoint targets,
  without warnings. No Mathlib source build or pin change was needed.
- Full Python suite: **711 passed**, including both new isolation regressions and
  the pinned π-Base import reproduction. The run took 251.17 seconds.
- Content validation and both generator freshness checks passed. Canonical counts
  remain 263 spaces, 885 theorem records and 15 documented open cells.
- Strict site build: **1,878 pages**. The full suite checks all local site links
  and proof links; all changed-document relative links also resolve.
- Regenerated and separately compiled `CandidateCoverage`, `AllWitnessRows` and
  `StudyClassification`; all passed Lean. The combined certificate now proves
  **396–1,077** for the actual topological property assignments, with the project's
  standard-axiom checks. The generated manifest remains marked unchecked by design;
  the successful compilation logs and separate local verification record are the
  evidence of this run.

The scratch logs and per-file cleanup maps are retained under
`work/unified-review/`; none is a required tracked dependency.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
