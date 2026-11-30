# Parcel: FR × FR⁺ and the plank argument

Working note by an AI agent (Claude), 2026-11-30, for the highlights study "Metrizability,
normality and compactness". Not reader-facing.

Files (both build with no warnings; `lake exe runLinter` passes on both; every declaration
below depends only on `propext`, `Classical.choice`, `Quot.sound`; no `sorry`):

- `lean/TopologyByExample/Wip/PlankNotNormal.lean` (module `TopologyByExample.Wip.PlankNotNormal`)
- `lean/TopologyByExample/Wip/FranklinRajagopalanPlank.lean`
  (module `TopologyByExample.Wip.FranklinRajagopalanPlank`)

No existing file was edited. Missing general lemmas are in these files (listed below).

## Route for non-normality

No closed copy of 𝔱 × (𝔱 + 1) and no homeomorphisms are needed. The plank argument is stated
abstractly for a graph and a horizontal line:

> Let `e : X → Y` be continuous, `Y` Hausdorff, `y ∈ Y` not in the range of `e`. Suppose that for
> every family of neighbourhoods `N x` of `y` (`x ∈ X`) there is a sequence `u` in `X`
> converging to some `z` with `e (u (n+1)) ∈ N (u n)` for all `n`. Then `X × Y` is not normal.

Proof: the graph `{(x, e x)}` is closed (Y Hausdorff), `X × {y}` is closed, they are disjoint.
Given separating open sets `U ⊇ graph`, `V ⊇ X × {y}`, let `N x` be the vertical slice of `V`
over `x`. The points `(u n, e (u (n+1)))` lie in `V` and converge to `(z, e z) ∈ U`. Contradiction.

Both instances supply the sequence the same way: each `N x` contains everything above a bound
`b x`; pick `u (n+1) > max (u n) (b (u n))`; the strictly increasing sequence converges to its
supremum (which exists because countable sets are bounded).

- For `W` a well order: `N x ∈ 𝓝 ⊤` in `WithTop W` contains `Ioi ↑b`.
- For FR: `N x ∈ 𝓝 ∞` in `OnePoint FR` contains the complement of a compact `K ⊆ FR`; `K` has
  bounded indices (the indices are a closed copy of the well order with the order topology,
  `isClosedEmbedding_index`, and compact sets of it are bounded above); strictly increasing index
  sequences converge in FR to their supremum (`exists_tendsto_of_strictMono`, existing).

The note's argument (research.md §2.4) was correct; the abstract form avoids the subspace
identification it proposed. No Fodor / pressing-down is needed, as the note said.

## Declarations

`Wip/PlankNotNormal.lean` (namespace `TopologyByExample`):

| declaration | statement |
|---|---|
| `not_normalSpace_prod_of_forall_exists_tendsto` | the abstract plank argument above |
| `exists_forall_lt_coe_mem_of_mem_nhds_top` | in `WithTop W` (W nonempty linear order, order topology), a neighbourhood of `⊤` contains all `↑j` with `j > b` for some `b` |
| `not_normalSpace_prod_withTop` | `[LinearOrder W] [OrderTopology W] [WellFoundedLT W] [NoMaxOrder W] [Nonempty W]`, `(∀ s : Set W, s.Countable → BddAbove s)` ⊢ `¬NormalSpace (W × WithTop W)` (Mathlib's order topology on `WithTop W`) |
| `OmegaOne.not_normalSpace_prod_withTop` | `¬NormalSpace (OmegaOne × WithTop OmegaOne)`, i.e. ω₁ × (ω₁ + 1) is not normal |

Naming correction: ω₁ × (ω₁ + 1) is **not** the Tychonoff plank. The Tychonoff plank (book #86)
is (ω₁ + 1) × (ω + 1), compact and normal; the *deleted* plank (#87) removes the corner and is
non-normal by a different argument (the two edges ω₁ × {ω} and {ω₁} × ω). ω₁ × (ω₁ + 1) is
π-Base S000218. The deleted plank is not covered by the lemma here.

`Wip/FranklinRajagopalanPlank.lean`. General (namespace `TopologyByExample`):

| declaration | statement | backs |
|---|---|---|
| `seqCompactSpace_onePoint` (instance) | `[SeqCompactSpace X] : SeqCompactSpace (OnePoint X)` | FR⁺ sc; a new one-point transfer (sc) |
| `IsSeqCompact.prod` | `IsSeqCompact s → IsSeqCompact t → IsSeqCompact (s ×ˢ t)` | |
| `instSeqCompactSpaceProd` (instance) | `SeqCompactSpace X → SeqCompactSpace Y → SeqCompactSpace (X × Y)` | product transfer for sc (absent from Mathlib and content); cc follows by Mathlib's sc ⇒ cc |
| `sigmaCompactSpace_of_isCountablyGenerated_nhds_infty` | `[T1Space X] [(𝓝 (∞ : OnePoint X)).IsCountablyGenerated] : SigmaCompactSpace X` | FR⁺ not FC |

FR-specific (namespace `TopologyByExample.FranklinRajagopalan`):

| declaration | statement |
|---|---|
| `exists_forall_le_of_isCompact` | compact `K ⊆ FR` ⇒ `∃ α, ∀ j, index j ∈ K → j ≤ α` |
| `not_sigmaCompactSpace` | FR is not σ-compact (σ-compact ⇒ Lindelöf; Lindelöf + cc ⇒ compact) |
| `not_firstCountableTopology_onePoint` | `OnePoint FR` is not first countable (ZFC) |
| (`example`s) | `OnePoint FR` is compact, T2, separable, sequentially compact |
| `not_normalSpace_prod_onePoint` | `¬NormalSpace (FR × OnePoint FR)` |
| `t2Space_prod_onePoint`, `t25Space_prod_onePoint`, `completelyRegularSpace_prod_onePoint`, `separableSpace_prod_onePoint`, `seqCompactSpace_prod_onePoint`, `countablyCompactSpace_prod_onePoint`, `weaklyLocallyCompactSpace_prod_onePoint` | the positive values of the product |
| `not_compactSpace_prod_onePoint`, `not_lindelofSpace_prod_onePoint`, `not_sigmaCompactSpace_prod_onePoint`, `not_firstCountableTopology_prod_onePoint`, `not_secondCountableTopology_prod_onePoint`, `not_metrizableSpace_prod_onePoint`, `not_completelyNormalSpace_prod_onePoint`, `not_perfectlyNormalSpace_prod_onePoint` | the negative values |

## The row of FR × FR⁺ on the nineteen properties

Order FC SC sep Lin met T2 cpt σc cc sc WLC | T0 T1 T2½ reg CR nor CN PN.

**Result: `00100100111 | 11111000`, exactly `grid-19.csv`'s expected row. All values hold in ZFC;
nothing is independent or open.**

| property | value | how |
|---|---|---|
| first countable | 0 (ZFC) | factor `OnePoint FR` is not FC, whatever 𝔱 (a countable base at ∞ would make FR σ-compact); `not_firstCountableTopology_prod_onePoint`. The brief's question: not independent. |
| second countable | 0 | ⇒ FC; `not_secondCountableTopology_prod_onePoint` |
| separable | 1 | product of separable (FR⁺ separable: existing one-point transfer); `separableSpace_prod_onePoint` |
| Lindelöf | 0 | cc + Lindelöf ⇒ compact (Mathlib); `not_lindelofSpace_prod_onePoint` |
| metrizable | 0 | ⇒ normal; `not_metrizableSpace_prod_onePoint` |
| Hausdorff | 1 | product of T2 (FR⁺ T2: FR T2 + WLC) |
| compact | 0 | FR not compact (`compactSpace_prod_iff`) |
| σ-compact | 0 | ⇒ Lindelöf |
| countably compact | 1 | ⇐ sc (Mathlib instance) |
| sequentially compact | 1 | sc × sc (new instance) with FR⁺ sc (new one-point instance) |
| WLC | 1 | product of WLC (FR locally compact, FR⁺ compact) |
| T0, T1 | 1 | ⇐ T2 |
| T2½ | 1 | product of Urysohn (FR T2½; FR⁺ via `t25Space_onePoint`) |
| regular | 1 | ⇐ CR |
| completely regular | 1 | product of CR (FR⁺ compact T2 ⇒ normal T1 ⇒ CR) |
| normal | 0 | **the plank argument**; `not_normalSpace_prod_onePoint` |
| completely normal | 0 | ⇒ normal |
| perfectly normal | 0 | ⇒ normal |

For content: if FR⁺ is not a content space, the product's values cannot come through product
transfers, so each value is a direct Lean declaration above (the positive ones are instances;
named theorems are given for each). If FR⁺ were added later, new transfers needed would be
"product of sc spaces is sc" (`instSeqCompactSpaceProd`) and "one-point compactification of sc is
sc" (`seqCompactSpace_onePoint`); there is no existing product transfer for cc or sc in content.
FR⁺ itself: compact, T2, CR, normal, separable, sc, not FC (ZFC), CN unknown (it contains FR) —
not added as a space, per the brief.

## Open / not done

- Nothing open for this space.
- Not done (not asked): the deleted Tychonoff plank and the Tychonoff plank pages; a
  homeomorphism `OnePoint OmegaOne ≃ₜ WithTop OmegaOne` (not needed).
