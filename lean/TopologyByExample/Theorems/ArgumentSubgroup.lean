/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalArguments
public import Mathlib.Topology.ContinuousMap.Algebra
import TopologyByExample.Theorems.LocalArgumentLifts
import Mathlib.Topology.Algebra.OpenSubgroup

/-!
# Continuous arguments and the compact-open topology

The circle-valued maps admitting continuous real arguments form
a subgroup. It is open and closed for a compact source, and its
members are exactly the nullhomotopic maps even for a source that
is neither locally connected nor locally path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Circle-valued maps admitting continuous arguments. -/
def argumentSubgroup (X : Type*) [TopologicalSpace X] : Subgroup C(X, Circle) where
  carrier := {f | ∃ u : C(X, ℝ), ∀ x, Circle.exp (u x) = f x}
  one_mem' := ⟨0, fun _ ↦ Circle.exp_zero⟩
  mul_mem' := by
    rintro f g ⟨u, hu⟩ ⟨v, hv⟩
    exact ⟨u + v, fun x ↦ (Circle.exp_add _ _).trans (congrArg₂ (· * ·) (hu x) (hv x))⟩
  inv_mem' := by
    rintro f ⟨u, hu⟩
    exact ⟨-u, fun x ↦ (Circle.exp_neg _).trans (congrArg Inv.inv (hu x))⟩

/-- The argument criterion for nullhomotopy holds for all domain spaces. -/
theorem mem_argumentSubgroup_iff_nullhomotopic {f : C(X, Circle)} :
    f ∈ argumentSubgroup X ↔ f.Nullhomotopic := by
  constructor
  · rintro ⟨u, hu⟩
    refine ⟨1, ⟨⟨⟨fun p ↦ Circle.exp ((1 - p.1.val) * u p.2), ?_⟩, ?_, ?_⟩⟩⟩
    · exact Circle.exp.continuous.comp
        ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
          (u.continuous.comp continuous_snd))
    · intro x
      simp [hu]
    · intro x
      simp
  exact exists_lift_of_nullhomotopic Circle.isCoveringMap_exp Circle.exp_surjective

/-- The identity of the circle has no real argument. -/
theorem id_notMem_argumentSubgroup : ContinuousMap.id Circle ∉ argumentSubgroup Circle := by
  rintro ⟨u, hu⟩
  exact one_ne_zero (α := ℤ) (eq_zero_of_exp_eq_zpow u (n := 1) fun z ↦
    (hu z).trans (zpow_one z).symm)

/-- Continuous arguments form a clopen condition in the compact-open
topology when the domain is compact. -/
theorem isClopen_argumentSubgroup (X : Type*) [TopologicalSpace X] [CompactSpace X] :
    IsClopen (argumentSubgroup X : Set C(X, Circle)) := by
  obtain ⟨e, he, h⟩ := isLocalHomeomorph_circleExp 0
  have ho : IsOpen (argumentSubgroup X : Set C(X, Circle)) := by
    apply (argumentSubgroup X).isOpen_of_mem_nhds (g := 1)
    have h₁ : (1 : Circle) ∈ e.target := by
      have h₀ := e.map_source he
      rw [← h, Circle.exp_zero] at h₀
      exact h₀
    have hN := ContinuousMap.eventually_range_subset (f := (1 : C(X, Circle))) e.open_target
      (range_subset_iff.mpr fun _ ↦ h₁)
    filter_upwards [hN] with f hf
    have hm : ∀ x, f x ∈ e.target := range_subset_iff.mp hf
    refine ⟨⟨e.symm ∘ f, e.continuousOn_symm.comp_continuous f.continuous hm⟩, fun x ↦ ?_⟩
    rw [h]
    exact e.right_inv (hm x)
  exact ⟨(argumentSubgroup X).isClosed_of_isOpen ho, ho⟩

end TopologyByExample
