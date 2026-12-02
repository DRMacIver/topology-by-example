/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanDouwenFrechet

/-!
# Uniqueness of sequential limits in van Douwen's space

An infinite sequence range meets a member of the maximal almost-disjoint
family infinitely. Every limit must then be its assigned label, since all
subsets of that member become closed after adjoining the label. For a finite
range, the T1 axiom forces eventual constancy. Thus limits are unique despite
hyperconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology

namespace TopologyByExample.VanDouwen

open MADSlicing

/-- If a sequence meets a family member in infinitely many values, its limit is the label. -/
theorem limit_eq_label_of_infinite_inter (d : LabelledFamily)
    {u : ℕ → Space d} {x : Space d} (hu : Tendsto u atTop (𝓝 x))
    {A : Set ℕ} (hA : A ∈ d.family) (hinf : (A ∩ range u).Infinite) : x = d.label A := by
  classical
  by_contra hne
  let K : Set (Space d) := insert (d.label A) (A \ {x})
  have hK : IsClosed K := isClosed_insert_label d hA sdiff_subset
  have hxK : x ∉ K := by
    rintro (h | h)
    · exact hne h
    · exact h.2 rfl
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hu (hK.isOpen_compl.mem_nhds hxK))
  apply hinf
  apply (((finite_Iio N).image u).union (finite_singleton x)).subset
  rintro y ⟨hyA, n, rfl⟩
  by_cases hn : n < N
  · exact Or.inl (mem_image_of_mem _ hn)
  · apply Or.inr
    by_contra hnx
    exact hN n (Nat.le_of_not_gt hn) (Or.inr ⟨hyA, hnx⟩)

/-- In a T1 space a convergent sequence with finite range is eventually its limit. -/
theorem eventually_eq_of_finite_range {X : Type*} [TopologicalSpace X] [T1Space X]
    {u : ℕ → X} {x : X} (hu : Tendsto u atTop (𝓝 x)) (hr : (range u).Finite) :
    ∀ᶠ n in atTop, u n = x := by
  have hK : IsClosed (range u \ {x}) := (hr.subset sdiff_subset).isClosed
  have hxK : x ∉ range u \ {x} := fun h ↦ h.2 rfl
  filter_upwards [hu (hK.isOpen_compl.mem_nhds hxK)] with n hn
  by_contra hne
  exact hn ⟨mem_range_self n, hne⟩

/-- Every convergent sequence in van Douwen's space has a unique limit. -/
theorem unique_sequential_limits (d : LabelledFamily) {u : ℕ → Space d} {x y : Space d}
    (hx : Tendsto u atTop (𝓝 x)) (hy : Tendsto u atTop (𝓝 y)) : x = y := by
  by_cases hr : (range u).Finite
  · have he := eventually_eq_of_finite_range hx hr
    exact tendsto_const_nhds_iff.mp (hy.congr' he)
  · obtain ⟨A, hA, hAu⟩ := d.maximal.meets_infinite (range u) hr
    exact (limit_eq_label_of_infinite_inter d hx hA hAu).trans
      (limit_eq_label_of_infinite_inter d hy hA hAu).symm

end TopologyByExample.VanDouwen
