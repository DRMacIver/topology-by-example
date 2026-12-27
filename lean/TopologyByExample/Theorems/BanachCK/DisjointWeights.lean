/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Miljutin
import TopologyByExample.Theorems.BanachCK.LocalAtoms
import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# Isometric copies of vector-valued c₀ from disjoint functions

Given a disjoint family of scalar continuous functions each attaining
its norm one, multiply the i-th coordinate by the i-th function. The
pointwise sum is a uniform limit of finite sums, even if the coefficient
space is incomplete. Evaluation at the norming points recovers the
original vector-valued coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

/-- A system of disjoint continuous functions bounded by one and taking value one. -/
structure DisjointWeights (K I : Type*) [TopologicalSpace K] where
  /-- The functions multiplying the individual coordinates. -/
  weight : I → C(K, ℝ)
  /-- A common upper bound for the norms. -/
  bound : ∀ i y, ‖weight i y‖ ≤ 1
  /-- Each coordinate can be recovered by evaluation. -/
  reaches : ∀ i, ∃ y, weight i y = 1
  /-- At most one function is nonzero at each point. -/
  disjoint : ∀ {y i j}, weight i y ≠ 0 → weight j y ≠ 0 → i = j

namespace DisjointWeights

variable {K I E : Type*} [TopologicalSpace K] (w : DisjointWeights K I)
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A disjoint sum evaluated on general coefficients. -/
def combine (f : I → E) (y : K) : E := ∑' i, w.weight i y • f i

/-- At points outside all supports the sum vanishes. -/
theorem combine_zero (f : I → E) {y : K} (h : ∀ i, w.weight i y = 0) :
    w.combine f y = 0 := by
  simp [combine, h]

/-- The unique nonzero weight determines the sum. -/
theorem combine_eq (f : I → E) {y : K} {i : I} (hi : w.weight i y ≠ 0) :
    w.combine f y = w.weight i y • f i := by
  apply tsum_eq_single i
  intro j h
  rw [show w.weight j y = 0 from by_contra fun hn ↦ h (w.disjoint hn hi), zero_smul]

/-- Disjoint sums are linear pointwise. -/
def combineLinear (y : K) : (I → E) →ₗ[ℝ] E where
  toFun f := w.combine f y
  map_add' f g := by
    by_cases h : ∀ i, w.weight i y = 0
    · simp only [w.combine_zero _ h, zero_add]
    push Not at h
    obtain ⟨i, hi⟩ := h
    simp only [w.combine_eq _ hi, Pi.add_apply, smul_add]
  map_smul' a f := by
    by_cases h : ∀ i, w.weight i y = 0
    · simp [w.combine_zero _ h]
    push Not at h
    obtain ⟨i, hi⟩ := h
    simp only [w.combine_eq _ hi, Pi.smul_apply, RingHom.id_apply]
    exact smul_comm _ _ _

variable [TopologicalSpace I] [DiscreteTopology I]

/-- Finite sums approximate the disjoint sum uniformly for coefficients in c₀. -/
theorem continuous_combine (f : C₀(I, E)) : Continuous (w.combine f) := by
  classical
  refine continuous_of_uniform_approx_of_continuous fun W hW ↦ ?_
  obtain ⟨ε, hε, h⟩ := Metric.mem_uniformity_dist.mp hW
  let s := (C0.finite_norm_ge f hε).toFinset
  refine ⟨fun y ↦ ∑ i ∈ s, w.weight i y • f i,
    continuous_finsetSum _ fun i _ ↦ (w.weight i).continuous.smul continuous_const,
    fun y ↦ h ?_⟩
  change dist (w.combine f y) (∑ i ∈ s, w.weight i y • f i) < ε
  by_cases hy : ∀ i, w.weight i y = 0
  · simpa [w.combine_zero _ hy, hy] using hε
  push Not at hy
  obtain ⟨i, hi⟩ := hy
  have hz (j : I) (hj : j ≠ i) : w.weight j y • f j = 0 := by
    rw [show w.weight j y = 0 from by_contra fun hn ↦ hj (w.disjoint hn hi), zero_smul]
  rw [w.combine_eq _ hi]
  by_cases hm : i ∈ s
  · rw [Finset.sum_eq_single_of_mem i hm (fun j _ ↦ hz j), dist_self]
    exact hε
  rw [Finset.sum_eq_zero fun j hj ↦ hz j (fun he ↦ hm (he ▸ hj)), dist_zero_right, norm_smul]
  apply (mul_le_of_le_one_left (norm_nonneg _) (w.bound i y)).trans_lt
  exact lt_of_not_ge fun he ↦ hm ((C0.finite_norm_ge f hε).mem_toFinset.mpr he)

variable [CompactSpace K]

/-- The resulting linear isometry of the entire c₀ sum. -/
def isometry : C₀(I, E) →ₗᵢ[ℝ] C(K, E) where
  toFun f := ⟨w.combine f, w.continuous_combine f⟩
  map_add' f g := ContinuousMap.ext fun y ↦ (w.combineLinear y).map_add (f : I → E) g
  map_smul' a f := ContinuousMap.ext fun y ↦ (w.combineLinear y).map_smul a (f : I → E)
  norm_map' f := by
    refine le_antisymm ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun y ↦ ?_)
      ((C0.norm_le (norm_nonneg _)).mpr fun i ↦ ?_)
    · change ‖w.combine f y‖ ≤ _
      by_cases hy : ∀ i, w.weight i y = 0
      · rw [w.combine_zero _ hy, norm_zero]
        exact norm_nonneg _
      push Not at hy
      obtain ⟨i, hi⟩ := hy
      rw [w.combine_eq _ hi, norm_smul]
      exact (mul_le_of_le_one_left (norm_nonneg _) (w.bound i y)).trans (C0.norm_apply_le _ _)
    obtain ⟨y, hy⟩ := w.reaches i
    refine le_trans ?_ (ContinuousMap.norm_coe_le_norm _ y)
    change ‖f i‖ ≤ ‖w.combine f y‖
    rw [w.combine_eq _ (hy.trans_ne one_ne_zero), hy, one_smul]

omit [TopologicalSpace I] [DiscreteTopology I] in
/-- Disjoint open sets in a compact Hausdorff space give weights carried
by the corresponding sets. -/
theorem exists_of_disjoint [T2Space K] {U : I → Set K} (ho : ∀ i, IsOpen (U i))
    (hn : ∀ i, (U i).Nonempty) (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) :
    ∃ w : DisjointWeights K I, ∀ i y, y ∉ U i → w.weight i y = 0 := by
  choose x hx using hn
  choose g h0 h1 hb using fun i ↦ exists_cutoff (ho i) isCompact_singleton
    (singleton_subset_iff.mpr (hx i))
  refine ⟨⟨g, fun i y ↦ ?_, fun i ↦ ⟨x i, h1 i _ (mem_singleton _)⟩, ?_⟩, h0⟩
  · rw [Real.norm_eq_abs, abs_of_nonneg (hb i y).1]
    exact (hb i y).2
  intro y i j hi hj
  by_contra h
  exact disjoint_left.mp (hd h) (by_contra fun h ↦ hi (h0 i y h))
    (by_contra fun h ↦ hj (h0 j y h))

end DisjointWeights

end TopologyByExample.BanachCK
