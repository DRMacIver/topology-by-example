/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart05
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Extending a discrete transition system across one chart

Let two open sets U and V cover X. If a transition system on U has the
overlap as one of its charts, enlarge that chart to V. No intersections
between distinct charts change. Path transport on U is unchanged, as one
can check on paths subordinate to a single chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.FinitePoset.DiscreteTransitionSystem

variable {X ι G : Type*} [TopologicalSpace X] [Group G] [TopologicalSpace G]
  [DiscreteTopology G] {U V : Set X} (T : DiscreteTransitionSystem U (Option ι) G)
  (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (hT : T.chart none = Subtype.val ⁻¹' V)

/-- Enlarge the distinguished chart to cover the second open set. -/
def enlarged (V : Set X) : Option ι → Set X
  | none => V
  | some i => Subtype.val '' T.chart (some i)

include hT in
theorem mem_enlarged (i : Option ι) (x : U) : x.val ∈ T.enlarged V i ↔ x ∈ T.chart i := by
  cases i with
  | none => rw [hT]; rfl
  | some i => exact Subtype.val_injective.mem_set_image

open Classical in
/-- A preferred chart agreeing on the first open set. -/
def preferred (x : X) : Option ι := if h : x ∈ U then T.index ⟨x, h⟩ else none

open Classical in
/-- The extended transition functions are trivial outside the original domain. -/
def change (i j : Option ι) (x : X) : G := if h : x ∈ U then T.transition i j ⟨x, h⟩ else 1

theorem preferred_val (x : U) : T.preferred x.val = T.index x := by
  rw [preferred, dite_eq_left x.property]

theorem change_val (i j : Option ι) (x : U) : T.change i j x.val = T.transition i j x := by
  rw [change, dite_eq_left x.property]

include hT in
theorem change_self (i : Option ι) (x : X) (hx : x ∈ T.enlarged V i) : T.change i i x = 1 := by
  by_cases h : x ∈ U
  · rw [change, dite_eq_left h, T.transition_self i _ ((T.mem_enlarged hT i ⟨x, h⟩).mp hx)]
  rw [change, dite_eq_right h]

include hT in
theorem continuousOn_change (i j : Option ι) :
    ContinuousOn (T.change i j) (T.enlarged V i ∩ T.enlarged V j) := by
  by_cases h : i = j
  · subst j
    exact continuousOn_const.congr fun x hx ↦ T.change_self hT i x hx.1
  have hs : T.enlarged V i ∩ T.enlarged V j ⊆ U := by
    rintro x ⟨hi, hj⟩
    cases i with
    | some i => obtain ⟨z, _, rfl⟩ := hi; exact z.property
    | none =>
      cases j with
      | none => exact (h rfl).elim
      | some j => obtain ⟨z, _, rfl⟩ := hj; exact z.property
  rw [continuousOn_iff_continuous_domRestrict]
  have hp (x : (T.enlarged V i ∩ T.enlarged V j : Set X)) :
      inclusion hs x ∈ T.chart i ∩ T.chart j :=
    ⟨(T.mem_enlarged hT i _).mp x.property.1, (T.mem_enlarged hT j _).mp x.property.2⟩
  exact ((T.continuousOn_transition i j).comp_continuous
    (continuous_inclusion hs) hp).congr fun x ↦ (T.change_val i j (inclusion hs x)).symm

/-- Extend a transition system to an open cover by enlarging one chart. -/
def extend : DiscreteTransitionSystem X (Option ι) G where
  chart := T.enlarged V
  open_chart
    | none => hv
    | some i => hu.isOpenMap_subtypeVal _ (T.open_chart (some i))
  index := T.preferred
  mem_chart_index x := by
    by_cases h : x ∈ U
    · rw [preferred, dite_eq_left h]
      exact (T.mem_enlarged hT _ ⟨x, h⟩).mpr (T.mem_chart_index _)
    rw [preferred, dite_eq_right h]
    exact (show x ∈ U ∪ V from hc.symm ▸ mem_univ x).resolve_left h
  transition := T.change
  transition_self := T.change_self hT
  continuousOn_transition := T.continuousOn_change hT
  transition_comp i j k x hx := by
    by_cases h : x ∈ U
    · simp only [change, dite_eq_left h]
      exact T.transition_comp i j k ⟨x, h⟩
        ⟨⟨(T.mem_enlarged hT i _).mp hx.1.1, (T.mem_enlarged hT j _).mp hx.1.2⟩,
          (T.mem_enlarged hT k _).mp hx.2⟩
    simp only [change, dite_eq_right h, one_mul]

/-- Restricting the extended holonomy gives the original functor. -/
theorem holonomy_extension :
    FundamentalGroupoid.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) ⋙
      (T.extend hu hv hc hT).holonomy = T.holonomy := by
  apply fundamentalGroupoid_functor_ext_of_openCover T.chart T.open_chart
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨T.index x, T.mem_chart_index x⟩)
  intro i x y γ hγ
  let S := T.extend hu hv hc hT
  let δ := γ.map (continuous_subtypeVal (p := (· ∈ U)))
  have hδ : range δ ⊆ S.chart i := by
    rintro _ ⟨t, rfl⟩
    exact (T.mem_enlarged hT i (γ t)).mpr (hγ ⟨t, rfl⟩)
  change (S.holonomy.map (FundamentalGroupoid.fromPath (.mk δ)) : G) = _
  rw [S.holonomy_of_range_subset_chart δ i hδ, T.holonomy_of_range_subset_chart γ i hγ]
  change T.change i (T.preferred y.val) y.val * T.change (T.preferred x.val) i x.val = _
  rw [preferred_val, preferred_val, change_val, change_val]

end TopologyByExample.FinitePoset.DiscreteTransitionSystem
