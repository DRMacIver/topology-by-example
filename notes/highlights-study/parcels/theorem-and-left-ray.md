# Parcels B and C: the new theorem and the left ray on ω₁

Working note by an AI agent (Claude), 2026-11-30. Lean only, in the holding directory:

- `lean/TopologyByExample/Wip/CountablyCompactRegular.lean` (module `TopologyByExample.Wip.CountablyCompactRegular`)
- `lean/TopologyByExample/Wip/LeftRay.lean` (module `TopologyByExample.Wip.LeftRay`)

Both build with no warnings (`lake build TopologyByExample.Wip.<Name>`), pass
`lake exe runLinter TopologyByExample.Wip.<Name>`, have no `sorry`, and every main result depends only
on `propext`, `Classical.choice`, `Quot.sound` (`#print axioms`). Nothing else in the repository was
edited.

## 1. The theorem ★ (`CountablyCompactRegular.lean`)

| declaration | statement | backs |
|---|---|---|
| `IsCountablyCompact.disjoint_nhdsSet_nhds_of_forall_disjoint` | if `𝓝 x` is countably generated, `K` is countably compact and `x` has disjoint neighbourhoods from every point of `K`, then `Disjoint (𝓝ˢ K) (𝓝 x)` | general form (a possible `general` theorem page, or cited in the proof) |
| `IsCountablyCompact.disjoint_nhdsSet_nhds` | the same in a `T2Space`, with hypothesis `x ∉ K` | intermediate |
| `TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace` | `[FirstCountableTopology X] [CountablyCompactSpace X] [T2Space X] : RegularSpace X` | the implication page ★ `first-countable-t2-countably-compact-implies-regular` (clause #18) |

Generality, as found:

- Only the separation of `x` from the points of `K` is used, never regularity; Hausdorffness enters
  only as "`x` and each `y ∈ K` have disjoint neighbourhoods". That hypothesis already forces `x ∉ K`,
  so the general form has no `x ∉ K` argument.
- First countability is needed at `x` only (`[(𝓝 x).IsCountablyGenerated]`).
- `K` need not be closed. It is applied to closed sets, which are countably compact in a countably
  compact space (Mathlib `IsClosed.isCountablyCompact`).
- The conclusion is the full "disjoint neighbourhoods" form, not just "a neighbourhood with closure
  missing `K`": if `closure U` misses `K`, then `(closure U)ᶜ` is an open set around `K` disjoint
  from `U`.
- The corollary is a `theorem`, not an instance, so that instance search for `RegularSpace` does not
  start on it.

## 2. The left ray on ω₁ (`LeftRay.lean`)

### Definition and the Mathlib type

- Mathlib's `WithLowerSet α` (`Mathlib/Topology/Order/UpperLowerSetTopology.lean`) is a type synonym
  whose topology `Topology.lowerSet α` has as open sets exactly the lower sets (`IsOpen := IsLowerSet`).
- On ω₁ the lower sets are exactly the initial segments `[0, α)` for `α ≤ ω₁`: `∅ = [0, 0)`, the whole
  space `= [0, ω₁)`, and `Iio a` for countable `a`. A proper lower set is `Iio (min of its complement)`.
  This is π-Base S000217's definition: its description lists X, ∅, the `[0, α] = [0, α + 1)` and the
  `[0, α)` with α limit, which are all the `Iio a`. It is also the task's definition. **They agree.**
- `WithLowerSet α` carries only the *preorder* of `α`, not the linear order, so general results needing
  a partial or linear order would not fire on it. So the space is
  `def TopologyByExample.LeftRay : Type := WithLowerSet OmegaOne`, with `OmegaOne`'s `LinearOrder`,
  `OrderBot`, `WellFoundedLT` and `NoMaxOrder` and `WithLowerSet OmegaOne`'s topology registered on it.
  `Topology.IsLowerSet LeftRay` then holds by `rfl`.
- `LeftRay.homeomorphWithLowerSet : LeftRay ≃ₜ WithLowerSet OmegaOne` is the identity, and
  `LeftRay.orderIsoOmegaOne : LeftRay ≃o OmegaOne` too.
- For the content record: `lean: {type: TopologyByExample.LeftRay, module: TopologyByExample.Spaces.LeftRay}`
  (final module name to be chosen at integration), cross-id `pi-base: S000217`. It is not in the book.

### General results (namespace `Topology.IsLowerSet`, for any preorder with the lower set topology)

| declaration | statement |
|---|---|
| `tendsto_nhds_iff` | `Tendsto f l (𝓝 a) ↔ ∀ᶠ b in l, f b ≤ a` |
| `lindelofSpace_iff` | Lindelöf ↔ there is a countable cofinal subset |
| `compactSpace_iff` | compact ↔ there is a finite cofinal subset |
| `seqCompactSpace_of_bddAbove` | every sequence bounded above ⇒ sequentially compact (it converges to any upper bound) |
| `not_t1Space_of_lt` | `a < b` ⇒ not T₁ |
| `inter_nonempty_of_isClosed` | upward directed: two nonempty closed sets meet |
| `normalSpace` (instance) | upward directed ⇒ normal |
| `irreducibleSpace` (instance) | nonempty, downward directed ⇒ irreducible (two nonempty open sets meet) |
| `dense_of_isOpen` | with `⊥`: every nonempty open set is dense |
| `separableSpace` (instance) | with `⊥`: separable (`{⊥}` is dense) |
| `t0Space` (instance) | partial order ⇒ T₀ |
| `completelyNormalSpace` (instance) | linear order ⇒ completely normal |

Mathlib already supplies, for any `Topology.IsLowerSet α`: `AlexandrovDiscrete`, hence
`FirstCountableTopology` and `LocallyCompactSpace` (so `WeaklyLocallyCompactSpace`);
`closure_singleton : closure {a} = Ici a`; `specializes_iff_le : a ⤳ b ↔ a ≤ b`;
`nhds_eq_principal_Iic`.

### Declarations on `TopologyByExample.LeftRay`

Asserted values (the minimal set: every other cell follows by existing content theorems):

| declaration | statement | backs |
|---|---|---|
| `instT0Space` | T₀ | value `t0: true` (`lean: instance`) |
| `not_t1Space` | not T₁ (`0 < 1`, and `0` specializes to every point) | value `t1: false` |
| `instCompletelyNormalSpace` | completely normal | value `completely-normal: true` (`lean: instance`) |
| `instFirstCountableTopology` | first countable (`[0, a]` is the least neighbourhood) | value `first-countable: true` |
| `instSeparableSpace` | separable (`{0}` dense) | value `separable: true` |
| `not_lindelofSpace` | not Lindelöf (countable sets are bounded; no maximum) | value `lindelof: false` |
| `instSeqCompactSpace` | sequentially compact (every sequence converges to an upper bound) | value `sequentially-compact: true` |
| `instWeaklyLocallyCompactSpace` | weakly locally compact (`[0, a]` compact neighbourhood) | value `weakly-locally-compact: true` |

Derived, recorded for convenience (pages should derive them, not assert them):
`instNormalSpace`, `instCountablyCompactSpace`, `not_compactSpace`, `not_t2Space`, `not_regularSpace`,
`not_perfectlyNormalSpace`.

Further results (possible `results/` pages or facts):

| declaration | statement |
|---|---|
| `isOpen_iff` | `IsOpen s ↔ s = univ ∨ ∃ a, s = Iio a` (π-Base's definition) |
| `closure_singleton` | `closure {a} = Ici a`: the closure of a point is a final segment |
| `specializes_iff` | `a ⤳ b ↔ a ≤ b` |
| `instIrreducibleSpace` | hyperconnected: any two nonempty open sets meet |
| `dense_of_isOpen` | every nonempty open set is dense |
| `bddAbove_of_countable` | countable sets are bounded above |
| `tendsto_nhds_iff` | `f → a` iff eventually `f ≤ a` |

### The row on the nineteen

Order FC SC sep Lin met T2 cpt σc cc sc WLC | T0 T1 T2½ reg CR nor CN PN.

**Row: `10100000111 | 10000110`, equal to `grid-19.csv`'s expected row. No correction.**

| property | value | how |
|---|---|---|
| first countable | true | asserted (`instFirstCountableTopology`) |
| second countable | false | ¬Lindelöf, `second-countable-implies-lindelof` |
| separable | true | asserted (`instSeparableSpace`) |
| Lindelöf | false | asserted (`not_lindelofSpace`) |
| metrizable | false | ¬T2, `metrizable-implies-t2` |
| Hausdorff | false | ¬T1, `t2-implies-t1` |
| compact | false | ¬Lindelöf, `compact-implies-sigma-compact` + `sigma-compact-implies-lindelof` |
| σ-compact | false | ¬Lindelöf, `sigma-compact-implies-lindelof` |
| countably compact | true | sc, `sequentially-compact-implies-countably-compact` |
| sequentially compact | true | asserted (`instSeqCompactSpace`) |
| weakly locally compact | true | asserted (`instWeaklyLocallyCompactSpace`) |
| T₀ | true | asserted (`instT0Space`) |
| T₁ | false | asserted (`not_t1Space`) |
| Urysohn | false | ¬T2, `urysohn-implies-t2` |
| regular | false | T₀ and ¬Urysohn, `t0-regular-implies-urysohn` |
| completely regular | false | ¬regular, `completely-regular-implies-regular` |
| normal | true | CN, `completely-normal-implies-normal` |
| completely normal | true | asserted (`instCompletelyNormalSpace`) |
| perfectly normal | false | normal and ¬CR give ¬R₀ (`normal-r0-implies-completely-regular`), then `perfectly-normal-implies-r0`, as for Sierpiński space |

Checks of the subtle cells:

- **Normal**: closed sets are final segments, and two nonempty ones meet, so of two disjoint closed sets
  one is empty.
- **Completely normal**: if `a ∈ A` and `b ∈ B` with `a ≤ b`, then `b ∈ closure A ∩ B`. So two separated
  sets cannot both be nonempty. This holds hereditarily, as it must.
- **Not regular**: `0` and the closed set `[1, ω₁)` have no disjoint neighbourhoods. The only open
  set containing a nonempty closed set is the whole space.
- **Not perfectly normal**: `[1, ω₁)` is closed and not a G_δ, by the same remark. In Lean it is proved
  instead through T₀ and ¬T₁ (`t1Space_of_t0Space_of_perfectlyNormalSpace`).
- **Weakly locally compact**: `[0, a]` is compact, since the member of a cover containing `a` contains
  it.
- **Not Lindelöf, not σ-compact**: a cover by the `[0, a]` with a countable subcover would give a
  countable cofinal set.
- **Countably compact**: every countable open cover contains the whole space.
- **Sequentially compact**: every sequence converges.

π-Base asserts few traits of S000217 (T₀, …). As the research note says, its missing cc and sc are
fills, not differences.

## Not done

- No content records: theorem page ★, space page and values, cross-ids. That is parcel A and the
  integration.
- Not moved out of `Wip/`.
- The general lower set results might deserve their own file at integration, e.g.
  `Theorems/LowerSetTopology.lean`. They are written so they can be split off unchanged.
