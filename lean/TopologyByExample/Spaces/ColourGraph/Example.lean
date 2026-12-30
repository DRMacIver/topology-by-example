/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.Base
public import TopologyByExample.Theorems.ColourGraph.CompleteNormal
public import TopologyByExample.Spaces.ColourGraph.Isolated
public import TopologyByExample.Theorems.ColourGraph.ClopenImages

/-!
# A completely normal Hausdorff graph with no clopen separator

In this graph every countable set is closed and there is no nonempty
compact set of countable character. The endpoint fibres are disjoint
zero sets that admit no clopen separator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

/-- The graph of the interval colouring over the refined P-space. -/
abbrev Space := {p : Base × unitInterval // p.2 = paint p.1}

/-- The two projections exhibiting the graph. -/
def graph : GraphMap Space Base unitInterval where
  base x := x.val.1
  value x := x.val.2
  injective := by
    intro x y h
    exact Subtype.ext (Prod.ext h (x.property.trans
      ((congrArg paint h).trans y.property.symm)))
  inducing := by
    change IsInducing (Subtype.val : Space → Base × unitInterval)
    exact ⟨rfl⟩

/-- As sets the graph and the base are in bijection. -/
def projection : Space ≃ Base where
  toFun := graph.base
  invFun d := ⟨(d,paint d),rfl⟩
  left_inv _ := graph.injective rfl
  right_inv _ := rfl

instance : Infinite Space := Infinite.of_surjective projection projection.surjective

/-- All vertical values occur over every nonempty open part of the base. -/
theorem full : graph.Full := by
  intro U ho hu t
  obtain ⟨d,hd,he⟩ := full_colours ho hu t
  exact ⟨projection.symm d,hd,he⟩

/-- The underlying base yields complete normality of the graph. -/
theorem completely_normal : CompletelyNormalSpace Space :=
  graph.completely_normal base_clopen

/-- Projection to the base makes all countable sets closed. -/
theorem countable_closed : CountableSetsClosed Space := graph.countable_closed

/-- The unit interval has no open singleton. -/
theorem interval_no_isolated : ¬ HasIsolatedPoint unitInterval := by
  intro h
  obtain ⟨x,hx⟩ := h.exists_isOpen_singleton
  have he := (show IsClopen ({x} : Set unitInterval) from ⟨isClosed_singleton,hx⟩).eq_univ
    (singleton_nonempty x)
  obtain ⟨y,hy⟩ := exists_ne x
  exact hy (he.symm.subset (mem_univ y))

/-- There are no isolated points in the graph. -/
theorem no_isolated : ¬ HasIsolatedPoint Space :=
  fun h ↦ interval_no_isolated (full.isolated h)

/-- Even one nonempty compact set of countable character would give
an isolated point. -/
theorem no_compact_character : ¬ HasCompactSetOfCountableCharacter Space :=
  full.not_compact_character interval_no_isolated

/-- Every fibre is a zero set of a continuous real function. -/
theorem zero_fibre (t : unitInterval) : ZeroSets.IsZeroSet (graph.value ⁻¹' {t}) := by
  refine ⟨fun x ↦ (graph.value x : ℝ) - (t : ℝ),
    (continuous_subtypeVal.comp graph.continuous_value).sub continuous_const,?_⟩
  ext x
  exact sub_eq_zero.trans Subtype.val_injective.eq_iff

/-- Endpoint fibres have no clopen separator. -/
theorem no_clopen_separator :
    ¬ ∃ U, IsClopen U ∧ graph.value ⁻¹' {0} ⊆ U ∧ graph.value ⁻¹' {1} ⊆ Uᶜ :=
  full.no_separator 0 1

/-- The two endpoint zero sets obstruct strong zero-dimensionality. -/
theorem not_strongly_zero_dimensional : ¬ StronglyZeroDimensionalSpace Space := by
  intro h
  exact no_clopen_separator (h.out _ _ (zero_fibre 0) (zero_fibre 1)
    ((disjoint_singleton.mpr zero_ne_one).preimage graph.value))

/-- A ZFC example simultaneously witnessing the four separation
and countability requirements. -/
theorem example_properties :
    (CompletelyNormalSpace Space ∧ T2Space Space) ∧ CountableSetsClosed Space ∧
    ¬ HasCompactSetOfCountableCharacter Space ∧ ¬ StronglyZeroDimensionalSpace Space :=
  ⟨⟨completely_normal,inferInstance⟩,countable_closed,no_compact_character,
    not_strongly_zero_dimensional⟩

end TopologyByExample.ColourGraph
