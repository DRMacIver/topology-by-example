# Hand-back, parcel T-G (G_delta-diagonal, spread and network theorems)

All five results of the parcel are formalised and staged, plus one more general record (Chaber's compactness
theorem itself). No result was false and no extra hypothesis was needed.

## Records (staging/theory/sat-G/theorems/), each `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration (namespace `TopologyByExample.SatG`) |
|---|---|---|
| countably-compact-gdelta-diagonal-implies-compact | countably-compact, gdelta-diagonal -> compact | `compact_of_countablyCompact_gdelta_diagonal` |
| gdelta-diagonal-t2-implies-strongly-kc | gdelta-diagonal, t2 -> strongly-kc | `stronglyKC_of_gdelta_diagonal` |
| gdelta-diagonal-k2-space-implies-sequential | gdelta-diagonal, k2-space -> sequential | `sequentialSpace_of_compactlyGenerated_gdelta_diagonal` |
| countable-spread-sigma-locally-finite-network-implies-hereditarily-separable | countable-spread, sigma-locally-finite-network -> hereditarily-separable | `countableSpread_sigmaLocallyFiniteNetwork_hereditarilySeparable` |
| countable-spread-locally-countable-implies-hereditarily-separable | countable-spread, locally-countable -> hereditarily-separable | `countableSpread_locallyCountable_hereditarilySeparable` |
| ccc-hereditarily-paracompact-implies-countable-spread | countable-chain-condition, hereditarily-paracompact -> countable-spread | `ccc_hereditarilyParacompact_countableSpread` |

Record 1 is not in the triage (it lists only the strongly-KC corollary): it is the stronger statement the
corollary rests on and is the natural general result. Record 2 is derived from it.

Lean files: `lean/TopologyByExample/Wip/SatG.lean` (records 4, 5, 6: free-set lemmas, locally finite
families in countable-spread / ccc spaces) and `lean/TopologyByExample/Wip/SatGChaber.lean` (records 1, 2, 3).
Both build with no errors, warnings or sorry.

## Already in the library
`CountableNetwork.hereditarilySeparable`, `CountableSpread.countable_index`, `ccc_of_isOpenEmbedding`,
`OmegaOne` (countable ordinals, with `bddAbove_of_countable`), Mathlib's `CompactlyGeneratedSpace.isClosed'`,
`precise_refinement`, Urysohn's lemma. Nothing equivalent to the six statements existed.

## Differences from the results file (proofs, not statements)
- Chaber (1): the file's Claim B needs a case split on whether `st(Y_n, G_n)` is in the family, with a closed
  remainder `F`. The Lean proof does not need it: a maximal `G_n`-separated subset of `Y_n` is finite by
  countable compactness of the whole space, and covers `Y_n` by stars (stars are symmetric). It is then proved
  for an abstract family of stars (`compact_of_stars`) and instantiated. The prose follows the Lean proof.
- k2 (3): no pseudometric, quotient or `K_d` is built. Urysohn functions `e_n : K x K -> [0,1]` (zero on the
  diagonal, one off `E_n`) are used directly; only `e_n(a,b)=0 for all n => f a = f b`, continuity, and
  `e_n(t,t)=0` are needed. Sequential closedness is tested on `f^{-1}(A)` by a cluster-point argument.
- Network (4): the file uses the Delta-system lemma. Lean uses a free-set theorem for finite set mappings on an
  uncountable set proved by a maximal partial colouring with `n+1` colours (no Delta-system lemma).
- Locally countable (7): follows the file with the repair suggested by the check, in the form of a free set for
  a forward-pointing countable set mapping on `omega_1` (Zorn on free sets; countable sets are bounded).
- ccc (6): as in the file; only paracompactness of open subspaces is used (the Lean statement still assumes the
  class `HereditarilyParacompactSpace` since that is the recorded property).
- The "each listed third forces T2 given T1" side claims were not formalised or checked in Lean here: they are
  not in the record list for index 3. The integrator should check that the deduction engine can chain each
  third (tychonoff-space, completely-regular, normal, collectionwise-normal, completely-normal, fully-normal,
  cech-complete, dieudonne-complete, weakly-infinite-dimensional, k-omega-3-space) with gdelta-diagonal (via
  recorded gdelta-diagonal -> gdelta-points -> t1) to t2; where a link is missing it is a separate small
  implication (not in my parcel's list).
- No `references` fields: nothing was checked in a reference copy. The Vural/Chaber attribution of the results
  file is not used.

## Resisted / unfinished
Nothing.

## Integrator actions
- Copy the six theorem records to `content/theorems/`, and import `TopologyByExample.Wip.SatG` and
  `TopologyByExample.Wip.SatGChaber` (or move their contents into `Theorems/`). Run the generators.
- Record 1 (`countably-compact-gdelta-diagonal-implies-compact`) is extra to the triage list.
- `exists_free_of_finite` (finite set mappings on an uncountable set have uncountable free sets) and
  `countable_of_locallyFinite` / `countable_of_locallyFinite_of_ccc` are reusable general lemmas in `SatG`.

## Files created
- lean/TopologyByExample/Wip/SatG.lean, lean/TopologyByExample/Wip/SatGChaber.lean
- staging/theory/sat-G/theorems/*.md (six records)
- notes/sat-sampling/batch-1/handbacks/G.md (this file)
