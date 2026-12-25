/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Names
public import Mathlib.Probability.ProductMeasure
public import Mathlib.Probability.Distributions.Uniform
public import Mathlib.Topology.ClopenBox

/-!
# A tail estimate for the clopen codes of null sets

We use fair coin measure on Cantor space. Each piece at position `n` removes
at most `2⁻ⁿ` of the space. Thus `cost N = 2 · 2⁻ᴺ` is an upper bound on
the mass lost by removing any initial segment of the tail starting at `N`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open MeasureTheory Set Filter Topology

namespace TopologyByExample.Forcing.Preparation.Random

/-- Cantor space. -/
abbrev Bits := ℕ → Bool

/-- A fair coin on a single coordinate. -/
def coin : Measure Bool := Measure.uniformOfFinset Finset.univ

instance : IsProbabilityMeasure coin := by
  refine ⟨?_⟩
  simp [coin, Measure.uniformOfFinset_apply, ENNReal.div_self]

/-- The law of independent fair coin tosses. -/
def μ : Measure Bits := Measure.infinitePi fun _ ↦ coin

instance : IsProbabilityMeasure μ := by
  unfold μ
  infer_instance

/-- The clopen represented by a set of words of the same length. -/
def region (c : ClopenPiece) : Set Bits := {w | (fun i : Fin c.1 ↦ w i) ∈ c.2}

theorem region_clopen (c : ClopenPiece) : IsClopen (region c) :=
  (isClopen_discrete (c.2 : Set (Fin c.1 → Bool))).preimage
    (f := fun (w : Bits) (i : Fin c.1) ↦ w i) (continuous_pi fun i ↦ continuous_apply i.val)

/-- A specified word of length n has probability two to the power minus n. -/
theorem word_measure {n : ℕ} (v : Fin n → Bool) :
    μ.real {w : Bits | (fun j : Fin n ↦ w j) = v} = (2⁻¹ : ℝ) ^ n := by
  let a (k : ℕ) := if h : k < n then v ⟨k, h⟩ else false
  have hsub : {w : Bits | (fun j : Fin n ↦ w j) = v} ⊆
      Set.pi (Finset.range n) (fun k ↦ {a k}) := by
    intro w hw k hk
    have hkn := Finset.mem_range.mp hk
    change w k = a k
    rw [show a k = v ⟨k, hkn⟩ from dite_eq_left hkn]
    exact congrFun hw ⟨k, hkn⟩
  have hcoin (k : ℕ) : coin {a k} = 2⁻¹ := by
    simp [coin, Measure.uniformOfFinset_apply_singleton]
  have he := Set.Subset.antisymm hsub (by
    intro w hw
    funext j
    exact (show w j = a j from hw j (Finset.mem_range.mpr j.isLt)).trans
      (dite_eq_left j.isLt))
  rw [he]
  rw [measureReal_def, μ, Measure.infinitePi_pi _ fun _ _ ↦ measurableSet_singleton _]
  simp only [hcoin, Finset.prod_const, Finset.card_range, ENNReal.toReal_pow,
    ENNReal.toReal_inv, ENNReal.toReal_ofNat]

/-- Exact probability of the clopen represented by a finite set of words. -/
theorem region_measure (c : ClopenPiece) :
    μ.real (region c) = c.2.card * (2⁻¹ : ℝ) ^ c.1 := by
  let f (v : Fin c.1 → Bool) := {w : Bits | (fun j : Fin c.1 ↦ w j) = v}
  have he : region c = ⋃ v ∈ c.2, f v := by
    ext w
    simp [region, f]
  have hd : Set.PairwiseDisjoint (↑c.2) f := by
    intro x _ y _ h
    exact Set.disjoint_left.mpr fun _ hx hy => h (Eq.trans (Eq.symm hx) hy)
  have hm (v : Fin c.1 → Bool) (_ : v ∈ c.2) : MeasurableSet (f v) :=
    (measurableSet_singleton v).preimage
      (f := fun (w : Bits) (j : Fin c.1) => w j)
      (Measurable.of_eval fun j => measurable_pi_apply j.val)
  rw [he, measureReal_biUnion_finset hd hm]
  simp only [f, word_measure, Finset.sum_const, nsmul_eq_mul]

/-- A clopen in the n-th slot removes at most the fraction `2⁻ⁿ` of the space. -/
theorem piece_bound (n k : ℕ) :
    μ.real (region (piece n k).val) ≤ (2⁻¹ : ℝ) ^ n := by
  let c := (piece n k).val
  have h : (c.2.card : ℝ) * 2 ^ n ≤ 2 ^ c.1 := by exact_mod_cast (piece n k).property
  change μ.real (region c) ≤ _
  rw [region_measure, inv_pow, inv_pow, ← div_eq_mul_inv, ← one_div]
  exact (div_le_div_iff₀ (by positivity) (by positivity)).mpr (by simpa only [one_mul] using h)

/-- The tail budget of a single code, starting at position N. -/
def cost (N : ℕ) : ℝ := 2 * (2⁻¹ : ℝ) ^ N

theorem cost_pos (N : ℕ) : 0 < cost N := by unfold cost; positivity

/-- Finitely many tails can be made as cheap as desired. -/
theorem exists_threshold (N : ℕ) (k : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ M ≥ N, 4 * (k : ℝ) * cost M ≤ ε := by
  have hc : Tendsto cost atTop (𝓝 0) := by
    have h := tendsto_pow_atTop_nhds_zero_of_lt_one (r := (2⁻¹ : ℝ)) (by norm_num) (by norm_num)
    unfold cost
    simpa only [mul_zero] using h.const_mul (2 : ℝ)
  have h : Tendsto (fun n ↦ 4 * (k : ℝ) * cost n) atTop (𝓝 0) := by
    simpa only [mul_zero] using hc.const_mul (4 * (k : ℝ))
  exact ((eventually_ge_atTop N).and (h.eventually (ge_mem_nhds hε))).exists

/-- The pieces of x which a strengthening must avoid when increasing the threshold. -/
def strip (x : ℕ → ℕ) (N M : ℕ) : Set Bits :=
  ⋃ n ∈ Finset.Ico N M, region (piece n (x n)).val

theorem strip_clopen (x : ℕ → ℕ) (N M : ℕ) : IsClopen (strip x N M) :=
  isClopen_biUnion_finset fun _ _ ↦ region_clopen _

theorem strip_bound (x : ℕ → ℕ) {N M : ℕ} (h : N ≤ M) :
    μ.real (strip x N M) ≤ cost N := by
  unfold strip
  refine (measureReal_biUnion_finset_le _ _).trans ?_
  have he (n : ℕ) : (2⁻¹ : ℝ) ^ n = cost n - cost (n + 1) := by
    unfold cost
    rw [pow_succ]
    ring
  refine (Finset.sum_le_sum fun n (_ : n ∈ Finset.Ico N M) ↦
    (piece_bound n (x n)).trans_eq (he n)).trans ?_
  rw [Finset.sum_Ico_eq_sub _ h, Finset.sum_range_sub', Finset.sum_range_sub']
  linarith only [cost_pos M]

end TopologyByExample.Forcing.Preparation.Random
