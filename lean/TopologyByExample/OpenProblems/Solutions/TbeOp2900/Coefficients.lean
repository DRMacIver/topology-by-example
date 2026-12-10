/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
import Mathlib.Tactic

/-!
# Speeds for a finite family of points with ordered heights

An extremal coordinate determines a cut between the heights of any two points
realizing the diameter in that coordinate. Counting the cuts gives a bounded
family of speeds for which the lower endpoint moves at least twice as fast.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

private theorem exists_cut {ι : Type*} [Finite ι] [Nonempty ι] (f t : ι → ℝ) :
    ∃ u : ι, (∀ i, f u ≤ f i) ∧ ∀ i, f i = f u → t i ≤ t u := by
  classical
  let _ := Fintype.ofFinite ι
  obtain ⟨a, -, ha⟩ := Finset.univ.exists_min_image f Finset.univ_nonempty
  let M := Finset.univ.filter (fun i => f i = f a)
  have haM : a ∈ M := by simp [M]
  obtain ⟨u, hu, hut⟩ := M.exists_max_image t ⟨a, haM⟩
  have he : f u = f a := (Finset.mem_filter.mp hu).2
  refine ⟨u, fun i => he ▸ ha i (Finset.mem_univ _), fun i hi => hut i ?_⟩
  simpa [M] using hi.trans he

/-- Speeds bounded in terms of the number of coordinates, doubling across each active pair
of distinct heights and vanishing at the top. -/
theorem exists_velocity {ι L : Type*} [Finite ι] [Nonempty ι] [Fintype L]
    (t : ι → ℝ) (F : L → ι → ℝ) (d : ι → ι → ℝ) (D : ℝ)
    (ht : ∀ i, t i ≤ 1) (hbound : ∀ l i j, F l j - F l i ≤ D)
    (hatt : ∀ i j, d i j = D → ∃ l, |F l i - F l j| = D)
    (horient : ∀ l i j, t i < t j → F l i - F l j < D) :
    ∃ v : ℝ → ℝ, v 1 = 0 ∧
      (∀ s, 0 ≤ v s ∧ v s ≤ (2 : ℝ) ^ (2 * Fintype.card L)) ∧
      (∀ s, s ≠ 1 → 1 ≤ v s) ∧
      ∀ i j, t i < t j → d i j = D → 2 * v (t j) ≤ v (t i) := by
  classical
  choose u hmin hmax using fun l => exists_cut (F l) t
  let ranks (s : ℝ) : Finset (Bool × L) :=
    Finset.univ.filter (fun z => if z.1 then s ≤ t (u z.2) else s < t (u z.2))
  let v (s : ℝ) : ℝ := if s = 1 then 0 else 2 ^ (ranks s).card
  refine ⟨v, by simp [v], ?_, ?_, ?_⟩
  · intro s
    by_cases hs : s = 1
    · simp [v, hs]
    · have hc : (ranks s).card ≤ 2 * Fintype.card L := by
        simpa using Finset.card_le_univ (ranks s)
      simp only [v, ite_eq_right hs]
      exact ⟨by positivity, pow_le_pow_right₀ (by norm_num) hc⟩
  · intro s hs
    simp only [v, ite_eq_right hs]
    exact one_le_pow₀ (by norm_num)
  · intro i j hij hd
    have hi : t i ≠ 1 := ne_of_lt (hij.trans_le (ht j))
    by_cases hj : t j = 1
    · simp [v, hi, hj]
    obtain ⟨l, hl⟩ := hatt i j hd
    have hjump : F l j - F l i = D := by
      rcases le_total 0 (F l i - F l j) with hp | hn
      · rw [abs_of_nonneg hp] at hl
        exact ((horient l i j hij).ne hl).elim
      · rw [abs_of_nonpos hn] at hl
        linarith
    have hmin_i : F l i = F l (u l) :=
      le_antisymm (by linarith [hbound l (u l) j]) (hmin l i)
    have hcut_i := hmax l i hmin_i
    have hcut_j : t (u l) ≤ t j := by
      by_contra! h
      linarith [horient l j (u l) h]
    have hsub : ranks (t j) ⊆ ranks (t i) := by
      rintro ⟨b, k⟩ hb
      cases b <;> simp [ranks] at hb ⊢ <;> linarith
    have hproper : ranks (t j) ⊂ ranks (t i) := by
      apply (Finset.ssubset_iff_of_subset hsub).2
      rcases lt_or_eq_of_le hcut_j with h | h
      · exact ⟨(true, l), by simpa [ranks] using hcut_i, by simpa [ranks] using h⟩
      · exact ⟨(false, l), by simpa [ranks, h] using hij, by simp [ranks, h]⟩
    have hc := Finset.card_lt_card hproper
    simp only [v, ite_eq_right hi, ite_eq_right hj]
    calc
      2 * (2 : ℝ) ^ (ranks (t j)).card = 2 ^ ((ranks (t j)).card + 1) := by ring
      _ ≤ _ := pow_le_pow_right₀ (by norm_num) hc

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
