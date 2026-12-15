# Hand-back, parcel T-A (hemicompact and k_omega theorems)

All six theorems (plus the normality strengthening of no. 4) are formalised, staged and checked.

## Records (staging/theory/sat-A/theorems/), each `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration (namespace `TopologyByExample.SatA`) |
|---|---|---|
| cech-complete-hemicompact-implies-weakly-locally-compact | cech-complete, hemicompact -> weakly-locally-compact | `cech_hemicompact_weaklyLocallyCompact` |
| w-space-hemicompact-implies-weakly-locally-compact | w-space, hemicompact -> weakly-locally-compact | `wSpace_hemicompact_weaklyLocallyCompact` |
| regular-k-omega-1-space-implies-hemicompact | regular, k-omega-1-space -> hemicompact | `regular_omega_hemicompact` |
| k-omega-3-space-implies-t2 | k-omega-3-space -> t2 | `omega_t2` |
| k-omega-3-space-implies-normal | k-omega-3-space -> normal | `omega_normal` |
| t2-sequential-implies-strongly-kc | t2, sequential -> strongly-kc | `t2_sequential_stronglyKC` |
| proximal-t0-implies-strongly-kc | proximal, t0 -> strongly-kc | `proximal_t0_stronglyKC` |

Lean files: `lean/TopologyByExample/Wip/SatA.lean` (1, 2, 5, 6 and the Lemma A / Lemma B machinery:
`exists_compact_nhds_of_outer_base`, `exists_outer_base_of_isGδ`) and
`lean/TopologyByExample/Wip/SatAKOmega.lean` (3, 4, normal; Tietze-based stage construction
`exists_extension_stage`, `exists_continuous_separating_of_omega`). Both build with no errors, warnings
or sorry; axioms are propext, Classical.choice, Quot.sound only.

Normality was done by a different route from the results file: a continuous separating function built
stage by stage with Tietze (instead of open sets A_n, B_n). T2 is then T1 + normal. The T1 step uses the
existing `CompactTests.omega_t1`.

## Already in the library
- `first_hemi` (first countable + hemicompact => WLC): kept; record 2 generalises it (no change made).
- `omega_hemi` (T1 k_{omega,1} => hemicompact), `omega_quotient`, `omega_t1`, `ProximalSpace.wSpace`,
  `ProximalSpace.completelyRegular`, `WSpace.frechet`, `CechCompleteSpace.isGδ_range`: used, not re-proved.
- The results file's "k_{omega,3} => T1" does have a Lean declaration (`omega_t1`) though no record page.

## Differences from the results file
- Lemma A is stated without monotone K_n (not needed). Lemma B goes through the Stone-Cech compactification
  (our CechCompleteSpace is the cover-based definition; `isGδ_range` gave the Gδ fact).
- Record 3 prose proves hemicompactness via the Kolmogorov quotient exactly as in Lemma D.
- No reference fields were added (nothing checked in a reference copy); the "Franklin-Smith Thomas"
  attribution in the results file is not used.
- Nothing false found; no extra hypotheses were needed.

## Resisted / unfinished
Nothing. The two spaces V and Q x I_2 are other parcels' work and were not touched.

## Integrator actions
- Copy the seven theorem records to `content/theorems/`, and import `TopologyByExample.Wip.SatA` and
  `...SatAKOmega` (or move their contents into a Theorems/ module). Run the generators.
- Check the content theorem-ordering/naming checks (not run here beyond the generator on a scratch copy).
- Possibly cleaner: derive `first_hemi` from `wSpace_hemicompact_weaklyLocallyCompact` later.
- The generated shard check was cut down: the full `ScratchSatA` shards were generated, and only the
  seven examples of these records (extracted into a scratch module importing both Wip files) were built;
  all succeed. Scratch files were deleted.

## Notes on CONDITIONS.md (pilot feedback)
- Missing: how to find `import all` for non-exposed definitions (e.g. `past` in PointGames is not unfoldable
  from a downstream module; I needed `import all TopologyByExample.Theorems.PointGames`). Private lemmas of
  other files (`play`) cannot be reused and had to be copied.
- Missing: the generator's rule for which hypotheses become instance binders (only properties whose Lean is
  exactly `Name X`; `KOmega b X` is explicit `(h : ...)`), which determines declaration shape; it is
  discoverable only by reading `content_lean.py`/`CLASS_EXPR_RE`.
- Missing: the Mathlib in this pin has deprecations (`continuous_subtype_val`, `continuousOn_iff_continuous_restrict`,
  `diff_eq_empty`); worth a line: "lean build shows them as warnings, use the suggested names".
- Slow/awkward: the generator writes the whole content check (hundreds of shard files, ~7000-job import
  closure); a "--only <theorem ids>" option would make the scratch step trivial. I extracted my examples
  with a small script instead. `sed -i` on macOS needs `-i ''`; use python for edits.
- Wrong: the brief's scratch recipe mentions `ScratchSat<Parcel>.lean` but the generator writes
  `ScratchSat<Parcel>/` shard directory too, which must also be deleted (and `.lake/build` artifacts).
- First `lake build` of a Wip module in a fresh worktree took ~50 s (import closure already built); fine.
