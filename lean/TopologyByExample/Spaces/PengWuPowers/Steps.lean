/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Generators

/-!
# A common step for many independent oscillations

On cofinally many ordinals all row frequencies take a common integer step into a short
interval modulo one. At the same time the column phases lie in an interval of small diameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

/-- A step slightly larger than one n-plus-first of the circle. -/
def stepInterval (n : ℕ) : Set ℝ :=
  Ioo (4 * gap n) ((1 + gap n) / (n + 1 : ℝ))

theorem gap_mul (n : ℕ) : 4 * gap n * (n + 1 : ℝ) = 1 := by
  unfold gap
  field_simp

theorem stepInterval_nonempty (n : ℕ) : (stepInterval n).Nonempty := by
  apply nonempty_Ioo.mpr
  rw [lt_div_iff₀ (show 0 < (n + 1 : ℝ) by positivity), gap_mul]
  exact lt_add_of_pos_right _ (gap_pos n)

theorem exists_step (n : ℕ) (a : Ω) :
    ∃ p : ℕ, ∀ r : Fin n, ∃ m : ℤ, freq n a r * p - m ∈ stepInterval n := by
  let V := (fun x : ℝ ↦ (x : UnitAddCircle)) '' stepInterval n
  have ho : IsOpen V := QuotientAddGroup.isOpenMap_coe _ isOpen_Ioo
  let U := (univ : Set (Fin n)).pi fun _ ↦ V
  have hu : IsOpen U := isOpen_set_pi (toFinite univ) fun _ _ ↦ ho
  obtain ⟨x, hx⟩ := (stepInterval_nonempty n).image (fun x : ℝ ↦ (x : UnitAddCircle))
  have hn : U.Nonempty := ⟨fun _ ↦ x, fun _ _ ↦ hx⟩
  obtain ⟨_, h⟩ := uniformKronecker n _ (freq_independent_row a) U hu hn
  obtain ⟨p, _, hp⟩ := h 0
  rw [zero_add] at hp
  refine ⟨p, fun r ↦ ?_⟩
  obtain ⟨t, ht, he⟩ := hp r trivial
  change (t : UnitAddCircle) = p • (freq n a r : UnitAddCircle) at he
  have hmod : ((↑(freq n a r * p - t) : UnitAddCircle)) = 0 := by
    rw [AddCircle.coe_sub, mul_comm, ← nsmul_eq_mul, AddCircle.coe_nsmul, he]
    exact sub_self _
  obtain ⟨m, hm⟩ := (AddCircle.coe_eq_zero_iff _).mp hmod
  rw [zsmul_one] at hm
  exact ⟨m, by rwa [show freq n a r * p - m = t by linarith]⟩

/-- Thin simultaneously for the common step and the small interval of phases. -/
theorem common_step (n : ℕ) :
    ∃ X : Set Ω, (∀ γ, ∃ a ∈ X, γ < a) ∧ ∃ p : ℕ,
      (∀ a ∈ X, ∀ r : Fin n, ∃ m : ℤ, freq n a r * p - m ∈ stepInterval n) ∧
      ∀ b ∈ X, ∀ c ∈ X, phase n b - phase n c < gap n := by
  choose p hp using exists_step n
  let f (a : Ω) := (p a, ⌊phase n a / gap n⌋)
  obtain ⟨z, hz⟩ := exists_not_bddAbove_fiber
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ) f
  refine ⟨_, not_bddAbove_iff.mp hz, z.1, ?_, ?_⟩
  · intro a ha
    rw [← show p a = z.1 from congrArg Prod.fst ha.2]
    exact hp a
  intro b hb c hc
  have he : ⌊phase n b / gap n⌋ = ⌊phase n c / gap n⌋ :=
    congrArg Prod.snd ((show f b = z from hb.2).trans (Eq.symm hc.2))
  have ht := Int.lt_floor_add_one (phase n b / gap n)
  rw [he] at ht
  rw [← div_lt_one (gap_pos n), sub_div]
  linarith [Int.floor_le (phase n c / gap n)]

end TopologyByExample.PengWuPowers
