/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Centre
public import TopologyByExample.Theorems.TriangleGroups.Factors

/-!
# Only one fibre factor can survive in a component

Images of different fibre factors commute. Two nontrivial maps would
both be surjective onto the nonabelian triangle fibre product. Label
permutations then show that every map to this group kills the full
normal subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open SemidirectProduct Equiv

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters (Gamma)

theorem move (i j : Fin 17) (h : i ≠ j) : ∃ g, ρ g i ≠ i ∧ ρ g j = j := by
  obtain ⟨k, hk⟩ := (show ∃ k, k ≠ i ∧ k ≠ j by
    by_contra! h
    have h₀ := h 0
    have h₁ := h 1
    have h₂ := h 2
    omega)
  obtain ⟨l, hl⟩ := (show ∃ l, l ≠ i ∧ l ≠ j ∧ l ≠ k by
    by_contra! h'
    have h₀ := h' 0
    have h₁ := h' 1
    have h₂ := h' 2
    have h₃ := h' 3
    omega)
  have hm : swap i k * swap k l ∈ Letters.G := by
    rw [Perm.mem_alternatingGroup, map_mul, Perm.sign_swap hk.1.symm, Perm.sign_swap hl.2.2.symm]
    decide
  obtain ⟨g, hg⟩ := lift_label hm
  refine ⟨g, ?_, ?_⟩
  · rw [hg, Perm.mul_apply, swap_apply_of_ne_of_ne hk.1.symm hl.1.symm, swap_apply_left]
    exact hk.1
  · rw [hg, Perm.mul_apply, swap_apply_of_ne_of_ne hk.2.symm hl.2.1.symm,
      swap_apply_of_ne_of_ne h.symm hk.2.symm]

theorem slot_vanish (f : N →* Gamma) (i g) (hg : ρ g i ≠ i)
    (a : Gamma) (he : ∀ x, f (φ g x) = a * f x * a⁻¹) :
    f.comp (slot i) = 1 := by
  by_contra hn
  have hk : f.comp (slot (ρ g i)) ≠ 1 := by
    intro hh
    apply hn
    apply MonoidHom.ext
    intro x
    have h := he (slot i x)
    rw [permute_slot, show f (slot (ρ g i) x) = 1 from DFunLike.congr_fun hh x] at h
    simpa only [MonoidHom.comp_apply, MonoidHom.one_apply, mul_inv_eq_one, mul_eq_left]
      using h.symm
  exact impossible hn hk (fun x y ↦ (commute_slot hg.symm x y).map f)

theorem kill (f : G →* Gamma) (x : N) : f (inl x) = 1 := by
  refine slots (P := fun y ↦ f (inl y) = 1) (by simp) ?_ ?_ x
  · intro i y
    obtain ⟨j, hj⟩ := exists_ne i
    obtain ⟨g, hg, _⟩ := move i j hj.symm
    have hv := slot_vanish (f.comp inl) i g hg (f (inr g)) (fun z ↦ by
      rw [MonoidHom.comp_apply, MonoidHom.comp_apply, inl_aut, map_mul, map_mul,
        map_inv, map_inv])
    exact DFunLike.congr_fun hv y
  · intro a b ha hb
    rw [map_mul, map_mul, ha, hb, one_mul]

theorem component (f : G →* Gamma) (x) : f x = f (inr x.right) := by
  calc
    _ = f (inl x.left * inr x.right) := (congrArg f (inl_left_mul_inr_right x)).symm
    _ = _ := by rw [map_mul, kill, one_mul]

end PermutedPower

end TopologyByExample.TriangleGroups
