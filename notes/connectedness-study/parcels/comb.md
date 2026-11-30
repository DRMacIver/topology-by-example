# Parcel: the comb space (connectedness study, base row 7)

Working note by an AI agent (Claude), 2026-11-30. Lean: `lean/TopologyByExample/Wip/CombSpace.lean`
(module `TopologyByExample.Wip.CombSpace`, 373 lines). Builds with no errors or warnings
(`lake build TopologyByExample.Wip.CombSpace`), `lake exe runLinter TopologyByExample.Wip.CombSpace`
passes, no `sorry`, every result uses only `propext`, `Classical.choice`, `Quot.sound`. It imports
Mathlib only (no `Wip/Connectedness*` file).

## Definition

- `CombSpace.teeth : Set ℝ := insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1))`.
- `CombSpace.combOf T := Icc 0 1 ×ˢ {0} ∪ T ×ˢ Icc 0 1` (a comb with teeth over any `T`).
- `CombSpace.comb := combOf teeth : Set (ℝ × ℝ)`.
- `abbrev TopologyByExample.CombSpace : Type := CombSpace.comb` (subtype of `ℝ × ℝ`, so it inherits
  the metric space structure and all instances).

## Row (C PC LC LPC TD TS ZD | the 19)

Matches `new-spaces.csv` (`1100000`, all 19 true); no correction to the note.

| property | value | how |
|---|---|---|
| connected | 1 | `preconnectedSpace` / `connectedSpace` (from path connected; derived by PC ⇒ C) |
| path connected | 1 | **asserted**: `joined` (∀ x y, Joined x y) |
| locally connected | 0 | **asserted**: `not_locallyConnectedSpace` |
| locally path connected | 0 | derived: LPC ⇒ LC (clause 2); Lean `not_locallyPathConnectedSpace` |
| totally disconnected | 0 | derived: C ∧ TD ⇒ LC (clause 9) with ¬LC; Lean `not_totallyDisconnectedSpace` (direct: connected + nontrivial) |
| totally separated | 0 | derived: TS ⇒ TD; Lean `not_totallySeparatedSpace` |
| zero-dimensional | 0 | derived: ZD ∧ T₀ ⇒ TS (clause 11), T₀ from metrizable; Lean `not_zeroDimensionalSpace` |
| compact | 1 | **asserted**: `instCompactSpace` |
| metrizable | 1 | **asserted**: `metrizableSpace` (subtype of a metric space) |
| the other 17 | 1 | derived from compact + metrizable by the existing content theorems |

So the facts to assert are exactly: **compact, metrizable, path connected, not locally connected**.

Check of the 19 (scratch file, not in the module): with `CombSpace` imported, `inferInstance` finds
T₀, T₁, T₂, `T25Space`, regular, completely regular, normal, completely normal, first countable, second
countable, separable, Lindelöf, metrizable, σ-compact, countably compact, sequentially compact,
weakly locally compact. Only `PerfectlyNormalSpace` is not found by instance search; it comes from the
content theorem `metrizable-implies-perfectly-normal`. Content route: compact ⇒ σ-compact ⇒ Lindelöf;
Lindelöf ∧ metrizable ⇒ separable ⇒ second countable; compact ⇒ countably compact, WLC; metrizable ⇒
first countable ⇒ Fréchet–Urysohn ⇒ sequential, with countably compact ⇒ sequentially compact;
metrizable ⇒ perfectly normal ⇒ completely normal ⇒ normal, etc.

## Routes

- **Closed / compact**: `teeth` is a convergent sequence with its limit
  (`Tendsto.isCompact_insert_range` with `tendsto_one_div_add_atTop_nhds_zero_nat`), so compact; the comb
  is a union of two products of compact sets; closed as a compact subset of a Hausdorff space.
- **Path connected**: `isPathConnected_combOf`: for any `T ⊆ [0, 1]`, every point is joined to the
  origin inside `combOf T` by a segment down its tooth (convex `{a} ×ˢ Icc 0 1`) followed by a segment
  along the base (convex `Icc 0 1 ×ˢ {0}`), via `Convex.isPathConnected`, `JoinedIn.mono`, `.trans`.
- **Not locally connected**: `locallyConnectedSpace_iff_connected_subsets` gives a preconnected
  neighbourhood `V` of `top = (0, 1)` inside `{p | 1/2 < p.2}`. Key lemma `fst_eq_of_isPreconnected`: a
  preconnected subset of the comb strictly above the base has constant first coordinate (its projection
  is a preconnected subset of the countable set `teeth`, hence a subsingleton by
  `Set.Countable.isTotallyDisconnected`). The tips `(1/(n+1), 1)` tend to `top`, so one lies in `V`, so
  `1/(n+1) = 0`, contradiction.
- **Contractible** (`instContractibleSpace`): the single-formula homotopy
  `deform s (x, y) = (x · min 1 (2 − 2s), y · max 0 (1 − 2s))` (shrink the teeth for s ≤ 1/2, slide
  the base to the origin for s ≥ 1/2), with `contractible_iff_id_nullhomotopic`.

## Declarations (namespace `TopologyByExample`)

| declaration | statement | backs |
|---|---|---|
| `CombSpace.teeth`, `CombSpace.combOf`, `CombSpace.comb`, `CombSpace` | the definitions above | definition |
| `CombSpace.isCompact_comb`, `CombSpace.isClosed_comb` | the comb is a compact / closed subset of `ℝ × ℝ` | definition page (closed in the plane) |
| `CombSpace.instCompactSpace` | `CompactSpace CombSpace` | compact |
| `CombSpace.metrizableSpace` | `MetrizableSpace CombSpace` | metrizable |
| `CombSpace.joined` | `∀ x y : CombSpace, Joined x y` | path connected |
| `CombSpace.instPathConnectedSpace`, `connectedSpace`, `preconnectedSpace` | Mathlib-class forms | (connected, derived) |
| `CombSpace.not_locallyConnectedSpace` | `¬LocallyConnectedSpace CombSpace` | not locally connected |
| `CombSpace.not_locallyPathConnectedSpace`, `not_totallyDisconnectedSpace`, `not_totallySeparatedSpace`, `not_zeroDimensionalSpace` | the negations | derived cells (direct Lean proofs available) |
| `CombSpace.instContractibleSpace` | `ContractibleSpace CombSpace` | result of independent interest |
| `CombSpace.countable_teeth`, `isCompact_teeth`, `teeth_subset_Icc`, `fst_eq_of_isPreconnected`, `tendsto_tips`, `deform`, `deform_mem_comb`, `continuous_deform` | helpers | |
| `CombSpace.origin`, `top`, `tip n` | the points `(0,0)`, `(0,1)`, `(1/(n+1), 1)` | helpers; `Nontrivial` instance |

### Deleted comb (done; the study does not need it)

`CombSpace.deletedComb := insert (0, 1) (combOf (range fun n ↦ 1/(n+1)))`, `abbrev DeletedCombSpace`.

| declaration | statement |
|---|---|
| `CombSpace.isConnected_deletedComb` | connected: between the path connected `combOf (range …)` and its closure (`IsPreconnected.subset_closure`, `(0,1)` a limit of tips) |
| `DeletedCombSpace.instConnectedSpace` | `ConnectedSpace DeletedCombSpace` |
| `DeletedCombSpace.not_joined_top_origin` | `¬Joined top origin` (`(0,1)` not joined to `(0,0)`) |
| `DeletedCombSpace.not_forall_joined` | `¬∀ x y : DeletedCombSpace, Joined x y` |

Route for ¬PC: for a path `γ` from `(0,1)`, the set `{t : ℝ | γ.extend t = (0,1)}` is closed and open
(near such `t` the path stays above height 1/2 on a ball, whose image is preconnected, so by
`fst_eq_of_isPreconnected` it stays on the vertical axis, where the only point of the deleted comb
above the base is `(0,1)`), hence all of `ℝ`; so `γ 1 = (0,1) ≠ (0,0)`. Its other values were not
settled (it would be a new space: not compact, metrizable, ¬LC, ¬PC, C, …), since the study does not
use it.

## General lemmas proved here (candidates for deduplication)

- `CombSpace.joinedIn_of_convex`: two points of a convex `s ⊆ t` (in `ℝ × ℝ`; generalises to any real
  topological vector space) are joined in `t`.
- The "connected + nontrivial ⇒ ¬TD ⇒ ¬TS ⇒ ¬ZD (with T₀)" chain is three one-liners from Mathlib
  (`subsingleton_of_preconnected_totallyDisconnected`, the TS ⇒ TD and T₀ ∧ ZD ⇒ TS instances); the
  study's general file likely states these as theorems.

## References

The comb is not a numbered example of the second edition of *Counterexamples in Topology* (the
nearest are the infinite brooms, Examples 119–121) and has no π-Base entry found by a search for
"comb"; a reference will need choosing at integration (e.g. Willard or Munkres).

## Not done

Nothing requested is outstanding. The deleted comb's full row was not settled (not requested).
