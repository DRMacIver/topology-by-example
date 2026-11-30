# Parcel F: the Franklin–Rajagopalan space with a point at infinity on the integers

Working note (Claude, 2026-11-30). Lean: `lean/TopologyByExample/Wip/FranklinRajagopalanPoint.lean`
(module `TopologyByExample.Wip.FranklinRajagopalanPoint`). It builds with no warnings, has no `sorry`,
uses only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`; checked with
`#print axioms`), and passes `lake exe runLinter` on the module. No existing file was edited.

## Definition (the note's, made precise; it held up)

FR = `FranklinRajagopalan`: ℕ (isolated) plus the indices of a tower `T i = shiftedTower i` of least
length 𝔱; `cotower i = (T i)ᶜ`. A new point ∞ (`infty`) has basic neighbourhoods
`nbhdInfty i F = {∞} ∪ (T i \ F)`, for `i` an index and `F` a finite set of naturals.

The note phrased this as `{∞} ∪ (ω \ K)` for `K` compact in FR. The two agree: a compact `K` has
bounded indices, say `≤ α`, and then only finitely many of its naturals lie outside `cotower α`
(otherwise they would accumulate at an index `≤ α`, which has the neighbourhood `downSet α`). So
`ω \ K ⊇ T α \ F`. Conversely `downSet i ∪ F` is compact and its complement in ω is `T i \ F`. Lean
uses the tower form: `towerFilter` = sets almost containing some `T i`. This is a proper filter (the
tower is almost decreasing and its members are infinite: `towerFilter.NeBot`). The topology is
`mkOfNhds`, with `𝓝 ∞ = pure ∞ ⊔ map (some ∘ nat) towerFilter` and `𝓝 ↑x = map some (𝓝 x)`.

Checks on the brief's questions:
- **Hausdorff.** ∞ and index α: `{∞} ∪ T α` and `downSet α` (naturals in `cotower α`) are disjoint.
  In fact the space is totally separated: `downSet i` is still clopen (closed because
  `{∞} ∪ T i` misses it), and so are the singletons of naturals.
- **Neighbourhoods of ∞ against the indices.** Every neighbourhood of ∞ meets every neighbourhood of
  the index set: for `β > α`, each neighbourhood of `β` contains infinitely many naturals of
  `cotower β \ cotower α ⊆ T α`.
- **Countable compactness.** The direction used is: Z = (image of FR) ∪ {∞}. FR is sequentially
  compact, its image under the continuous inclusion is sequentially compact, and so is a union with a
  point. FR is an *open* (dense) subspace, not closed, so the closed-subspace transfer is not what is
  used.
- **Not regular.** The index set is still closed in Z (its complement `{∞} ∪ ω` is open), and ∞ is
  in the closure of every neighbourhood of it.
- **Separable.** ω is dense: each `T i \ F` is nonempty.
- **First countable: false, in ZFC.** Not independent, unlike FR. Consistent with ★ (first
  countable + countably compact + Hausdorff ⇒ regular).

## Declarations (namespace `TopologyByExample`)

| declaration | plain statement | backs |
|---|---|---|
| `t25Space_of_totallySeparatedSpace` | a totally separated space is Urysohn | general lemma (not found in Mathlib), gives T2½ |
| `FranklinRajagopalan.towerFilter`, `mem_towerFilter`, `hasBasis_towerFilter`, `instNeBot…`, `infinite_of_mem_towerFilter` | the filter of sets almost containing a tower member; basis `T i \ F`; proper; members infinite | the definition |
| `FranklinRajagopalanPoint` (type `Option FranklinRajagopalan`), `infty`, `some` (coercion), `rec`, `some_injective`, `some_inj`, `some_ne_infty`, `infty_ne_some`, `range_some` | the points | |
| `FranklinRajagopalanPoint.nhdsFilter`, `instTopologicalSpace`, `nhds_eq_nhdsFilter`, `nhds_some`, `nhds_infty`, `nhds_some_nat` | the neighbourhood filters; naturals isolated | API |
| `nbhdInfty`, `infty_mem_nbhdInfty`, `some_nat_mem_nbhdInfty`, `some_index_notMem_nbhdInfty`, `hasBasis_nhds_infty`, `nbhdInfty_mem_nhds` | basic neighbourhoods `{∞} ∪ (T i \ F)` of ∞ form a basis | API |
| `isOpenEmbedding_some`, `continuous_some`, `isOpen_image_some` | FR is an open subspace | page interest |
| `isClosed_image_some` | a closed set of FR whose naturals lie almost inside some `cotower i` stays closed | clopens |
| `isClopen_image_basic`, `isClopen_image_downSet`, `isClopen_singleton_some_nat` | basic sets, `downSet i`, singletons of naturals are clopen | separation |
| `exists_isClopen_mem_notMem`, `instTotallySeparatedSpace`, `instT2Space`, `instT25Space` | totally separated, Hausdorff, Urysohn | **T2½ (asserted)** ⇒ T2, T1, T0 |
| `exists_nat_mem_nbhdInfty`, `dense_range_some_nat`, `denseRange_some`, `instSeparableSpace` | ω dense; FR dense; separable | **separable (asserted)** |
| `instSeqCompactSpace`, `instCountablyCompactSpace` | sequentially compact, countably compact | **sc (asserted)** ⇒ cc |
| `isClosed_range_some_index`, `not_compactSpace` | the indices are closed and not compact; Z not compact | **¬compact (asserted)** |
| `exists_forall_some_index_mem_closure` | the closure of every neighbourhood of ∞ contains a final segment of the indices | page interest; regularity |
| `not_disjoint_nhds_infty_nhdsSet_range_index` | ∞ and the closed index set have no disjoint neighbourhoods | page interest |
| `not_regularSpace` | not regular | **¬regular (asserted)** |
| `not_firstCountableTopology` | not first countable (ZFC) | **¬FC (asserted; also derivable from ★ once it lands)** |
| `not_weaklyLocallyCompactSpace` | not WLC (via Mathlib: T2 + WLC ⇒ regular) | derivable (`t2-weakly-locally-compact-implies-regular`) |
| `not_exists_isCompact_mem_nhds_infty` | ∞ has no compact neighbourhood | page interest |
| `not_normalSpace`, `not_completelyRegularSpace`, `not_completelyNormalSpace`, `not_perfectlyNormalSpace`, `not_metrizableSpace`, `not_lindelofSpace`, `not_sigmaCompactSpace`, `not_secondCountableTopology` | one-line consequences | all derivable by existing theorems; provided for convenience |

## The row on the nineteen

`grid-19.csv` order FC SC sep Lin met T2 cpt σc cc sc WLC | T0 T1 T2½ reg CR nor CN PN.
Expected `0010010011011100000`: **confirmed, no corrections**.

| property | value | how |
|---|---|---|
| first countable | 0 | asserted (`not_firstCountableTopology`); also follows from ★ + T2 + cc + ¬reg |
| second countable | 0 | ¬FC (`second-countable-implies-first-countable`) or ¬Lindelöf |
| separable | 1 | asserted |
| Lindelöf | 0 | cc ∧ ¬compact (`lindelof-countably-compact-implies-compact`) |
| metrizable | 0 | ¬regular (`metrizable-implies-regular`) |
| Hausdorff | 1 | T2½ (`urysohn-implies-t2`) |
| compact | 0 | asserted |
| σ-compact | 0 | ¬Lindelöf |
| countably compact | 1 | sc (`sequentially-compact-implies-countably-compact`) |
| sequentially compact | 1 | asserted |
| weakly locally compact | 0 | T2 ∧ ¬regular (`t2-weakly-locally-compact-implies-regular`) |
| T₀, T₁ | 1, 1 | T2 |
| Urysohn | 1 | asserted |
| regular | 0 | asserted |
| completely regular | 0 | ¬regular |
| normal | 0 | T1 ∧ ¬regular (`normal-r0-implies-completely-regular` chain) |
| completely normal, perfectly normal | 0, 0 | ¬normal |

Minimal asserted set: Urysohn, separable, sequentially compact, ¬compact, ¬regular, and ¬first
countable until ★ exists (then ¬FC is derived and need not be asserted).

## Open / independent

Nothing. Every value is settled in ZFC; no tower-number hypothesis is used.

## Not done

Nothing in scope. Content records (`content/spaces/franklin-rajagopalan-plus-point/`) are not
written (out of scope for this parcel). The general lemma `t25Space_of_totallySeparatedSpace` might
belong in `Theorems/Separation.lean` at integration.
