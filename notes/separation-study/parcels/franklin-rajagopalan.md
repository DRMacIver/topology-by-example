# Parcel: separation axioms for the Franklin–Rajagopalan space and its relatives

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the separation study is published (`content/slices/separation.md`); every parcel is integrated, and `Wip/` files named here have moved to their final modules. Where it differs from the repository, the repository is right.

Working note (AI agent, 2026-11-29). File: `lean/TopologyByExample/Wip/FranklinRajagopalanSeparation.lean`
(module `TopologyByExample.Wip.FranklinRajagopalanSeparation`; namespaces
`TopologyByExample.FranklinRajagopalan` and `TopologyByExample.FranklinRajagopalanPower`). It imports
`Spaces/FranklinRajagopalanPower`, `Spaces/RationalSequenceCompactification`, `Wip/SeparationOperators`
(and so `Wip/SeparationSum`, `Wip/SeparationTheorems`) and `Wip/SeparationWellOrder`. It builds with no
warnings, `lake exe runLinter TopologyByExample.Wip.FranklinRajagopalanSeparation` passes, there is no
`sorry`, and every result listed depends only on `propext`, `Classical.choice`, `Quot.sound`. No existing
file was edited.

Notation: FR = `FranklinRajagopalan`; FR^ℕ = `ℕ → FranklinRajagopalan`; K = `OnePoint RationalSequence`.

## Cell table

Declarations are in `TopologyByExample.FranklinRajagopalan` (FR, FR ⊕ K) or
`TopologyByExample.FranklinRajagopalanPower` (FR^ℕ, FR^ℕ ⊕ K) unless written in full. "inst" means
instance search finds it (the file has an `example` or named instance for each).

| property | FR | FR^ℕ | FR ⊕ K | FR^ℕ ⊕ K |
|---|---|---|---|---|
| T₀ | 1 inst (from T₂) | 1 inst | 1 inst | 1 inst |
| T₁ | 1 inst | 1 inst | 1 inst | 1 inst |
| T₂ | 1 `FranklinRajagopalan.instT2Space` (existing) | 1 inst (existing) | 1 inst | 1 inst |
| T₂½ | 1 `instT25Space` | 1 inst (pi instance of `Wip/SeparationOperators`) | 1 inst | 1 inst |
| regular | 1 `instRegularSpace` (locally compact T₂) | 1 inst (product) | 1 inst | 1 inst |
| completely regular | 1 `instCompletelyRegularSpace` | 1 inst (product) | 1 inst | 1 inst |
| normal | **1 `instNormalSpace`** | **open** (Q2) | 1 `instNormalSpaceSumOnePoint` | **open**: `normalSpace_sum_onePoint_iff` (↔ FR^ℕ normal) |
| completely normal | **open** (Q1); 0 if `𝔠 < 2^𝔱`: `not_completelyNormalSpace_of_continuum_lt` | **0 `not_completelyNormalSpace`** | 0 `not_completelyNormalSpace_sum_onePoint` | 0 `not_completelyNormalSpace_sum_onePoint` |
| perfectly normal | **0 `not_perfectlyNormalSpace`** | 0 `not_perfectlyNormalSpace` | 0 `not_perfectlyNormalSpace_sum_onePoint` | 0 `not_perfectlyNormalSpace_sum_onePoint` |

Also: `not_completelyNormalSpace_onePoint_rationalSequence` (K not CN, from
`not_completelyNormalSpace_onePoint` and `RationalSequence.not_normalSpace`); K normal by instance (compact
T₂).

## How the proofs go

- **FR normal** (van Douwen, Handbook ch. 3, Example 7.1, proof on p. 134, which gives the same route:
  of two disjoint closed sets one is compact). `exists_tendsto_of_strictMono`: a strictly increasing
  sequence of indices converges to its supremum, which is not a successor. `exists_forall_le_of_disjoint`:
  of two disjoint closed sets one has bounded indices (else pick indices alternately, increasing; the
  common limit lies in both). `isCompact_of_isClosed_of_forall_le`: a closed set with indices `≤ α` is
  compact. Only finitely many of its naturals lie outside `cotower α`: an injective sequence of them has a
  subsequence converging to an index (`exists_tendsto_nat`), which lies in the set, so is `≤ α`, so has
  the neighbourhood `downSet α`. Then `SeparatedNhds.of_isCompact_isClosed`. About 80 lines; the brief's
  sketch was right, and the remainder is finite.
- **FR not PN**: `not_perfectlyNormalSpace_of_bddAbove_of_countable` on the index with its order topology
  (`IsTower.bddAbove_of_countable`), pulled back along `isClosedEmbedding_index` with
  `IsInducing.perfectlyNormalSpace`. Three lines.
- **FR CN conditional**: `discreteTopology_range_index_succ` (successor indices are a discrete subspace,
  each having a basic neighbourhood with no other index), of cardinality `𝔱`; then
  `two_pow_mk_le_continuum_of_completelyNormalSpace`. Gives `two_pow_towerNumber_le_continuum` (CN ⇒
  `2^𝔱 ≤ 𝔠`), `not_completelyNormalSpace_of_continuum_lt`, `…_of_towerNumber_eq_continuum` (`𝔱 = 𝔠`,
  e.g. under MA) and `…_of_continuum_eq_aleph_one` (CH).
- **FR^ℕ not CN**: Katětov's argument in coordinates 0, 1 (modelled on `OmegaOnePower.not_completelyNormalSpace`):
  first coordinate an index, second coordinate a sequence of naturals `u n → w = index i`. `s`: first
  coordinate a successor index, second `w`; `t`: first coordinate a non-successor index, second `≠ w`.
  "Isolated in ω₁" is replaced by "successor index" (`eq_succ_of_index_mem_basic`), and "a closed set of
  isolated points is bounded" by `exists_tendsto_of_forall_exists_gt` (an unbounded set contains an
  increasing sequence converging to a non-successor). FR^ℕ not PN then by
  `perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat`.
- Sums: `…_sum_iff` from `Wip/SeparationSum`.

## Open questions

### Q1. Is the Franklin–Rajagopalan space completely normal?

Statement: is `CompletelyNormalSpace FranklinRajagopalan` (for the tower of least length used in the file)
provable, refutable, or independent?

Known (Lean): if FR is CN then `2^𝔱 ≤ 𝔠`. So it fails under CH, under `𝔱 = 𝔠` (MA, PFA), and whenever
`2^ℵ₁ > 𝔠` (as `ℵ₁ ≤ 𝔱`). FR itself is normal, so the question is only about hereditary normality.

Reduction (on paper, not in Lean): the open subspace `ω ∪ {successor indices}` is exactly the Mrówka–Isbell
space Ψ(𝒜) of the almost disjoint family `𝒜 = {D_k}`, `D_k = cotower (succ k) \ cotower k` (they are
pairwise almost disjoint: `D_k ⊆ cotower (succ k) ⊆* cotower k'` for `k < k'`, which misses `D_k'`), and
any two sets of successor indices partitioning a set of successors are separated in FR. So CN requires every
partition of 𝒜 to be separated by a subset of ω (Ψ(𝒜) normal), i.e. 𝒜 contains no Luzin-type inseparable
pair of subfamilies. For CN one also needs the separated pairs involving limit indices.

What remains: models with `2^𝔱 = 𝔠`, e.g. `𝔱 = ℵ₁ < 𝔠 = 2^ℵ₁` (Cohen model). There a ZFC counterexample
would need, for *every* minimal tower, two inseparable subfamilies of 𝒜 (or another non-normal subspace).
No pressing-down argument was found: the neighbourhoods of successors carry no regressive ordinal
parameter, only a finite set of naturals. A consistency proof of CN would need a model where some (or
every) minimal tower's successor family has normal Ψ-space with `𝔱 = ℵ₁`; MA_ℵ₁-type separation forcing
would also tend to raise `𝔱`. I believe this question is close to Nyikos's work on hereditarily normal,
locally compact, separable (Franklin–Rajagopalan-type) spaces, and may be settled there, but I did not
find or check a reference. Not settled; the owner may record it as an open problem with the conditional
result.

### Q2. Is the countable power FR^ℕ normal?

Known: FR^ℕ is regular, completely regular, countably and sequentially compact, not CN, not PN. FR is normal.
By Zenor–Nagami (countable product with all finite subproducts normal is normal iff countably paracompact;
countably compact spaces are) FR^ℕ is normal iff every finite power FRⁿ is (literature, not checked in
Lean). So already FR × FR is the question.

Attempt: the ω₁^ℕ route (map into `(OnePoint FR)^ℕ`, pick points alternately from `A` and `B` approaching a
common point `p` of the closures, with bounds `δ₀ < δ₁ < ⋯`). Index coordinates near ∞ are handled
as for ω₁ (sandwiched between `δ_n` and `δ_{n+1}`, they converge to `s = sup δ_n`). Natural-number
coordinates near ∞ are the obstacle: one can force them out of each `downSet δ_m` and distinct, so every
limit point of them is an index `≥ s`, but nothing forces them into `cotower s` (only into `cotower
δ_{n+1}`, which is `⊆* cotower s` with an exception set depending on `s`, unknown at stage `n`). So the
`A`-terms and `B`-terms may converge to different indices above `s`, and a tower can genuinely have
`cotower s` miss a set meeting each `cotower δ_{n+1} \ cotower δ_n` once. Sequential compactness gives
convergent subsequences but not a common limit. No counterexample found either. Not settled; I did not find
it in the literature.

Consequence: FR^ℕ ⊕ K normal ↔ FR^ℕ normal (`normalSpace_sum_onePoint_iff`), so that cell is open with it.
