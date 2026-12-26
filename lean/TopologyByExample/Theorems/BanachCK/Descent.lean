/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Atomic
import Mathlib.Topology.DiscreteSubset
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Deleting isolated atoms from a functional on continuous functions

A bounded functional vanishing on the kernel of restriction to a closed
set descends to that set by Tietze's theorem. When the complement consists
of isolated points, it suffices to subtract the corresponding point masses
to obtain just such a functional.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BanachCK

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K] {A : Set K}

/-- A functional vanishing on functions zero on a closed set factors
through restriction to that set. -/
theorem exists_descend_restrict [CompactSpace A] (ha : IsClosed A)
    (L : C(K, ℝ) →L[ℝ] ℝ) (hz : ∀ f : C(K, ℝ), (∀ x ∈ A, f x = 0) → L f = 0) :
    ∃ S : C(A, ℝ) →L[ℝ] ℝ, ‖S‖ ≤ ‖L‖ ∧ ∀ f : C(K, ℝ), S (f.restrict A) = L f := by
  choose E hE hr using exists_extension_norm_le ha
  have eq {f g : C(K, ℝ)} (h : f.restrict A = g.restrict A) : L f = L g := by
    rw [← sub_eq_zero, ← map_sub]
    exact hz _ fun x hx ↦ sub_eq_zero.mpr (DFunLike.congr_fun h ⟨x, hx⟩)
  let S : C(A, ℝ) →ₗ[ℝ] ℝ :=
    { toFun f := L (E f)
      map_add' f g := by
        rw [← map_add]
        exact eq ((hr _).trans (congrArg₂ (· + ·) (hr f) (hr g)).symm)
      map_smul' c f := by
        rw [RingHom.id_apply, ← map_smul]
        exact eq ((hr _).trans (congrArg (c • ·) (hr f)).symm) }
  have hb (f : C(A, ℝ)) : ‖S f‖ ≤ ‖L‖ * ‖f‖ :=
    (L.le_opNorm (E f)).trans (mul_le_mul_of_nonneg_left (hE f) (norm_nonneg _))
  exact ⟨S.mkContinuous _ hb, S.mkContinuous_norm_le (norm_nonneg _) hb, fun f ↦ eq (hr _)⟩

variable (ho : ∀ x ∉ A, IsOpen ({x} : Set K))

section

omit [CompactSpace K]

/-- The indicator of a single point of the discrete complement, or zero
for points of the closed subset. -/
def isolatedSpike (x : K) : C(K, ℝ) := by
  classical
  exact if h : x ∈ A then 0 else
    ⟨({x} : Set K).indicator (fun _ ↦ 1),
      (show IsClopen ({x} : Set K) from ⟨isClosed_singleton, ho x h⟩).continuous_indicator
        continuous_const⟩

/-- The value of a spike at its centre. -/
theorem isolatedSpike_self (x : K) (hx : x ∉ A) : isolatedSpike ho x x = 1 := by
  simp [isolatedSpike, hx, indicator]

/-- Spikes on the closed part vanish. -/
theorem isolatedSpike_of_mem {x : K} (hx : x ∈ A) : isolatedSpike ho x = 0 := by
  simp [isolatedSpike, hx]

/-- The spike vanishes off its centre. -/
theorem isolatedSpike_of_ne {x y : K} (h : y ≠ x) : isolatedSpike ho x y = 0 := by
  by_cases hx : x ∈ A <;> simp [isolatedSpike, hx, h, indicator]

private theorem sum_spikes (s : Finset K) (u : K → ℝ) (x : K) :
    (∑ y ∈ s, u y • isolatedSpike ho y) x =
      ((s : Set K) \ A).indicator u x := by
  classical
  rw [ContinuousMap.sum_apply]
  by_cases hs : x ∈ s
  · rw [Finset.sum_eq_single_of_mem x hs]
    · by_cases ha : x ∈ A
      · rw [isolatedSpike_of_mem ho ha, smul_zero, ContinuousMap.zero_apply,
          indicator_of_notMem (show x ∉ ((s : Set K) \ A) from fun h ↦ h.2 ha)]
      rw [ContinuousMap.smul_apply, isolatedSpike_self ho x ha, smul_eq_mul, mul_one,
        indicator_of_mem (show x ∈ ((s : Set K) \ A) from ⟨hs, ha⟩)]
    exact fun y _ h ↦ by rw [ContinuousMap.smul_apply, isolatedSpike_of_ne ho h.symm, smul_zero]
  rw [indicator_of_notMem (show x ∉ ((s : Set K) \ A) from fun h ↦ hs h.1)]
  exact Finset.sum_eq_zero fun y hy ↦ by
    rw [ContinuousMap.smul_apply, isolatedSpike_of_ne ho
      (show x ≠ y from fun h ↦ hs (h.symm ▸ hy)), smul_zero]

end

/-- The absolute sum of the coefficients on isolated points is finite. -/
theorem summable_abs_isolatedSpike (L : C(K, ℝ) →L[ℝ] ℝ) :
    Summable fun x ↦ |L (isolatedSpike ho x)| := by
  refine summable_of_sum_le (c := ‖L‖) (fun _ ↦ abs_nonneg _) fun s ↦ ?_
  obtain ⟨f, hf, hsign⟩ := exists_interpolate_signs Function.injective_id
    (fun x ↦ L (isolatedSpike ho x)) s
  let g := ∑ x ∈ s, f x • isolatedSpike ho x
  have hg : ‖g‖ ≤ 1 := by
    refine (ContinuousMap.norm_le _ zero_le_one).mpr fun x ↦ ?_
    unfold g
    rw [sum_spikes]
    by_cases hx : x ∈ ((s : Set K) \ A)
    · rw [indicator_of_mem hx]
      exact (f.norm_coe_le_norm _).trans hf
    rw [indicator_of_notMem hx, norm_zero]
    exact zero_le_one
  have he : L g = ∑ x ∈ s, |L (isolatedSpike ho x)| := by
    unfold g
    rw [map_sum]
    exact Finset.sum_congr rfl fun i hi ↦ by
      rw [map_smul, smul_eq_mul, mul_comm]
      exact hsign i hi
  rw [← he]
  exact (le_abs_self _).trans (by
    rw [← Real.norm_eq_abs]
    exact (L.le_opNorm _).trans (mul_le_of_le_one_right (norm_nonneg _) hg))

/-- Testing spikes suffices to test vanishing on the kernel of restriction. -/
theorem eq_zero_of_isolatedSpike (L : C(K, ℝ) →L[ℝ] ℝ)
    (hz : ∀ x, L (isolatedSpike ho x) = 0) (f : C(K, ℝ)) (hf : ∀ x ∈ A, f x = 0) :
    L f = 0 := by
  have hclosed : IsClosed (L ⁻¹' {0}) := isClosed_singleton.preimage L.continuous
  change f ∈ L ⁻¹' {0}
  rw [← hclosed.closure_eq]
  refine Metric.mem_closure_iff.mpr fun ε he ↦ ?_
  let F := {x : K | ε / 2 ≤ |f x|}
  have hF : IsCompact F := (isClosed_le continuous_const f.continuous.abs).isCompact
  have hFA (x) (hx : x ∈ F) : x ∉ A := fun h ↦ by
    change ε / 2 ≤ |f x| at hx
    rw [hf x h, abs_zero] at hx
    exact (half_pos he).not_ge hx
  have hd : IsDiscrete F := isDiscrete_iff_discreteTopology.mpr
    (discreteTopology_subtype_iff'.mpr fun x hx ↦
      ⟨_, ho x (hFA x hx), inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩)
  let s := (hF.finite hd).toFinset
  let g := ∑ x ∈ s, f x • isolatedSpike ho x
  refine ⟨g, ?_, ?_⟩
  · change L g = 0
    simp [g, map_sum, hz]
  rw [dist_eq_norm]
  refine lt_of_le_of_lt ((ContinuousMap.norm_le _ (half_pos he).le).mpr ?_)
    (half_lt_self he)
  intro x
  unfold g
  rw [ContinuousMap.sub_apply, sum_spikes, Real.norm_eq_abs]
  by_cases hx : x ∈ F
  · have hm : x ∈ ((s : Set K) \ A) := ⟨(hF.finite hd).mem_toFinset.mpr hx, hFA x hx⟩
    rw [indicator_of_mem hm, sub_self, abs_zero]
    exact (half_pos he).le
  have hm : x ∉ ((s : Set K) \ A) := fun h ↦ hx ((hF.finite hd).mem_toFinset.mp h.1)
  rw [indicator_of_notMem hm, sub_zero]
  exact (not_le.mp hx).le

/-- A functional on `C(K)` is the sum of an atomic functional supported
on the open discrete complement and one pulled back from the closed subset. -/
theorem exists_decomposition [CompactSpace A] (ha : IsClosed A) (L : C(K, ℝ) →L[ℝ] ℝ) :
    ∃ S : C(A, ℝ) →L[ℝ] ℝ, ∀ f : C(K, ℝ),
      L f = weightedEval id (summable_abs_isolatedSpike ho L) f + S (f.restrict A) := by
  let T := weightedEval id (summable_abs_isolatedSpike ho L)
  have hsp (x) : (L - T) (isolatedSpike ho x) = 0 := by
    by_cases hx : x ∈ A
    · rw [isolatedSpike_of_mem ho hx, map_zero]
    rw [sub_apply, sub_eq_zero]
    unfold T
    rw [weightedEval_apply, tsum_eq_single x]
    · rw [id_eq, isolatedSpike_self ho x hx, mul_one]
    exact fun y hy ↦ by rw [id_eq, isolatedSpike_of_ne ho hy, mul_zero]
  obtain ⟨S, -, hs⟩ := exists_descend_restrict ha (L - T)
    (eq_zero_of_isolatedSpike ho (L - T) hsp)
  refine ⟨S, fun f ↦ ?_⟩
  rw [hs, sub_apply]
  rw [← add_sub_assoc, add_sub_cancel_left]

end TopologyByExample.BanachCK
