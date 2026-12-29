/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.DoubleSwaps
public import TopologyByExample.Theorems.TriangleGroups.CentralExponent

/-!
# A central extension test for the common permutation group

A perfect central extension of the alternating group in degree seventeen
with an involutory lift of our double transposition has trivial kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups

namespace Letters
open scoped commutatorElement
open Extension

variable {E : Type*} [Group E]

/-- Triviality of the kernel under the double-transposition test. -/
theorem no_extension [Group.IsPerfect E] (f : E →* Perm (Fin 17))
    (hf : f.range = G) (hc : f.ker ≤ Subgroup.center E)
    (s : E) (hs : f s = a) (hs₂ : s ^ 2 = 1) {g : E} (hg : f g = 1) : g = 1 := by
  have hu' (i : Fin 15) : ∃ u, f u = letter i := by
    change letter i ∈ f.range
    rw [hf]
    exact (letter_cycle i).mem_alternatingGroup
  have ht' (k : Fin 3) : ∃ t, f t = flip k := by
    change flip k ∈ f.range
    rw [hf]
    exact flip_mem k
  choose u hu using hu'
  choose t ht using ht'
  let v := fun i : Fin 15 ↦ ⁅t (choice i), u i⁆
  have hi (i : Fin 15) :
      f (t (choice i)) * f (u i) * (f (t (choice i)))⁻¹ = (f (u i))⁻¹ := by
    rw [ht, hu, choice_inverts]
  have hv (i : Fin 15) : f (v i) = letter i ∧ v i ^ 3 = 1 := by
    rw [← hu]
    exact lift_three hc (by rw [hu, letter_cube]) (hi i)
  have hx (i : Fin 15) {k : Fin 3} (hk : k.val ≠ i.val / 2) :
      t k * v i * (t k)⁻¹ = (v i)⁻¹ :=
    lift_inverted hc (hi i) (by rw [ht, ht]; exact flip_commute _ _)
      (by rw [ht, hu, inverts i hk])
  refine trivial_kernel hc v 0 1 label (fun i ↦ (hv i).1) distinct not_zero not_one
    (fun i ↦ (hv i).2) ?_ ?_ ?_ hg
  · intro i j _
    obtain ⟨k, hki, hkj⟩ := common i j
    exact ⟨t k, hx i hki, hx j hkj⟩
  · intro i j hij
    obtain ⟨w, hw, he⟩ := product_conjugate i j hij
    obtain ⟨y, rfl⟩ := (show w ∈ f.range by rwa [hf])
    refine ⟨y * s * y⁻¹, ?_, by rw [conj_pow, hs₂, mul_one, mul_inv_cancel]⟩
    rw [map_mul, map_mul, map_mul, map_inv, hs, (hv i).1, (hv j).1, he]
  · apply lift_generates hc
    intro x
    have incl : G ≤ (closure (Set.range v)).map f := by
      apply letter_generates
      intro i
      exact ⟨v i, subset_closure ⟨i, rfl⟩, (hv i).1⟩
    obtain ⟨y, hy, he⟩ := incl (show f x ∈ G by rw [← hf]; exact ⟨x, rfl⟩)
    exact ⟨y, hy, he.symm⟩

end Letters

end TopologyByExample.TriangleGroups
