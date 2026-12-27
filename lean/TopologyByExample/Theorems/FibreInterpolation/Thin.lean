/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Approximation
public import TopologyByExample.Theorems.FibreInterpolation.Splice

/-!
# Narrow open neighbourhoods of graphs

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace

variable {X : Type*} [MetricSpace X] {R U V : Set (X × X)} {ε : ℝ}

/-- All vertical sections of a relation have pairwise distances strictly below the bound. -/
def Narrow (U : Set (X × X)) (ε : ℝ) : Prop :=
  ∀ x y z, (x, y) ∈ U → (x, z) ∈ U → dist y z < ε

/-- An open relation refining a prescribed neighbourhood with controlled vertical width. -/
structure Thin (R : Set (X × X)) (ε : ℝ) (U : Set (X × X)) : Prop where
  /-- The relation is open. -/
  opened : IsOpen U
  /-- Even the closure lies inside the prescribed relation. -/
  smaller : closure U ⊆ R
  /-- A bound on the width of vertical sections. -/
  width : Narrow U ε

theorem Thin.joined (hu : Thin R ε U) (hv : Thin R ε V) {P Q : Set X}
    (hp : IsClosed P) (hq : IsClosed Q) (hpq : ∀ x, x ∈ P ∨ x ∈ Q) :
    Thin R ε (join P Q U V) := by
  refine ⟨isOpen_join hp hq hu.opened hv.opened, ?_, ?_⟩
  · have hsub : join P Q U V ⊆ U ∪ V := fun p h ↦ (hpq p.1).imp h.1 h.2
    apply (closure_mono hsub).trans
    rw [closure_union]
    exact union_subset hu.smaller hv.smaller
  · intro x y z hy hz
    rcases hpq x with p | q
    · exact hu.width _ _ _ (hy.1 p) (hz.1 p)
    · exact hv.width _ _ _ (hy.2 q) (hz.2 q)

/-- A compact graph admits arbitrarily narrow open neighbourhoods. -/
theorem Admits.thin {A : Set X} (ha : Admits A R) (hc : IsCompact A) (hr : IsOpen R)
    (hε : 0 < ε) : ∃ U, Thin R ε U ∧ Admits A U := by
  obtain ⟨u, hu⟩ := ha
  let := isCompact_iff_compactSpace.mp hc
  obtain ⟨δ, hδ, hd⟩ := (compact_graph hc u).exists_cthickening_subset_open hr
    (range_subset_iff.mpr hu)
  obtain ⟨η, hη, hh⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous u.continuous) _ (half_pos hε)
  let r := min δ (min (η / 2) (ε / 4))
  have hr' : 0 < r := by unfold r; positivity
  refine ⟨Metric.thickening r (traceGraph u), ⟨Metric.isOpen_thickening, ?_, ?_⟩, u, ?_⟩
  · exact (Metric.closure_thickening_subset_cthickening _ _).trans
      ((Metric.cthickening_mono (min_le_left _ _) _).trans hd)
  · intro x y z hy hz
    obtain ⟨_, ⟨a, rfl⟩, h₁⟩ := Metric.mem_thickening_iff.mp hy
    obtain ⟨_, ⟨b, rfl⟩, h₂⟩ := Metric.mem_thickening_iff.mp hz
    rw [Prod.dist_eq, max_lt_iff] at h₁ h₂
    have hη' : r ≤ η / 2 := (min_le_right _ _).trans (min_le_left _ _)
    have hε' : r ≤ ε / 4 := (min_le_right _ _).trans (min_le_right _ _)
    have hab : dist a b < η := by
      change dist a.val b.val < η
      have ha' : dist x a.val < r := h₁.1
      have hb' : dist x b.val < r := h₂.1
      linarith [dist_triangle_left a.val b.val x]
    have huy : dist y (u a).val < r := h₁.2
    have huz : dist z (u b).val < r := h₂.2
    have hu' : dist (u a).val (u b).val < ε / 2 := hh hab
    linarith [dist_triangle y (u a).val (u b).val, dist_triangle_right y z (u b).val]
  · intro x
    exact Metric.mem_thickening_iff.mpr ⟨_, mem_range_self x, by simpa⟩

end TopologyByExample.FibreInterpolation
