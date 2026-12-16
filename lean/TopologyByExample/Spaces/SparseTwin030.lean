/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Perfect
public import TopologyByExample.Spaces.SparseTwin013

/-!
# `TopologyByExample.Spaces.SparseTwin030`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ErdosMonotone
section _Consolidated_001

/-!
# Monotone convergence in the real Hilbert sequence space

This supplies the convergence step in the boundary argument for Erdős space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- Squared norms of real ℓ² sequences are sums of coordinate squares. -/
theorem norm_sq_eq_tsum (x : Ambient) : ‖x‖ ^ 2 = ∑' i, ‖x i‖ ^ 2 := by
  simpa using lp.norm_rpow_eq_tsum (by norm_num : 0 < (2 : ℝ≥0∞).toReal) x

/-- Pointwise convergence dominated by a nonnegative ℓ² limit is norm convergence. -/
theorem tendsto_of_nonneg_le_limit (u : ℕ → Ambient) (x : Ambient)
    (h₀ : ∀ n i, 0 ≤ u n i) (hle : ∀ n i, u n i ≤ x i)
    (hlim : ∀ i, Tendsto (fun n ↦ u n i) atTop (𝓝 (x i))) :
    Tendsto u atTop (𝓝 x) := by
  have hsum : Summable (fun i ↦ ‖x i‖ ^ 2) := by
    simpa using (lp.memℓp x).summable (by norm_num : 0 < (2 : ℝ≥0∞).toReal)
  have hs : Tendsto (fun n ↦ ∑' i, ‖u n i - x i‖ ^ 2) atTop (𝓝 0) := by
    simpa using tendsto_tsum_of_dominated_convergence hsum
      (g := fun _ ↦ (0 : ℝ))
      (fun i ↦ by simpa using ((hlim i).sub_const (x i)).norm.pow 2)
      (.of_forall fun n i ↦ by
        have hx : 0 ≤ x i := (h₀ n i).trans (hle n i)
        simp only [Real.norm_eq_abs, abs_pow, sq_abs]
        nlinarith [h₀ n i, hle n i])
  have hn : Tendsto (fun n ↦ ‖u n - x‖ ^ 2) atTop (𝓝 0) := by
    simpa only [norm_sq_eq_tsum, lp.coeFn_sub, Pi.sub_apply] using hs
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  simpa only [Real.sqrt_sq_eq_abs, abs_norm, Real.sqrt_zero] using hn.sqrt

/-- Nonnegative, coordinatewise increasing, norm-bounded sequences converge in ℓ². -/
theorem exists_limit_of_monotone_bounded (u : ℕ → Ambient)
    (h₀ : ∀ n i, 0 ≤ u n i) (hmono : ∀ i, Monotone (fun n ↦ u n i))
    (C : ℝ) (hC : ∀ n, ‖u n‖ ≤ C) :
    ∃ x : Ambient, Tendsto u atTop (𝓝 x) ∧ ‖x‖ ≤ C ∧
      (∀ i, 0 ≤ x i) ∧ (∀ n i, u n i ≤ x i) := by
  have hb : ∀ i, BddAbove (range (fun n ↦ u n i)) := by
    intro i
    refine ⟨C, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact (le_abs_self _).trans ((lp.norm_apply_le_norm (by norm_num) (u n) i).trans (hC n))
  let f : ℕ → ℝ := fun i ↦ ⨆ n, u n i
  have hf : ∀ i, Tendsto (fun n ↦ u n i) atTop (𝓝 (f i)) :=
    fun i ↦ tendsto_atTop_ciSup (hmono i) (hb i)
  have hb' : Bornology.IsBounded (range u) :=
    isBounded_iff_forall_norm_le.mpr ⟨C, by rintro _ ⟨n, rfl⟩; exact hC n⟩
  let x : Ambient := ⟨f, lp.memℓp_of_tendsto hb' (tendsto_pi_nhds.mpr hf)⟩
  have hle : ∀ n i, u n i ≤ x i := fun n i ↦ (hmono i).ge_of_tendsto (hf i) n
  refine ⟨x, tendsto_of_nonneg_le_limit u x h₀ hle hf, ?_, ?_, hle⟩
  · exact lp.norm_le_of_tendsto (.of_forall hC) (tendsto_pi_nhds.mpr hf)
  · intro i
    exact (h₀ 0 i).trans (hle 0 i)

/-- Coordinates of an ℓ² sequence tend to zero. -/
theorem tendsto_coordinate_zero (x : Ambient) : Tendsto x atTop (𝓝 0) := by
  have hs : Summable (fun i ↦ ‖x i‖ ^ 2) := by
    simpa using (lp.memℓp x).summable (by norm_num : 0 < (2 : ℝ≥0∞).toReal)
  have h := hs.tendsto_atTop_zero.sqrt
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  simpa only [Real.sqrt_sq_eq_abs, abs_norm, Real.sqrt_zero] using h

/-- Changing one coordinate by an amount tending to zero is a vanishing norm perturbation. -/
theorem tendsto_single_zero (a : ℕ → ℝ) (ha : Tendsto a atTop (𝓝 0)) :
    Tendsto (fun n ↦ lp.single (E := fun _ : ℕ ↦ ℝ) 2 n (a n)) atTop (𝓝 (0 : Ambient)) := by
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  simpa only [lp.norm_single (by norm_num : (0 : ℝ≥0∞) < 2), norm_zero] using ha.norm

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ErdosBoundaryStep
section _Consolidated_002

/-!
# The coordinate step in the Erdős boundary construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- Replace a zero coordinate with a positive reciprocal. -/
def insertReciprocal (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0)
    (n : ℕ) : CompleteErdos :=
  ⟨x.val + lp.single 2 i (1 / ((n : ℝ) + 1)), by
    intro j
    by_cases hj : i = j
    · subst j
      simpa only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_same, hi, zero_add]
        using (show (1 / ((n : ℝ) + 1)) ∈ coordinates from Or.inr ⟨n, rfl⟩)
    · simpa only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_of_ne (Ne.symm hj),
        add_zero] using x.property j⟩

/-- The inserted coordinate has its prescribed value. -/
theorem insertReciprocal_at (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0) (n : ℕ) :
    (insertReciprocal x i hi n).val i = 1 / ((n : ℝ) + 1) := by
  simp [insertReciprocal, hi]

/-- All other coordinates are unchanged. -/
theorem insertReciprocal_away (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0)
    (n j : ℕ) (hj : j ≠ i) : (insertReciprocal x i hi n).val j = x.val j := by
  simp [insertReciprocal, lp.single_apply, Ne.symm hj]

/-- Small reciprocal insertions converge to the original point in norm. -/
theorem tendsto_insertReciprocal (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0) :
    Tendsto (insertReciprocal x i hi) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  have h := (lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 2) i).continuous
    |>.continuousAt.tendsto.comp (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  simpa [insertReciprocal] using tendsto_const_nhds.add h

/-- An open neighbourhood admits some reciprocal insertion at a zero coordinate. -/
theorem exists_insertReciprocal_mem {U : Set CompleteErdos} (hU : IsOpen U)
    (x : CompleteErdos) (hx : x ∈ U) (i : ℕ) (hi : x.val i = 0) :
    ∃ n, insertReciprocal x i hi n ∈ U :=
  ((tendsto_insertReciprocal x i hi).eventually (hU.mem_nhds hx)).exists

/-- Inside the unit ball, the least successful denominator is not the denominator one. -/
theorem exists_boundary_step {U : Set CompleteErdos} (hU : IsOpen U)
    (hbound : ∀ y ∈ U, ‖y.val‖ < 1) (x : CompleteErdos) (hx : x ∈ U)
    (i : ℕ) (hi : x.val i = 0) :
    ∃ n : ℕ, 0 < n ∧ insertReciprocal x i hi n ∈ U ∧
      insertReciprocal x i hi (n - 1) ∉ U := by
  classical
  have hex := exists_insertReciprocal_mem hU x hx i hi
  let n := Nat.find hex
  have hn : insertReciprocal x i hi n ∈ U := Nat.find_spec hex
  have hpos : 0 < n := by
    by_contra h
    have hn0 : n = 0 := Nat.eq_zero_of_not_pos h
    have hnorm := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
      (insertReciprocal x i hi n).val i
    rw [insertReciprocal_at, hn0] at hnorm
    norm_num at hnorm
    exact (not_lt_of_ge hnorm) (hbound _ (hn0 ▸ hn))
  exact ⟨n, hpos, hn, Nat.find_min hex (Nat.sub_lt hpos (by decide))⟩

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.ErdosClosure
section _Consolidated_003

/-!
# The original closure definition of complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- The positive reciprocal-coordinate subspace in the original construction. -/
def positiveCarrier : Set Ambient :=
  {x | ∀ i, ∃ n : ℕ, x i = 1 / ((n : ℝ) + 1)}

/-- Positive reciprocal sequences satisfy the closed coordinate restriction. -/
theorem positiveCarrier_subset : positiveCarrier ⊆ carrier := by
  intro x hx i
  obtain ⟨n, hn⟩ := hx i
  exact Or.inr ⟨n, hn.symm⟩

/-- A fixed square-summable sequence of positive reciprocals. -/
def geometric : Ambient := ⟨fun i ↦ (1 / 2 : ℝ) ^ i, by
  have h : Memℓp (fun i : ℕ ↦ (1 / 2 : ℝ) ^ i) 1 := by
    apply memℓp_gen
    simpa using summable_geometric_of_norm_lt_one (by norm_num : ‖(1 / 2 : ℝ)‖ < 1)
  exact h.of_exponent_ge (by norm_num)⟩

/-- Dividing the geometric sequence by a positive integer preserves positive reciprocals. -/
theorem scaled_geometric_mem (k : ℕ) :
    (1 / ((k : ℝ) + 1)) • geometric ∈ positiveCarrier := by
  intro i
  let m : ℕ := (k + 1) * 2 ^ i
  have hm : 0 < m := by dsimp [m]; positivity
  refine ⟨m - 1, ?_⟩
  have he : ((m - 1 : ℕ) : ℝ) + 1 = (k + 1 : ℝ) * 2 ^ i := by
    simp [Nat.cast_sub hm, m]
  simp [geometric, lp.coeFn_smul, he, one_div, inv_pow, mul_comm]

/-- Fill only the zero coordinates with a small positive geometric sequence. -/
def positiveApproximation (x : CompleteErdos) (k : ℕ) : Ambient :=
  x.val + ⟨fun i ↦ if x.val i = 0 then ((1 / ((k : ℝ) + 1)) • geometric) i else 0,
    (lp.memℓp ((1 / ((k : ℝ) + 1)) • geometric)).mono' fun i ↦ by
      split_ifs
      · exact le_rfl
      · exact by simpa only [norm_zero] using norm_nonneg _⟩

/-- Every approximation has strictly positive reciprocal coordinates. -/
theorem positiveApproximation_mem (x : CompleteErdos) (k : ℕ) :
    positiveApproximation x k ∈ positiveCarrier := by
  intro i
  change ∃ n : ℕ, x.val i + (if x.val i = 0 then
    ((1 / ((k : ℝ) + 1)) • geometric) i else 0) = 1 / ((n : ℝ) + 1)
  by_cases hi : x.val i = 0
  · simpa only [hi, ite_true, zero_add] using scaled_geometric_mem k i
  · obtain h | ⟨n, hn⟩ := x.property i
    · exact (hi h).elim
    · exact ⟨n, by simpa only [ite_eq_right hi, add_zero] using hn.symm⟩

/-- The modification has norm bounded by that of the scaled geometric sequence. -/
theorem norm_positiveApproximation_sub_le (x : CompleteErdos) (k : ℕ) :
    ‖positiveApproximation x k - x.val‖ ≤ ‖(1 / ((k : ℝ) + 1)) • geometric‖ := by
  apply lp.norm_mono (by norm_num)
  intro i
  by_cases hi : x.val i = 0
  · simp [positiveApproximation, hi]
  · simp only [positiveApproximation, lp.coeFn_add, lp.coeFn_sub, Pi.add_apply,
      Pi.sub_apply, ite_eq_right hi, add_zero, sub_self, norm_zero]
    exact norm_nonneg _

/-- The strictly positive approximations converge to the original point in norm. -/
theorem tendsto_positiveApproximation (x : CompleteErdos) :
    Tendsto (positiveApproximation x) atTop (𝓝 x.val) := by
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  apply squeeze_zero (fun k ↦ norm_nonneg _) (norm_positiveApproximation_sub_le x)
  have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul_const geometric
  simpa using h.norm

/-- The coordinate-restricted model is exactly the closure in Erdős's definition. -/
theorem closure_positiveCarrier : closure positiveCarrier = carrier := by
  apply Subset.antisymm
  · exact closure_minimal positiveCarrier_subset isClosed_carrier
  · intro x hx
    exact mem_closure_of_tendsto (tendsto_positiveApproximation ⟨x, hx⟩)
      (.of_forall fun k ↦ positiveApproximation_mem ⟨x, hx⟩ k)

/-- Positive reciprocal sequences are dense also in the relative topology. -/
theorem dense_positiveCarrier : Dense {x : CompleteErdos | x.val ∈ positiveCarrier} := by
  intro x
  let u : ℕ → CompleteErdos := fun k ↦
    ⟨positiveApproximation x k, positiveCarrier_subset (positiveApproximation_mem x k)⟩
  have hu : Tendsto u atTop (𝓝 x) := tendsto_subtype_rng.mpr (tendsto_positiveApproximation x)
  exact mem_closure_of_tendsto hu (.of_forall fun k ↦ positiveApproximation_mem x k)

/-- No singleton is open: an isolated point would be both finitely supported and positive. -/
theorem not_isOpen_singleton (x : CompleteErdos) : ¬IsOpen ({x} : Set CompleteErdos) := by
  intro hx
  have hp := dense_positiveCarrier.mem_of_isOpen_singleton hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (dense_finiteStages.mem_of_isOpen_singleton hx)
  obtain ⟨m, hm⟩ := hp n
  have hz := hn n le_rfl
  have hpos : 0 < 1 / ((m : ℝ) + 1) := by positivity
  rw [hz] at hm
  exact (ne_of_gt hpos) hm.symm

instance : PerfectSpace CompleteErdos := by
  rw [perfectSpace_iff_forall_not_isolated]
  intro x
  exact ⟨fun h ↦ not_isOpen_singleton x ((isOpen_singleton_iff_punctured_nhds x).mpr h)⟩

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_003
