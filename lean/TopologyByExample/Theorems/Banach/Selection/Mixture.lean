/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Cantor
import Mathlib.Topology.Algebra.InfiniteSum.Module
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-!
# Countable convex combinations in a convex Gδ

A convex Gδ contains the sum of any absolutely convergent countable
convex combination of its points. Take the barycentre of a finite
prefix carrying over half the mass and apply the two-subseries lemma
to the remaining tail, doubled and recentered at this barycentre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {Y : Set E}

/-- Use the remaining weight at the anchor point of a finite mixture. -/
theorem add_sum_smul_sub_mem {ι : Type*} (hY : Convex ℝ Y) {p : E} (hp : p ∈ Y)
    {v : ι → E} {a : ι → ℝ} {s : Finset ι} (ha : ∀ i ∈ s, 0 ≤ a i)
    (hs : ∑ i ∈ s, a i ≤ 1) (hv : ∀ i ∈ s, v i ∈ Y) :
    p + ∑ i ∈ s, a i • (v i - p) ∈ Y := by
  rcases (Finset.sum_nonneg ha).eq_or_lt with he | ht
  · have hz := (Finset.sum_eq_zero_iff_of_nonneg ha).mp he.symm
    rw [Finset.sum_eq_zero (fun i hi ↦ by rw [hz i hi, zero_smul]), add_zero]
    exact hp
  have hm := hY (hY.centerMass_mem ha ht hv) hp ht.le (sub_nonneg.mpr hs) (by ring)
  rw [Finset.centerMass, smul_inv_smul₀ ht.ne'] at hm
  simp_rw [smul_sub, Finset.sum_sub_distrib, ← Finset.sum_smul]
  convert hm using 1
  module

variable [CompleteSpace E]

/-- Absolute convergence suffices for a countable convex combination of
points of a convex Gδ to belong to the set. -/
theorem countable_convex_combination_mem (hY : Convex ℝ Y) (hG : IsGδ Y)
    {a : ℕ → ℝ} {v : ℕ → E} (ha : ∀ n, 0 ≤ a n) (h₁ : HasSum a 1)
    (hv : ∀ n, v n ∈ Y) (hw : Summable fun n ↦ ‖a n • v n‖) :
    ∑' i, a i • v i ∈ Y := by
  obtain ⟨n, hn⟩ := (h₁.tendsto_sum_nat.eventually
    (lt_mem_nhds (show (1 / 2 : ℝ) < 1 by norm_num))).exists
  let S := Finset.range n
  have hpos : 0 < ∑ i ∈ S, a i := lt_trans (by norm_num : (0 : ℝ) < 1 / 2) hn
  let p := S.centerMass a v
  have hp : p ∈ Y := hY.centerMass_mem (fun i _ ↦ ha i) hpos (fun i _ ↦ hv i)
  have he : (∑ i ∈ S, a i) • p = ∑ i ∈ S, a i • v i := by
    unfold p
    rw [Finset.centerMass, smul_inv_smul₀ hpos.ne']
  let w (i : ℕ) := (2 * a (i + n)) • (v (i + n) - p)
  have ht := (hasSum_nat_add_iff' n).mpr h₁
  have hwt : Summable fun i ↦ ‖w i‖ := by
    have hs := (summable_nat_add_iff n).mpr hw
    refine Summable.of_nonneg_of_le (fun _ ↦ norm_nonneg _) ?_
      ((hs.add (ht.summable.mul_right ‖p‖)).mul_left 2)
    intro i
    simp only [w, norm_smul, Real.norm_eq_abs, abs_of_nonneg (ha _),
      abs_of_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) (ha _))]
    rw [mul_assoc, ← mul_add]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
      (norm_sub_le _ _) (ha _)) (by norm_num)
  have hm (s : Finset ℕ) : p + ∑ i ∈ s, w i ∈ Y := by
    refine add_sum_smul_sub_mem hY hp (v := fun i ↦ v (i + n))
      (a := fun i ↦ 2 * a (i + n)) (fun i _ ↦ mul_nonneg (by norm_num) (ha _)) ?_
      (fun i _ ↦ hv _)
    rw [← Finset.mul_sum]
    have hb := ht.summable.sum_le_tsum s (fun i _ ↦ ha _)
    rw [ht.tsum_eq] at hb
    change (1 / 2 : ℝ) < ∑ i ∈ Finset.range n, a i at hn
    linarith
  have hz := half_tsum_mem_of_finset hY hG hwt hm
  have hs := (hasSum_nat_add_iff' n).mpr hw.of_norm.hasSum
  have hsum := (hs.sub (ht.smul_const p)).const_smul (2 : ℝ)
  have heq : ∑' i, w i = (2 : ℝ) •
      (((∑' i, a i • v i) - ∑ i ∈ S, a i • v i) - (1 - ∑ i ∈ S, a i) • p) := by
    convert hsum.tsum_eq using 1
    exact tsum_congr fun i ↦ by simp only [w, mul_smul, smul_sub]
  rw [heq, ← he] at hz
  convert hz using 1
  module

/-- Mixtures of bounded sequences with the unused weight placed at an
anchor point. -/
theorem add_tsum_smul_sub_mem (hY : Convex ℝ Y) (hG : IsGδ Y)
    {p : E} (hp : p ∈ Y) {a : ℕ → ℝ} {v : ℕ → E} (ha : ∀ n, 0 ≤ a n)
    (hs : Summable a) (h₁ : ∑' i, a i ≤ 1) (hv : ∀ n, v n ∈ Y) {R : ℝ}
    (hb : ∀ n, ‖v n‖ ≤ R) :
    p + ∑' i, a i • (v i - p) ∈ Y := by
  let b : ℕ → ℝ := Nat.rec (1 - ∑' i, a i) (fun n _ ↦ a n)
  let z : ℕ → E := Nat.rec p (fun n _ ↦ v n)
  have hb' (n : ℕ) : 0 ≤ b n := by
    cases n with
    | zero => exact sub_nonneg.mpr h₁
    | succ n => exact ha n
  have hz (n : ℕ) : z n ∈ Y := by
    cases n with
    | zero => exact hp
    | succ n => exact hv n
  have hsum : HasSum b 1 := by
    rw [← hasSum_nat_add_iff' 1, Finset.sum_range_one]
    change HasSum a (1 - (1 - ∑' i, a i))
    rw [sub_sub_cancel]
    exact hs.hasSum
  have hn : Summable fun i ↦ ‖a i • v i‖ := by
    refine Summable.of_nonneg_of_le (fun _ ↦ norm_nonneg _) ?_ (hs.mul_right R)
    intro i
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (ha i)]
    exact mul_le_mul_of_nonneg_left (hb i) (ha i)
  have hw : Summable fun i ↦ ‖b i • z i‖ := (summable_nat_add_iff 1).mp hn
  have hm := countable_convex_combination_mem hY hG hb' hsum hz hw
  rw [hw.of_norm.tsum_eq_zero_add] at hm
  change ((1 - ∑' i, a i) • p + ∑' i, a i • v i) ∈ Y at hm
  have hts := hn.of_norm.tsum_sub (hs.smul_const p)
  simp_rw [smul_sub]
  rw [hts, hs.tsum_smul_const]
  convert hm using 1
  module

end TopologyByExample.Banach
