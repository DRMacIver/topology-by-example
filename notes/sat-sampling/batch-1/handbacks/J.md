# Hand-back, parcel T-J (locally relatively compact + Lindelof)

## Record (staging/theory/sat-J/theorems/), `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration |
|---|---|---|
| lindelof-locally-relatively-compact-implies-strongly-paracompact | lindelof, locally-relatively-compact -> strongly-paracompact | `TopologyByExample.SatJ.stronglyParacompact_of_lindelof_lrc` (both hypotheses instances) |

Lean: `lean/TopologyByExample/Wip/SatJ.lean` (helpers `exists_open_compact_closure`, `exists_exhaustion`).
Builds with no errors, warnings or sorry; axioms propext, Classical.choice, Quot.sound only. The
generator's example for the record was checked in a cut-down scratch module (generated shard
`Theorems00` contains the example; scratch files deleted).

## Results [0]-[5]
- [0]-[4] are corollaries through recorded implications (strongly-paracompact -> paracompact ->
  countably paracompact -> countably metacompact; paracompact -> metacompact): no extra records.
- [5] hemicompact: already derived by recorded theorems (LRC -> weakly locally compact; lindelof + WLC ->
  sigma-compact; WLC + sigma-compact -> hemicompact). No record added.

## Differences from the results file
The proof is the file's Theorem A step 4 (shells A_n, O_n), with no change. Nothing false; no extra hypotheses.
No reference fields.

## Integrator actions
- Copy the record to `content/theorems/`, import `TopologyByExample.Wip.SatJ` (or move it into a Theorems/ module); regenerate.
- IMPORTANT: once the record is in content, the generator reports that `spaces/hofmann-lawson-space/locally-relatively-compact.md`
  (currently `value: unknown`, problem `dcpo-and-core-compact-main-questions`) is derived: the space is second countable
  (so Lindelof) and not paracompact, hence not locally relatively compact. Delete that value file (or replace by the derived
  value as the workflow requires) and remove the cell `{space: hofmann-lawson-space, property: locally-relatively-compact}`
  from `content/problems/dcpo-and-core-compact-main-questions.md`. Other newly derivable values may also appear.

## Files
- staging/theory/sat-J/theorems/lindelof-locally-relatively-compact-implies-strongly-paracompact.md
- lean/TopologyByExample/Wip/SatJ.lean
- notes/sat-sampling/batch-1/handbacks/J.md
