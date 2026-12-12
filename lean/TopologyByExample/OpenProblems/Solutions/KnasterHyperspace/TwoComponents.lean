/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Instances.NNReal.Lemmas

/-!
# Fixed points in a continuum with two path components

A self-map preserving the compact core has a fixed point there. If it sends the core into the
complementary ray, its entire image lies in the ray and an interval argument gives a fixed
point.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open scoped NNReal
open Set Topology
open TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.Knaster54

/-- A continuous self-map of a compact space that factors through an embedded
closed ray has a fixed point. -/
theorem fixed_of_range_ray {X : Type} [TopologicalSpace X] [CompactSpace X]
    (r : ℝ≥0 → X) (hr : IsEmbedding r) (f : X → X) (hf : Continuous f)
    (hfr : ∀ x, f x ∈ range r) : ∃ x, f x = x := by
  classical
  let g : X → ℝ≥0 := fun x => (hfr x).choose
  have hg (x : X) : r (g x) = f x := (hfr x).choose_spec
  have hgc : Continuous g := hr.isInducing.continuous_iff.mpr
      (by simpa only [Function.comp_def, hg] using hf)
  obtain ⟨b, hb⟩ := (isCompact_range hgc).bddAbove
  obtain ⟨t, ht⟩ := intermediate_value_univ₂ (f := fun t => g (r t)) (g := id)
    (hgc.comp hr.continuous) continuous_id (hb (mem_range_self (r b)))
        (show (0 : ℝ≥0) ≤ g (r 0) from bot_le)
  exact ⟨r t, (hg (r t)).symm.trans (congrArg r ht)⟩

/-- A closed compact fixed-point component and a complementary ray suffice,
provided no path connects the two components and the ray accumulates on the
closed component. -/
theorem fixed_of_disk_ray {X : Type} [TopologicalSpace X] [CompactSpace X]
    (D : Set X) (hclosed : IsClosed D) (hd : IsPathConnected D)
    (hfix : HasFixedPointProperty D)
    (r : ℝ≥0 → X) (hr : IsEmbedding r) (hcover : range r = Dᶜ)
    (hattach : (D ∩ closure (range r)).Nonempty)
    (hsep : ∀ Y : Set X, IsPathConnected Y → Y ⊆ D ∨ Y ⊆ Dᶜ) :
    HasFixedPointProperty X := by
  intro f hf
  rcases hsep _ (hd.image hf) with hD|hR
  · let g : D → D := fun x => ⟨f x, hD ⟨_, x.property, rfl⟩⟩
    obtain ⟨x, hx⟩ := hfix g ((hf.comp continuous_subtypeVal).subtype_mk _)
    exact ⟨x, congrArg Subtype.val hx⟩
  let _ : PathConnectedSpace ℝ≥0 := isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Ici (𝕜 := ℝ) (0 : ℝ)).isPathConnected Set.nonempty_Ici)
  have hpc := isPathConnected_range (hf.comp hr.continuous)
  rcases hsep _ hpc with hcontra|hrr
  · obtain ⟨x, hxd, hxc⟩ := hattach
    have hpre : range r ⊆ f ⁻¹' D := by
      rintro _ ⟨t, rfl⟩
      exact hcontra (mem_range_self t)
    have hx := closure_minimal hpre (hclosed.preimage hf) hxc
    exact False.elim ((hR ⟨_, hxd, rfl⟩) hx)
  apply fixed_of_range_ray r hr f hf
  intro x
  rw [hcover]
  by_cases hx : x ∈ D
  · exact hR ⟨_, hx, rfl⟩
  · obtain ⟨t, rfl⟩ := hcover.symm ▸ (show x ∈ Dᶜ from hx)
    exact hrr (mem_range_self t)

end TopologyByExample.OpenProblems.Solutions.Knaster54
