/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.UniformWeight

/-!
# Deleting a divergent sum of fractions of finite blocks

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set
open TopologicalSpace

open scoped NNReal ENNReal
namespace Blocks

/-- Disjoint blocks with a prescribed sequence of sizes. -/
abbrev Point (b : ℕ → ℕ) := Σ n, Fin (b n)

variable {b : ℕ → ℕ}

/-- Positions in block n selected by A. -/
def part (A : Set (Point b)) (n : ℕ) : Set (Fin (b n)) := {i | ⟨n, i⟩ ∈ A}

/-- The total of the selected fractions of the blocks. -/
noncomputable def fractions (A : Set (Point b)) : ℝ≥0∞ :=
  ∑' n, ((part A n).ncard : ℝ≥0∞) / b n

/-- Each nonempty block carries one unit of weight. -/
noncomputable def unitWeight (x : Point b) : ℝ≥0 := (b x.1 : ℝ≥0)⁻¹

theorem weight_eq (hb : ∀ n, 0 < b n) (A : Set (Point b)) :
    weight unitWeight A = fractions A := by
  classical
  rw [weight, tsum_subtype A (fun x ↦ (unitWeight x : ℝ≥0∞)), tsum_sigma', fractions]
  refine tsum_congr fun n ↦ ?_
  have he : (fun i : Fin (b n) ↦ A.indicator (fun x ↦ (unitWeight x : ℝ≥0∞)) ⟨n, i⟩) =
      (part A n).indicator (fun _ ↦ (b n : ℝ≥0∞)⁻¹) := by
    funext i
    by_cases hi : (⟨n, i⟩ : Point b) ∈ A
    · simp [part, indicator, hi, unitWeight, ENNReal.coe_inv (Nat.cast_ne_zero.mpr (hb n).ne')]
    · simp [part, indicator, hi]
  rw [he, ← tsum_subtype, tsum_fintype, Finset.sum_const, Finset.card_univ,
    Set.fintypeCard_eq_ncard, nsmul_eq_mul, div_eq_mul_inv]

theorem fractions_univ (hb : ∀ n, 0 < b n) :
    fractions (univ : Set (Point b)) = ∞ := by
  rw [fractions, ← ENNReal.tsum_const_eq_top_of_ne_zero (α := ℕ) (one_ne_zero : (1 : ℝ≥0∞) ≠ 0)]
  refine tsum_congr fun n ↦ ?_
  rw [show part (univ : Set (Point b)) n = univ from rfl, ncard_univ, Nat.card_fin]
  exact ENNReal.div_self (Nat.cast_ne_zero.mpr (hb n).ne') (ENNReal.natCast_ne_top _)

/-- Deleting a set with divergent sum of block fractions while meeting
every candidate requirement in a countable family. -/
theorem simultaneous {ι : Type*} [Countable ι] (hb : ∀ n, 0 < b n)
    {X : ι → Type*} [∀ i, TopologicalSpace (X i)] [∀ i, PolishSpace (X i)]
    [∀ i, BiconnectedSpace (X i)] (f : ∀ i, Labelling (Point b) (X i)) (whole : ι → Bool)
    (h : ∀ i D, fractions D ≠ ∞ → Retains (whole i) ((f i).marked D)ᶜ) :
    ∃ B, fractions B = ∞ ∧ ∀ i, Retains (whole i) ((f i).marked B)ᶜ := by
  have hw := (weight_eq hb univ).trans (fractions_univ hb)
  obtain ⟨B, _, hi, hh⟩ := simultaneous_weight unitWeight countable_univ hw f whole
    (fun i D _ hd ↦ h i D (by rwa [weight_eq hb D] at hd))
  exact ⟨B, (weight_eq hb B).symm.trans hi, hh⟩

/-- When every block has at least two points, divergent total does not
force inclusion of any entire block. -/
theorem exists_no_whole (hb : ∀ n, 2 ≤ b n) :
    ∃ B : Set (Point b), fractions B = ∞ ∧ ∀ n, part B n ≠ univ := by
  let E := {x : Point b | x.2.val = 0}
  have hp (n : ℕ) : 0 < b n := lt_of_lt_of_le (by decide : 0 < 2) (hb n)
  by_cases h : fractions E = ∞
  · refine ⟨E, h, fun n he ↦ ?_⟩
    have ht : (⟨1, hb n⟩ : Fin (b n)) ∈ part E n := he.symm ▸ mem_univ _
    exact one_ne_zero (α := ℕ) ht
  · have hi : ¬(weightIdeal unitWeight).small (univ : Set (Point b)) :=
      not_not.mpr ((weight_eq hp univ).trans (fractions_univ hp))
    have he : (weightIdeal unitWeight).small E := by
      change weight unitWeight E ≠ ∞
      rwa [weight_eq hp]
    have hd : weight unitWeight Eᶜ = ∞ := not_not.mp (by
      rw [compl_eq_univ_sdiff]
      exact (weightIdeal unitWeight).positive_sdiff hi he)
    refine ⟨Eᶜ, (weight_eq hp _).symm.trans hd, fun n heq ↦ ?_⟩
    have ht : (⟨0, hp n⟩ : Fin (b n)) ∈ part Eᶜ n := heq.symm ▸ mem_univ _
    exact ht rfl

end Blocks

end TopologyByExample.WeightedRemoval
