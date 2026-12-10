/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Basic

/-!
# A weak-star continuous annihilator selection from a dense independent sequence

Pair the vectors of a dense independent sequence in a real normed space. A functional
with values `a` and `b` on a pair annihilates `b` times the first vector minus `a` times
the second. We sum these vectors with continuous scalar weights. The weight of pair `n`
is the positive part of one minus `n` times the sum of the absolute values on the preceding
pairs. The first pair on which the functional is nonzero has weight one. All sufficiently
late pairs have weight zero throughout a weak-star neighborhood of the functional.
Linear independence gives nonvanishing, and local finiteness gives norm continuity.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/


open Topology TopologicalSpace Set Function Filter Finset

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelection

noncomputable section
variable {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]

private abbrev star (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B] :
    TopologicalSpace (B →L[ℝ] ℝ) :=
  ⨅ b : B, TopologicalSpace.induced (fun u : B →L[ℝ] ℝ => u b) inferInstance
private abbrev X (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B] :=
  {u : B →L[ℝ] ℝ // u ≠ 0}

local instance : TopologicalSpace (X B) :=
  @instTopologicalSpaceSubtype (B →L[ℝ] ℝ) (· ≠ 0) (star B)

variable (v : ℕ → B)

private def eval (k : ℕ) (u : X B) : ℝ := u.val (v k)
private theorem cont_eval (k : ℕ) : Continuous (eval v k) := by
  let : TopologicalSpace (B →L[ℝ] ℝ) := star B
  let e : (B →L[ℝ] ℝ) → ℝ := fun u ↦ u (v k)
  have h : @Continuous _ _ (star B) _ e := continuous_iInf_dom (i := v k) continuous_induced_dom
  exact h.comp (@continuous_subtypeVal _ (star B) (· ≠ 0))

private def w (n : ℕ) (u : X B) : ℝ :=
  max 0 (1 - n * ∑ k ∈ range (2 * n), |eval v k u|)
private theorem cont_w (n : ℕ) : Continuous (w v n) := by
  apply continuous_const.max (continuous_const.sub (continuous_const.mul ?_))
  exact continuous_finsetSum (range (2 * n)) fun k _ ↦ (cont_eval v k).abs

private def coeff (k : ℕ) (u : X B) : ℝ :=
  if k % 2 = 0 then w v (k / 2) u * eval v (k + 1) u
  else -(w v (k / 2) u * eval v (k-1) u)
private theorem ceven (n : ℕ) (u : X B) :
    coeff v (2 * n) u = w v n u * eval v (2 * n + 1) u := by simp [coeff]
private theorem codd (n : ℕ) (u : X B) :
    coeff v (2 * n + 1) u = -(w v n u * eval v (2 * n) u) := by
  simp [coeff, show (2 * n + 1) / 2 = n by omega]
private theorem cont_coeff (k : ℕ) : Continuous (coeff v k) := by
  unfold coeff
  split_ifs
  · exact (cont_w v _).mul (cont_eval v _)
  · exact ((cont_w v _).mul (cont_eval v _)).neg

private theorem detects (hv : Dense (Submodule.span ℝ (Set.range v) : Set B)) (u : X B) :
    ∃ k, eval v k u ≠ 0 := by
  by_contra! h
  apply u.property
  apply ContinuousLinearMap.ext_on hv
  rintro _ ⟨i, rfl⟩
  exact h i

/-- In a neighborhood of any nonzero functional a single cutoff works for all later terms. -/
private theorem finite_near (hv : Dense (Submodule.span ℝ (Set.range v) : Set B)) (u : X B) :
    ∃ N : ℕ, ∀ᶠ z in 𝓝 u, ∀ k ≥ 2 * N, coeff v k z = 0 := by
  obtain ⟨i, hi⟩ := detects v hv u
  let r := |eval v i u| / 2
  have hr : 0 < r := half_pos (abs_pos.2 hi)
  obtain ⟨m, hm⟩ := exists_nat_gt (1 / r)
  have he : ∀ᶠ z in 𝓝 u, r < |eval v i z| :=
    ((cont_eval v i).abs.continuousAt).eventually (lt_mem_nhds (half_lt_self (abs_pos.2 hi)))
  refine ⟨max m (i + 1), ?_⟩
  filter_upwards [he] with z hz k hk
  have hmi : max m (i + 1) ≤ k / 2 := by omega
  have hi' : i < 2 * (k / 2) := by omega
  have hsum : |eval v i z| ≤ ∑ j ∈ range (2 * (k / 2)), |eval v j z| :=
    single_le_sum (fun j _ ↦ abs_nonneg (eval v j z)) (mem_range.2 hi')
  have hmr : 1 < (m : ℝ) * r := (div_lt_iff₀ hr).1 hm
  have hwi : 1 ≤ (k / 2 : ℕ) * ∑ j ∈ range (2 * (k / 2)), |eval v j z| := by
    calc
      1 ≤ (m : ℝ) * r := hmr.le
      _ ≤ ((k / 2 : ℕ) : ℝ) * _ :=
        mul_le_mul (by exact_mod_cast (le_max_left _ _).trans hmi)
          (hz.le.trans hsum) hr.le (by positivity)
  have hw : w v (k / 2) z = 0 := max_eq_left (sub_nonpos.2 hwi)
  simp [coeff, hw]

private def selector (u : X B) : B := ∑' k : ℕ, coeff v k u • v k

private theorem continuous_selector (hv : Dense (Submodule.span ℝ (Set.range v) : Set B)) :
    Continuous (selector v) := by
  rw [continuous_iff_continuousAt]
  intro u
  obtain ⟨N, hN⟩ := finite_near v hv u
  have h : Continuous (fun z ↦ ∑ k ∈ range (2 * N), coeff v k z • v k) :=
    continuous_finsetSum _ fun k _ ↦ (cont_coeff v k).smul continuous_const
  refine h.continuousAt.congr_of_eventuallyEq ?_
  filter_upwards [hN] with z hz
  exact tsum_eq_sum fun k hk ↦ by
    rw [hz _ (Nat.le_of_not_gt (fun h ↦ hk (mem_range.2 h))), zero_smul]

private theorem ann_partial (N : ℕ) (u : X B) :
    u.val (∑ k ∈ range (2 * N), coeff v k u • v k) = 0 := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Nat.mul_succ, Finset.sum_range_succ, Finset.sum_range_succ, map_add, map_add, ih]
    simp only [ContinuousLinearMap.map_smul, smul_eq_mul, ceven, codd, eval]
    ring

/-- The first pair detected by the functional has a nonzero coefficient on the partner vector. -/
private theorem pointwise (hi : LinearIndependent ℝ v)
    (hd : Dense (Submodule.span ℝ (Set.range v) : Set B)) (u : X B) :
    selector v u ≠ 0 ∧ u.val (selector v u) = 0 := by
  classical
  obtain ⟨N, hN⟩ := finite_near v hd u
  let h := detects v hd u
  let j := Nat.find h
  let n := j / 2
  let M := max N (j + 2)
  have trunc : selector v u = ∑ k ∈ range (2 * M), coeff v k u • v k := tsum_eq_sum fun k hk ↦ by
    have h' := hN.self_of_nhds k (show 2 * N ≤ k by
      have h'' : 2 * M ≤ k := Nat.le_of_not_gt (fun h ↦ hk (mem_range.2 h))
      exact (Nat.mul_le_mul_left _ (le_max_left _ _)).trans h'')
    rw [h', zero_smul]
  rw [trunc]
  refine ⟨?_, ann_partial ..⟩
  intro he
  have hj : eval v j u ≠ 0 := Nat.find_spec h
  have hw : w v n u = 1 := by
    have zero : (∑ k ∈ range (2 * n), |eval v k u|) = 0 := sum_eq_zero fun k hk ↦ by
      rw [not_ne_iff.1 (Nat.find_min h (show k < j by
        have := mem_range.1 hk
        dsimp [n] at this
        omega)), abs_zero]
    simp [w, zero]
  have hcoeff := linearIndependent_iff'.1 hi _ _ he
  have h0 := hcoeff (2 * n) (mem_range.2 (by dsimp [n, M]; omega))
  have h1 := hcoeff (2 * n + 1) (mem_range.2 (by dsimp [n, M]; omega))
  rw [ceven, hw, one_mul] at h0
  rw [codd, hw, one_mul, neg_eq_zero] at h1
  rcases (show j = 2 * n ∨ j = 2 * n + 1 by dsimp [n]; omega) with e | e
  · exact hj (e ▸ h1)
  · exact hj (e ▸ h0)

/-- A dense independent sequence yields a norm-continuous, nowhere-zero choice from the
kernels on the punctured weak-star dual. -/
public theorem selector_of_dense_independent (hi : LinearIndependent ℝ v)
    (hd : Dense (Submodule.span ℝ (Set.range v) : Set B)) :
    let tWeakStar : TopologicalSpace (B →L[ℝ] ℝ) :=
      ⨅ b : B, TopologicalSpace.induced (fun u : B →L[ℝ] ℝ => u b) inferInstance
    let X : Type := {u : B →L[ℝ] ℝ // u ≠ 0}
    let tX : TopologicalSpace X := @instTopologicalSpaceSubtype (B →L[ℝ] ℝ) (· ≠ 0) tWeakStar
    ∃ f : X → B, @Continuous X B tX _ f ∧ ∀ u : X, f u ≠ 0 ∧ u.val (f u) = 0 :=
  ⟨selector v, continuous_selector v hd, pointwise v hi hd⟩

end
end TopologyByExample.OpenProblems.Solutions.MichaelSelection
