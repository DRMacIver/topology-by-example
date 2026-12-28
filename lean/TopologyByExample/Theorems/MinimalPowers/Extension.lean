/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Roots

/-!
# Extending characters into divisible subgroups

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {p : ℕ}

variable {A B D : Type} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]

/-- The kernel condition suffices even if the given map is not injective. -/
theorem extend_divisible [DivisibleBy D ℤ] (i : A →+ B) (f : A →+ D)
    (h : ∀ a, i a = 0 → f a = 0) : ∃ F : B →+ D, ∀ a, F (i a) = f a := by
  choose g hg using fun b : i.range ↦ b.property
  have he (b : i.range) (a : A) (ha : i a = b.val) : f (g b) = f a := by
    rw [← sub_eq_zero, ← map_sub]
    exact h _ (by rw [map_sub, hg, ha, sub_self])
  let φ : i.range →+ D :=
    { toFun := fun b ↦ f (g b)
      map_zero' := (he 0 0 (map_zero i)).trans (map_zero f)
      map_add' := fun b c ↦ (he (b + c) (g b + g c) (by rw [map_add, hg, hg]; rfl)).trans
        (map_add f _ _) }
  obtain ⟨F, hF⟩ := (Module.Baer.of_divisible D).extension_property_addMonoidHom
    i.range.subtype Subtype.val_injective φ
  exact ⟨F, fun a ↦ (DFunLike.congr_fun hF (i.rangeRestrict a)).trans (he _ a rfl)⟩

theorem extend_one [DivisibleBy D ℤ] (a : A) (z : D)
    (h : ∀ n : ℤ, n • a = 0 → n • z = 0) : ∃ f : A →+ D, f a = z := by
  obtain ⟨f, hf⟩ := extend_divisible (zmultiplesHom A a) (zmultiplesHom D z) h
  exact ⟨f, by simpa using hf 1⟩

theorem rational_root (hp : p.Prime) {a : ℚ} (ha : a ≠ 0) (z : roots p) :
    ∃ f : ℚ →+ roots p, f a = z := by
  let _ := divisibleRoots hp
  apply extend_one
  intro n hn
  have h : n = 0 := Int.cast_eq_zero.mp ((mul_eq_zero.mp (by
    rw [zsmul_eq_mul] at hn
    exact hn : (n : ℚ) * a = 0)).resolve_right ha)
  rw [h, zero_smul]

theorem extend_angle (i : A →+ B) (f : A →+ Angles) (h : ∀ a, i a = 0 → f a = 0) :
    ∃ F : B →+ Angles, ∀ a, F (i a) = f a := by
  let _ : DivisibleBy Angles ℤ := divisibleByOfSMulRightSurj _ _ (fun hm ↦ angle_divides hm)
  exact extend_divisible i f h

end TopologyByExample.MinimalPowers
