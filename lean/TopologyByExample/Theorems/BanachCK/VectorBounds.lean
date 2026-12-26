/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.VectorRows
import TopologyByExample.Theorems.Banach.Reflexivity.Coordinates
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Finite interpolation and summable point weights

A finite list of distinct evaluation maps on C(K,E) admits a common
linear isometric right inverse. Interpolation and approximation of
functional norms on the unit ball bound the sum of the norms of any
finite set of point weights.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped NNReal

namespace TopologyByExample.BanachCK

variable {K E : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Interpolate arbitrary finite lists of vectors linearly without increasing the norm. -/
theorem exists_isometry_interpolate (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    {I : Type*} [Fintype I] {e : I → K} (he : Function.Injective e) :
    ∃ T : (I → E) →ₗᵢ[ℝ] C(K, E), ∀ v i, T v (e i) = v i := by
  classical
  obtain ⟨U, hu, hd⟩ := (finite_range e).t2_separation
  choose g h₀ h₁ hg using fun i ↦ exists_cutoff (hu (e i)).2 isCompact_singleton
    (singleton_subset_iff.mpr (hu (e i)).1)
  let T : (I → E) →ₗ[ℝ] C(K, E) :=
    { toFun v := ∑ i, g i • ContinuousMap.const K (v i)
      map_add' v w := by
        refine ContinuousMap.ext fun x ↦ ?_
        simp [ContinuousMap.sum_apply, smul_add, Finset.sum_add_distrib]
      map_smul' c v := by
        refine ContinuousMap.ext fun x ↦ ?_
        simp only [ContinuousMap.sum_apply, Pi.smul_apply, ContinuousMap.smul_apply',
          ContinuousMap.const_apply, RingHom.id_apply, ContinuousMap.smul_apply, Finset.smul_sum]
        exact Finset.sum_congr rfl fun i _ ↦ smul_comm _ _ _ }
  have happ (v : I → E) (i : I) (x : K) (hx : x ∈ U (e i)) : T v x = g i x • v i := by
    change (∑ j, g j • ContinuousMap.const K (v j)) x = _
    rw [ContinuousMap.sum_apply, Finset.sum_eq_single_of_mem i (Finset.mem_univ _)]
    · rfl
    intro j _ hji
    have hn : x ∉ U (e j) := fun h ↦ disjoint_left.mp
      (hd (mem_range_self j) (mem_range_self i) (he.ne hji)) h hx
    simp [h₀ j x hn]
  have hT (v : I → E) (i : I) : T v (e i) = v i := by
    rw [happ v i _ (hu _).1, h₁ i _ (mem_singleton _), one_smul]
  refine ⟨⟨T, fun v ↦ le_antisymm ?_ ?_⟩, hT⟩
  · refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_
    by_cases h : ∃ i, x ∈ U (e i)
    · obtain ⟨i, hi⟩ := h
      rw [happ v i x hi, norm_smul, Real.norm_eq_abs, abs_of_nonneg (hg i x).1]
      exact (mul_le_of_le_one_left (norm_nonneg _) (hg i x).2).trans (norm_le_pi_norm v i)
    have hz : T v x = 0 := by
      change (∑ j, g j • ContinuousMap.const K (v j)) x = _
      rw [ContinuousMap.sum_apply]
      exact Finset.sum_eq_zero fun i _ ↦ by simp [h₀ i x (fun hx ↦ h ⟨i, hx⟩)]
    rw [hz, norm_zero]
    exact norm_nonneg _
  · refine (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr fun i ↦ ?_
    exact (hT v i) ▸ (T v).norm_coe_le_norm (e i)

/-- A finite prescription of values in the unit ball extends in the unit ball. -/
theorem exists_interpolate_unit (s : Finset K) (v : K → E) (hv : ∀ x ∈ s, ‖v x‖ ≤ 1) :
    ∃ f : C(K, E), ‖f‖ ≤ 1 ∧ ∀ x ∈ s, f x = v x := by
  obtain ⟨T, ht⟩ := exists_isometry_interpolate E (Subtype.val_injective (p := (· ∈ s)))
  refine ⟨T (fun i ↦ v i.val), ?_, fun x hx ↦ ht _ ⟨x, hx⟩⟩
  rw [LinearIsometry.norm_map]
  exact (pi_norm_le_iff_of_nonneg zero_le_one).mpr fun i ↦ hv _ i.property

variable [ScatteredSpace K] (L : C(K, E) →L[ℝ] ℝ)

/-- Finite partial sums of norms of the point functionals are bounded by the dual norm. -/
theorem sum_norm_vectorWeight_le (s : Finset K) :
    ∑ x ∈ s, ‖vectorWeight L x‖ ≤ ‖L‖ := by
  refine Banach.le_of_bound_on_unit_family (vectorWeight L)
    (f := fun a : K → ℝ≥0 ↦ ∑ x ∈ s, (a x : ℝ))
    (continuous_finsetSum s fun x _ ↦ NNReal.continuous_coe.comp (continuous_apply x)) ?_
  intro a ha
  choose v hv he using ha
  obtain ⟨f, hf, ht⟩ := exists_interpolate_unit s v (fun x _ ↦ hv x)
  refine le_trans ?_ ((sum_abs_vectorWeight_le L f s).trans
    (mul_le_of_le_one_right (norm_nonneg _) hf))
  refine Finset.sum_le_sum fun x hx ↦ ?_
  rw [ht x hx, he]
  exact le_abs_self _

/-- Summability of the point functionals in norm. -/
theorem summable_norm_vectorWeight : Summable fun x ↦ ‖vectorWeight L x‖ :=
  summable_of_sum_le (fun _ ↦ norm_nonneg _) (sum_norm_vectorWeight_le L)

/-- The sum of the norms of the point functionals does not exceed the dual norm. -/
theorem tsum_norm_vectorWeight_le : ∑' x, ‖vectorWeight L x‖ ≤ ‖L‖ :=
  (summable_norm_vectorWeight L).tsum_le_of_sum_le (sum_norm_vectorWeight_le L)

end TopologyByExample.BanachCK
