/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DavisBasis
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.FeebleCompactness
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Category in the space of cylinders and their limits

The branches are a dense open copy of a countable power of a discrete
space. The whole space is Baire. The cylinders are clopen even after
the extra points have been adjoined.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Davis

/-- The inclusion of the product of the discrete alphabets. -/
theorem leaf_openEmbedding : IsOpenEmbedding leaf := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ leaf_injective ?_
  · apply continuous_def.mpr
    intro U hu
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    obtain ⟨k, hk⟩ := isOpen_iff.mp hu (leaf x) hx
    refine ⟨PiNat.cylinder x (k + 1), fun y hy ↦ hk (leaf_mem_cyl.mpr ?_),
      PiNat.isOpen_cylinder _ _ _, PiNat.self_mem_cylinder _ _⟩
    exact fun i hi ↦ PiNat.mem_cylinder_iff.mp hy i (Nat.lt_succ_of_le hi)
  intro U hu
  refine isOpen_iff.mpr ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨_, ⟨y, k, rfl⟩, hxy, hs⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Letter)).exists_subset_of_mem_open hx hu
  rw [← PiNat.mem_cylinder_iff_eq.mp hxy] at hs
  exact ⟨k, image_mono fun z hz ↦ hs (PiNat.mem_cylinder_iff.mpr fun i hi ↦ hz i hi.le)⟩

theorem dense_leaf : DenseRange leaf := by
  apply dense_iff_inter_open.mpr
  intro U hu hn
  obtain ⟨x, k, hs⟩ := exists_cyl hu hn
  exact ⟨_, hs (cyl_self _ _), mem_range_self x⟩

/-- The enlarged space remains Baire. -/
theorem baire : BaireSpace Point :=
  baireSpace_of_isInducing_of_denseRange leaf_openEmbedding.isInducing dense_leaf
/-- The balls of a given extra point eventually avoid each fixed row. -/
theorem avoid (t : Tip) (d : Letter) : ∃ k, ∀ n ≥ k, t.val.2 n 0 ≠ d := by
  by_cases h : ∃ n, t.val.2 n 0 = d
  · obtain ⟨m, rfl⟩ := h
    exact ⟨m + 1, fun n hn he ↦ (Nat.ne_of_lt hn) (t.property he).symm⟩
  exact ⟨0, fun n _ he ↦ h ⟨n, he⟩⟩

theorem closed_cyl (x : Branch) (k : ℕ) : IsClosed (cyl x k) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro p hp
  cases p with
  | inl y =>
    refine ⟨k, fun z hz he ↦ hp ?_⟩
    obtain ⟨w, hw, rfl⟩ := (show z ∈ cyl y k from hz)
    exact leaf_mem_cyl.mpr fun i hi ↦ (hw i hi).symm.trans (leaf_mem_cyl.mp he i hi)
  | inr t =>
    obtain ⟨r, hr⟩ := avoid t (x 0)
    refine ⟨r, fun z hz he ↦ ?_⟩
    rcases (show z ∈ tail t r from hz) with h | h
    · exact tip_not_mem_cyl _ _ _ (h ▸ he)
    obtain ⟨n, hn, w, hw, rfl⟩ := mem_iUnion₂.mp h
    apply hr n hn
    rw [← word_zero, ← hw 0 (Nat.zero_le _)]
    exact leaf_mem_cyl.mp he 0 (Nat.zero_le _)

/-- A clopen cylinder inside each nonempty open set witnesses quasi-regularity. -/
theorem quasi_regular : QuasiRegularSpace Point := by
  intro U hu hn
  obtain ⟨x, k, hs⟩ := exists_cyl hu hn
  exact ⟨_, open_cyl x k, ⟨_, cyl_self x k⟩, (closed_cyl x k).closure_eq.le.trans hs⟩

end TopologyByExample.Davis
