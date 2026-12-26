/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Atomic
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Topology.UrysohnsLemma

/-!
# Locally atomic functionals

An atomic representation on an open set is determined there, even if
the coefficient function is allowed arbitrary summable values outside
that open set. Urysohn cutoffs and dominated convergence give a local
norm estimate and hence uniqueness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BanachCK

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  {L : C(K, ℝ) →L[ℝ] ℝ} {U V : Set K} {w v : lp (fun _ : K ↦ ℝ) 1}

/-- Urysohn cutoff between a compact set and an open neighbourhood. -/
theorem exists_cutoff (hu : IsOpen U) (hv : IsCompact V) (hvu : V ⊆ U) :
    ∃ g : C(K, ℝ), (∀ x ∉ U, g x = 0) ∧ (∀ x ∈ V, g x = 1) ∧ ∀ x, g x ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨g, h₀, h₁, h⟩ := exists_continuous_zero_one_of_isClosed hu.isClosed_compl
    hv.isClosed (disjoint_left.mpr fun _ hx hx' ↦ hx (hvu hx'))
  exact ⟨g, fun _ hx ↦ h₀ hx, fun _ hx ↦ h₁ hx, h⟩

/-- A weight vector represents a functional on all functions zero outside `U`. -/
def RepresentsOn (L : C(K, ℝ) →L[ℝ] ℝ) (U : Set K) (w : lp (fun _ : K ↦ ℝ) 1) : Prop :=
  ∀ f : C(K, ℝ), (∀ x ∉ U, f x = 0) → L f = atomicEmbedding K w f

/-- Local representation persists on a smaller set. -/
theorem RepresentsOn.mono (h : RepresentsOn L U w) (hv : V ⊆ U) : RepresentsOn L V w :=
  fun f hf ↦ h f fun x hx ↦ hf x (mt (@hv x) hx)

/-- Restricted weights still define the same functional on functions zero outside `U`. -/
theorem RepresentsOn.restrict (h : RepresentsOn L U w) (f : C(K, ℝ))
    (hf : ∀ x ∉ U, f x = 0) :
    L f = ∑' x : U, w x * f x := by
  rw [h f hf, atomicEmbedding_apply]
  symm
  refine tsum_subtype_eq_of_support_subset (f := fun x ↦ w x * f x) ?_
  exact fun x hx ↦ by_contra fun hn ↦ hx (mul_eq_zero_of_right _ (hf x hn))

/-- The absolute sum of the weights on the open set is bounded by the
operator norm of the functional they represent there. -/
theorem RepresentsOn.tsum_abs_le (h : RepresentsOn L U w) (hu : IsOpen U) :
    ∑' x : U, |w x| ≤ ‖L‖ := by
  have hw : Summable (fun x : U ↦ |w x|) := (summable_abs_l1 w).subtype _
  rw [← norm_weightedEval (Subtype.val : U → K) hw Subtype.val_injective]
  refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun f ↦ ?_
  choose g h₀ h₁ hI using fun F : Finset U ↦ exists_cutoff hu
    (F.finite_toSet.image (Subtype.val : U → K)).isCompact
    (show Subtype.val '' (F : Set U) ⊆ U from fun _ ⟨x, _, hx⟩ ↦ hx ▸ x.property)
  have hg (F : Finset U) : ‖g F‖ ≤ 1 := by
    refine (ContinuousMap.norm_le _ zero_le_one).mpr fun x ↦ ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (hI F x).1]
    exact (hI F x).2
  have hfg (F : Finset U) : ‖f * g F‖ ≤ ‖f‖ :=
    (norm_mul_le _ _).trans (mul_le_of_le_one_right (norm_nonneg _) (hg F))
  have ht : Tendsto (fun F : Finset U ↦ ∑' x : U, w x * (f * g F) x) atTop
      (𝓝 (∑' x : U, w x * f x)) := by
    refine tendsto_tsum_of_dominated_convergence (hw.mul_right ‖f‖) (fun x ↦ ?_)
      (Eventually.of_forall fun F x ↦ ?_)
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop ({x} : Finset U)] with F hF
      have hx := h₁ F x ⟨x, hF (Finset.mem_singleton_self _), rfl⟩
      simp [hx]
    rw [norm_mul, Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left (((f * g F).norm_coe_le_norm _).trans (hfg F))
      (abs_nonneg _)
  rw [weightedEval_apply]
  refine le_of_tendsto ht.norm (Eventually.of_forall fun F ↦ ?_)
  rw [← h.restrict (f * g F) (fun x hx ↦ by rw [ContinuousMap.mul_apply, h₀ F x hx, mul_zero])]
  exact (L.le_opNorm _).trans (mul_le_mul_of_nonneg_left (hfg F) (norm_nonneg _))

/-- The weights of two local representations agree throughout their common domain. -/
theorem RepresentsOn.eq (h : RepresentsOn L U w) (h' : RepresentsOn L U v) (hu : IsOpen U)
    {x : K} (hx : x ∈ U) : w x = v x := by
  have hz : RepresentsOn 0 U (w - v) := by
    intro f hf
    rw [map_sub, sub_apply, ← h f hf, ← h' f hf, sub_self]
    rfl
  have ht := hz.tsum_abs_le hu
  rw [norm_zero] at ht
  have hw : Summable (fun y : U ↦ |(w - v) y|) := (summable_abs_l1 (w - v)).subtype _
  have he : |w x - v x| ≤ 0 := (hw.le_tsum ⟨x, hx⟩ (fun _ _ ↦ abs_nonneg _)).trans ht
  exact sub_eq_zero.mp (abs_nonpos_iff.mp he)

end TopologyByExample.BanachCK
