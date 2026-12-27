/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerConditions
public import TopologyByExample.Spaces.RayPowerSize
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Data.ENat.Lattice

/-!
# Orders used as alphabets for powers of closed rays

We distinguish the cofinality of the ordinals and their reversals,
the two countable cofinalities of the real line, and completeness
of the natural order with a last point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Cardinal Ordinal

theorem size_of_countable {A : Type} [Countable A] : #A ≤ 𝔠 :=
  Cardinal.mk_le_aleph0.trans aleph0_le_continuum

theorem uncountable_of_size {I : Type} (h : #I = 𝔠) : Uncountable I :=
  Cardinal.aleph0_lt_mk_iff.mp (h ▸ aleph0_lt_continuum)

theorem omega_size : #OmegaOne ≤ 𝔠 := by
  change #((ω₁ : Ordinal.{0}).ToType) ≤ 𝔠
  rw [Cardinal.mk_toType, Ordinal.card_omega]
  exact aleph_one_le_continuum

theorem reverse_omega_size : #OmegaOneᵒᵈ ≤ 𝔠 := omega_size

theorem omega_bounds (s : Set OmegaOne) (hs : s.Countable) : BddAbove s :=
  OmegaOne.bddAbove_of_countable hs

theorem reverse_omega_bounds (s : Set OmegaOneᵒᵈ) (hs : s.Countable) : BddBelow s :=
  OmegaOne.bddAbove_of_countable (s := s) hs

theorem real_cofinal : SmallCof ℝ := by
  refine ⟨_, countable_range (fun n : ℕ ↦ (n : ℝ)), fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_gt x
  exact ⟨_, mem_range_self n, hn.le⟩

theorem real_coinitial : SmallCoinit ℝ := by
  refine ⟨_, countable_range (fun n : ℕ ↦ -(n : ℝ)), fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_gt (-x)
  exact ⟨_, mem_range_self n, neg_le.mp hn.le⟩

theorem complete {A : Type} [CompleteLinearOrder A] (s : Set A) : ∃ a, IsLUB s a :=
  ⟨sSup s, isLUB_sSup s⟩

theorem not_reverse_with_top : ¬ WellFoundedGT ℕ∞ := by
  intro h
  obtain ⟨x, hx, hm⟩ := wellFounded_gt.has_min (Iio (⊤ : ℕ∞)) ⟨0, by simp⟩
  obtain ⟨n, rfl⟩ := ENat.ne_top_iff_exists.mp (ne_of_lt hx)
  exact hm _ (show (↑(n + 1) : ℕ∞) ∈ Iio ⊤ by simp)
    (show (n : ℕ∞) < ↑(n + 1) by exact_mod_cast Nat.lt_succ_self n)

end TopologyByExample.RayPowers
