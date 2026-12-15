# Hand-back, parcel T-N (theorems of R2-N-tightness-networks)

All seven ledger items are formalised; five records are staged (items 9 and 16 are corollaries by recorded
implications and need no record). `lean/TopologyByExample/Wip/SatN.lean` builds with no errors, warnings or
sorry (namespace `TopologyByExample.SatN`).

## Records (staging/theory/sat-N/theorems/), each `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration | ledger items |
|---|---|---|---|
| hereditarily-lindelof-no-nontrivial-convergent-sequence-implies-anticompact | ~has-nontrivial-convergent-sequence, hereditarily-lindelof -> anticompact | `anticompactSpace_of_hereditarilyLindelofSpace` | 4 |
| sigma-locally-finite-network-no-nontrivial-convergent-sequence-implies-anticompact | ~has-nontrivial-convergent-sequence, sigma-locally-finite-network -> anticompact | `anticompactSpace_of_sigmaLocallyFiniteNetwork` | 5, 16 |
| locally-countable-no-nontrivial-convergent-sequence-implies-anticompact | ~has-nontrivial-convergent-sequence, locally-countable -> anticompact | `anticompactSpace_of_locallyCountableSpace` | 6 |
| locally-countable-paracompact-implies-sigma-locally-finite-network | locally-countable, paracompact -> sigma-locally-finite-network | `sigmaLocallyFiniteNetwork_of_paracompactSpace` | 8, 9 |
| locally-countable-countable-spread-implies-cardinality-at-most-c | countable-spread, locally-countable -> cardinality-at-most-c | `mk_le_continuum_of_countableSpread` | 14 |

- Item 9 follows from item 8 and the recorded `strongly-paracompact-implies-paracompact`.
- Item 16 follows from item 5 and the recorded `anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network`
  (`SigmaLocallyFiniteKNetwork.of_anticompact`).
- Supporting generality in SatN.lean: `anticompactSpace_of_compact_hereditarilyLindelof` (no nontrivial convergent
  sequence, compact subspaces hereditarily Lindelof), the `Thinning` property and its lemmas (a copy of the
  sequentially discrete proof, with sequential discreteness replaced by the thinning property, since the
  existing lemmas require `SequentiallyDiscreteSpace`, which needs T1), and `mk_le_aleph_one_of_countableSpread`
  (the sharper bound at most aleph_1).

## Already in the library
`SigmaLocallyFiniteNetwork.of_isInducing`, `.countable_of_lindelof`, `CountableNetwork.hereditarilyLindelof`,
`CountableSpread.countable_index`, `ParacompactSpace` `precise_refinement` (Mathlib) were used. The existing
`SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace` is not reusable directly (requires
sequential discreteness), hence the copy.

## Differences from the results file
- Item 14: the proof is the same combinatorics but organised without an enumeration of omega_2: a well-order of X
  and a greedy set T (x in T iff no earlier member of T has x in its neighbourhood) shows |T| > aleph_1 if
  |X| > aleph_1; then a greedy colouring of X by aleph_1 colours with respect to the countable sets V_y cap T gives
  an uncountable colour class in T, which is discrete. No regularity of aleph_2 is needed.
- Nothing false found; no extra hypotheses needed. No references were added (nothing consulted in a reference copy).

## Integrator
Nothing in shared files. Promote the five records to `content/theorems/`; when promoted, move or rename the Lean
declarations out of `Wip` as usual (the `lean:` fields point at `TopologyByExample.SatN.*`). Records 2 and 3 may
make some existing derived values redundant; run the usual checks.

## Files
- `lean/TopologyByExample/Wip/SatN.lean`
- `staging/theory/sat-N/theorems/` (five files above)
- this file

This hand-back was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
