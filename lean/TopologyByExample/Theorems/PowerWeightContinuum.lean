/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Powers indexed by the sets of reals have weight above the continuum

A power of a nontrivial `T₁` space indexed by `Set ℝ` does not have weight at most `𝔠`: a basic
neighbourhood of a constant point lies inside only finitely many of the open cylinders
`{z | z i ≠ b}`, so a basis has at least `2 ^ 𝔠` members.

The declarations are in the namespace `TopologyByExample.PowerWeightContinuum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.PowerWeightContinuum

variable {Y : Type} [TopologicalSpace Y]

/-- A power of a nontrivial `T₁` space indexed by `Set ℝ` does not have weight at most `𝔠`. -/
theorem notWeightAtMostContinuumPi [T1Space Y] [Nontrivial Y] :
    ¬ WeightAtMostContinuum (Set ℝ → Y) := by
  classical
  rintro ⟨B, hB, hcard⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let p : Set ℝ → Y := fun _ ↦ a
  have hU : ∀ i : Set ℝ, ∃ V ∈ B, p ∈ V ∧ V ⊆ (fun z : Set ℝ → Y ↦ z i) ⁻¹' {b}ᶜ := fun i ↦
    hB.isOpen_iff.1 (isOpen_compl_singleton.preimage (continuous_apply i)) p hab
  choose g hgB hpg hgsub using hU
  let G : Set ℝ → B := fun i ↦ ⟨g i, hgB i⟩
  have hfib : ∀ V : B, #(G ⁻¹' {V}) ≤ ℵ₀ := by
    rintro ⟨V, hV⟩
    by_cases h : ∃ i, g i = V
    · obtain ⟨i0, rfl⟩ := h
      have hnhds : g i0 ∈ 𝓝 p := (hB.isOpen hV).mem_nhds (hpg i0)
      rw [nhds_pi, Filter.mem_pi'] at hnhds
      obtain ⟨I, t, ht, hsub⟩ := hnhds
      refine Cardinal.mk_le_aleph0_iff.2 (Set.Countable.to_subtype ?_)
      refine (I.finite_toSet.subset ?_).countable
      intro j hj
      by_contra hjI
      have hmem : Function.update p j b ∈ g i0 := by
        refine hsub fun k hk ↦ ?_
        have hkj : k ≠ j := fun hkj ↦ hjI (hkj ▸ hk)
        rw [Function.update_of_ne hkj]
        exact mem_of_mem_nhds (ht k)
      have hj' : g j = g i0 := congrArg Subtype.val hj
      have := hgsub j (hj' ▸ hmem)
      simp at this
    · have : G ⁻¹' {⟨V, hV⟩} = ∅ := by
        ext i
        simp only [mem_preimage, mem_singleton_iff, mem_empty_iff_false, iff_false]
        intro hi
        exact h ⟨i, congrArg Subtype.val hi⟩
      rw [this]
      simp
  have h1 : #(Set ℝ) ≤ #B * ℵ₀ := Cardinal.mk_le_mk_mul_of_mk_preimage_le G hfib
  have h2 : #B * ℵ₀ ≤ 𝔠 := by
    calc #B * ℵ₀ ≤ 𝔠 * ℵ₀ := mul_le_mul_left hcard _
      _ = 𝔠 := Cardinal.mul_aleph0_eq aleph0_le_continuum
  have h3 : #(Set ℝ) = 2 ^ 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_real]
  exact (Cardinal.cantor 𝔠).not_ge (h3 ▸ h1.trans h2)

end TopologyByExample.PowerWeightContinuum
