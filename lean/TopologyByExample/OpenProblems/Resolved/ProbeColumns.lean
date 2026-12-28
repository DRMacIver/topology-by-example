/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProbeCenter
public import TopologyByExample.OpenProblems.Resolved.ProbeLattice
import Mathlib.Tactic.Positivity

/-!
# Columns and their weighted probe topology

A column is a finite list of central vectors. For each probe separately
take the supremum of the absolute values of its readings, multiplied
at coordinate n by n+1. These seminorms give a topology in which every
convergent sequence is eventually constant.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Probe

/-- The column group. -/
abbrev F := ℕ →₀ Z

/-- Bounded sequences, with the supremum norm. -/
abbrev D := lp (fun _ : ℕ ↦ ℝ) ⊤

theorem bounded (y : F) (i : I) :
    Memℓp (fun n ↦ weight n * (probe i (y n) : ℝ)) ⊤ := by
  let f (n : ℕ) := ‖weight n * (probe i (y n) : ℝ)‖
  apply memℓp_infty
  refine (((y.support.finite_toSet.image f).insert 0).bddAbove).mono ?_
  rintro _ ⟨n, rfl⟩
  by_cases h : n ∈ y.support
  · exact Or.inr (mem_image_of_mem f h)
  · exact Or.inl (by simp [Finsupp.notMem_support_iff.mp h])

/-- Weighted observation of the column. -/
def scan : F →+ (I → D) where
  toFun y i := ⟨_, bounded y i⟩
  map_zero' := by
    funext i
    apply lp.ext
    funext n
    change weight n * (probe i ((0 : F) n) : ℝ) = 0
    simp
  map_add' y z := by
    funext i
    apply lp.ext
    funext n
    change weight n * (probe i ((y + z) n) : ℝ) = weight n * (probe i (y n) : ℝ) +
      weight n * (probe i (z n) : ℝ)
    rw [Finsupp.add_apply, map_add, Rat.cast_add, mul_add]

theorem scan_apply (y : F) (i : I) (n : ℕ) :
    scan y i n = weight n * (probe i (y n) : ℝ) := rfl

/-- Each probe measures a column in the weighted supremum norm. -/
scoped instance : TopologicalSpace F := .induced scan inferInstance

theorem scan_emb : IsEmbedding scan := by
  refine ⟨⟨rfl⟩, fun y z h ↦ ?_⟩
  ext n : 1
  apply probes_injective
  funext i
  have he : scan y i n = scan z i n := by rw [h]
  rw [scan_apply, scan_apply] at he
  exact Rat.cast_injective (α := ℝ) (mul_left_cancel₀ (weight_pos n).ne' he)

scoped instance : T2Space F := scan_emb.t2Space
scoped instance : IsTopologicalAddGroup F := scan_emb.toIsInducing.isTopologicalAddGroup scan

theorem scan_cont (i : I) : Continuous (fun y ↦ scan y i) :=
  (continuous_apply i).comp scan_emb.continuous

theorem entry_cont (n : ℕ) : Continuous (fun y : F ↦ y n) := by
  apply values_emb.continuous_iff.mpr
  apply continuous_pi
  intro i
  apply Rat.isEmbedding_coe_real.continuous_iff.mpr
  have h : Continuous (fun y ↦ scan y i n) :=
    (lp.lipschitzWith_one_eval ⊤ n).continuous.comp (scan_cont i)
  exact (h.div_const (weight n)).congr fun y ↦ mul_div_cancel_left₀ _ (weight_pos n).ne'

theorem read_le (y : F) (i : I) (n : ℕ) : ‖(probe i (y n) : ℝ)‖ ≤ ‖scan y i‖ := by
  refine le_trans ?_ (lp.norm_apply_le_norm (by simp : (⊤ : ENNReal) ≠ 0) (scan y i) n)
  rw [scan_apply, norm_mul, Real.norm_eq_abs (weight n), abs_of_pos (weight_pos n)]
  exact le_mul_of_one_le_left (norm_nonneg _) (by unfold weight; simp)

/-- Every sequence converging to zero in the column group is eventually zero. -/
theorem eventually_zero_F {u : ℕ → F} (hu : Tendsto u atTop (𝓝 0)) :
    ∀ᶠ n in atTop, u n = 0 := by
  classical
  have h (n : ℕ) : ∃ k, u n k = 0 → u n = 0 := by
    by_contra! hn
    exact (hn 0).2 (Finsupp.ext fun k ↦ (hn k).1)
  choose k hk using h
  have ht : Tendsto (fun n ↦ u n (k n)) atTop (𝓝 0) := by
    apply values_emb.tendsto_nhds_iff.mpr
    rw [map_zero]
    apply tendsto_pi_nhds.mpr
    intro i
    apply Rat.isEmbedding_coe_real.tendsto_nhds_iff.mpr
    simp only [Pi.zero_apply, Rat.cast_zero]
    have hs : Tendsto (fun n ↦ scan (u n) i) atTop (𝓝 0) := by
      have h := ((scan_cont i).tendsto 0).comp hu
      rw [map_zero, Pi.zero_apply] at h
      exact h
    exact squeeze_zero_norm (fun n ↦ read_le (u n) i (k n))
      (tendsto_zero_iff_norm_tendsto_zero.mp hs)
  exact (eventually_zero_Z ht).mono hk

end TopologyByExample.OpenProblems.Resolved.Probe
