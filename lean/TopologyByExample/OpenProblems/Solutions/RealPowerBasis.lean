/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A small basis of a power of the real line

Finite sets of coordinate constraints from a fixed countable basis suffice to describe
the product topology. This is the same cylinder count used for the circle in
`TbeOp2831.ProductWeight`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Cardinal Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.RealPowerBasis

/-- An infinite power of the real line has a basis of size at most its index set. -/
theorem realPowerBasis (I : Type) [Infinite I] :
    ∃ B : Set (Set (I → ℝ)), IsTopologicalBasis B ∧ #B ≤ #I := by
  classical
  let C := countableBasis ℝ
  let box (s : Finset (I × C)) : Set (I → ℝ) := {x | ∀ p ∈ s, x p.1 ∈ p.2.val}
  refine ⟨range box, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨s, rfl⟩
    have heq : box s = ⋂ p ∈ s, (fun x : I → ℝ ↦ x p.1) ⁻¹' p.2.val := by ext; simp [box]
    rw [heq]
    exact isOpen_biInter_finset fun p _ ↦
      (isOpen_of_mem_countableBasis p.2.property).preimage (continuous_apply p.1)
  · intro x U hx hU
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hxV, hVU⟩ :=
      (isTopologicalBasis_pi fun _ : I ↦ isBasis_countableBasis ℝ).exists_subset_of_mem_open hx hU
    let c (i : {i // i ∈ F}) : I × C := (i, ⟨V i, hV i i.property⟩)
    let s := F.attach.image c
    refine ⟨box s, mem_range_self _, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
      exact hxV i i.property
    · intro y hy
      apply hVU
      intro i hi
      exact hy (c ⟨i, hi⟩) (Finset.mem_image.mpr ⟨_, F.mem_attach _, rfl⟩)
  · have hc : #C ≤ ℵ₀ := mk_le_aleph0_iff.2 (countable_countableBasis ℝ).to_subtype
    have : Nonempty C := by
      obtain ⟨U, hU, _⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
        (mem_univ (0 : ℝ)) isOpen_univ
      exact ⟨⟨_, hU⟩⟩
    rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id]
    exact (mul_le_max_of_aleph0_le_left (aleph0_le_mk I)).trans
      (max_le le_rfl (hc.trans (aleph0_le_mk I)))

end TopologyByExample.OpenProblems.Solutions.RealPowerBasis
