/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# The homeomorphisms of the Khalimsky line

The images of two neighbours determine a homeomorphism. Translation by
two gives an element of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.KhalimskyLine

private def coord (e : KhalimskyLine ≃ₜ KhalimskyLine) (i : ℤ) : ℤ :=
  (e ⟨i⟩).toInt

private theorem adjacent (e : KhalimskyLine ≃ₜ KhalimskyLine) (i : ℤ) :
    coord e (i + 1) = coord e i + 1 ∨ coord e (i + 1) = coord e i - 1 := by
  have hm := (Topology.IsUpperSet.monotone_iff_continuous.mpr e.continuous).strictMono_of_injective
    e.injective
  rcases Int.emod_two_eq_zero_or_one i with h | h
  · exact (lt_def.mp (hm (show (⟨i⟩ : KhalimskyLine) < ⟨i + 1⟩ from
      lt_def.mpr ⟨h, Or.inl rfl⟩))).2
  have hl : (⟨i + 1⟩ : KhalimskyLine) < ⟨i⟩ := by
    rw [lt_def]
    change (i + 1) % 2 = 0 ∧ (i = i + 1 + 1 ∨ i = i + 1 - 1)
    omega
  have ht := (lt_def.mp (hm hl)).2
  change coord e i = coord e (i + 1) + 1 ∨ coord e i = coord e (i + 1) - 1 at ht
  omega

private theorem step (e : KhalimskyLine ≃ₜ KhalimskyLine) (i : ℤ) :
    coord e (i + 1 + 1) + coord e i = 2 * coord e (i + 1) := by
  have ne : coord e (i + 1 + 1) ≠ coord e i := by
    intro h
    have he : i + 1 + 1 = i := congrArg toInt (e.injective (toInt_injective h))
    omega
  have := adjacent e i
  have := adjacent e (i + 1)
  omega

/-- A homeomorphism is determined by the images of two consecutive points. -/
theorem determined_by_zero_one (e f : KhalimskyLine ≃ₜ KhalimskyLine)
    (h₀ : e ⟨0⟩ = f ⟨0⟩) (h₁ : e ⟨1⟩ = f ⟨1⟩) : e = f := by
  have he (i : ℤ) : coord e i = coord f i ∧ coord e (i + 1) = coord f (i + 1) := by
    induction i using Int.induction_on with
    | zero => exact ⟨congrArg toInt h₀, congrArg toInt h₁⟩
    | succ n ih =>
      have := step e n
      have := step f n
      omega
    | pred n ih =>
      have hl := step e (-(n : ℤ) - 1)
      have hr := step f (-(n : ℤ) - 1)
      rw [sub_add_cancel] at hl hr ⊢
      omega
  ext ⟨i⟩
  exact (he i).1

/-- Evaluation at the first two nonnegative integers embeds the group in a countable set. -/
theorem countableHomeomorphismGroup : CountableHomeomorphismGroup KhalimskyLine := by
  refine ⟨Function.Injective.countable (f := fun e : KhalimskyLine ≃ₜ KhalimskyLine ↦
    (e ⟨0⟩, e ⟨1⟩)) ?_⟩
  exact fun e f h ↦ determined_by_zero_one e f (congrArg Prod.fst h) (congrArg Prod.snd h)

private def shiftTwo : KhalimskyLine ≃ₜ KhalimskyLine where
  toFun x := ⟨x.toInt + 2⟩
  invFun x := ⟨x.toInt - 2⟩
  left_inv x := toInt_injective (add_sub_cancel_right _ _)
  right_inv x := toInt_injective (sub_add_cancel _ _)
  continuous_toFun := by
    apply Topology.IsUpperSet.monotone_iff_continuous.mp
    intro x y h
    simp only [le_def] at h ⊢
    omega
  continuous_invFun := by
    apply Topology.IsUpperSet.monotone_iff_continuous.mp
    intro x y h
    simp only [le_def] at h ⊢
    omega

/-- Translation by two has infinite order. -/
theorem not_torsionHomeomorphismGroup : ¬ TorsionHomeomorphismGroup KhalimskyLine := by
  intro h
  let f : KhalimskyLine → KhalimskyLine := shiftTwo
  have move (x : KhalimskyLine) : (f x).toInt = x.toInt + 2 := rfl
  have iter (n : ℕ) : (f^[n] ⟨0⟩).toInt = 2 * n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', move, ih]
      omega
  obtain ⟨n, hn, hi⟩ := h.out shiftTwo
  have he : (f^[n] ⟨0⟩).toInt = 0 := congrArg toInt (congrFun hi ⟨0⟩)
  rw [iter] at he
  omega

end TopologyByExample.KhalimskyLine
