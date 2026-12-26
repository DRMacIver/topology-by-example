/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
public import TopologyByExample.Theorems.Banach.Asplund.Pointwise
import Mathlib.Analysis.InnerProductSpace.Dual

/-!
# An isometric representation of the real line with an embedded orbit

The positive definite function exp(-|t|) gives a representation on a separable
real Hilbert space. The orbit of its distinguished vector embeds the line
uniformly, since the distance along the orbit is √(2(1-exp(-|s-t|))).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace UniformSpace
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach

variable {G : Type*} [AddCommGroup G] (φ : PosDefFun G)

/-- The distinguished orbit spans a dense subspace of the GNS Hilbert space. -/
theorem dense_span_gnsVec :
    Dense (Submodule.span ℝ (range (gnsVec φ)) : Set (GNSSpace φ)) := by
  intro x
  induction x using Completion.induction_on with
  | hp => exact isClosed_closure
  | ih y =>
    apply subset_closure
    obtain ⟨f, rfl⟩ := (GNSPre.equiv φ).surjective y
    induction f using Finsupp.induction_linear with
    | zero =>
      rw [map_zero, Completion.coe_zero]
      exact Submodule.zero_mem _
    | add f g hf hg =>
      rw [map_add, Completion.coe_add]
      exact Submodule.add_mem _ hf hg
    | single s a =>
      rw [show Finsupp.single s a = a • Finsupp.single s 1 by simp, map_smul,
        Completion.coe_smul]
      exact Submodule.smul_mem _ a (Submodule.subset_span
        (show gnsVec φ s ∈ range (gnsVec φ) from ⟨s, rfl⟩))

variable [TopologicalSpace G] [IsTopologicalAddGroup G]

/-- A continuous positive definite function on a separable group has separable
GNS Hilbert space. -/
theorem separableSpace_gns [SeparableSpace G] (hφ : Continuous φ.toFun) :
    SeparableSpace (GNSSpace φ) := by
  have hc : Continuous (gnsVec φ) := by
    simpa only [zero_add] using continuous_gnsVec_add φ hφ 0
  exact isSeparable_univ_iff.mp (((isSeparable_range hc).span (R := ℝ)).closure.mono
    fun _ _ ↦ dense_span_gnsVec φ _)

/-- The strongly continuous isometric representation given by a GNS construction. -/
def gnsAction (hφ : Continuous φ.toFun) : IsometricRepresentation G (GNSSpace φ) where
  act := gnsRep φ
  norm_act := norm_gnsRep_apply φ
  zero_act := gnsRep_zero_apply φ
  add_act := gnsRep_add_apply φ
  continuous_act := continuous_gnsRep_apply φ hφ

/-- The positive definite function t ↦ exp(-|t|) on the additive real line. -/
def expKernel : PosDefFun ℝ :=
  ⟨fun t ↦ Real.exp (-|t|), posSemidef_exp_neg_abs_sub⟩

/-- Continuity of the exponential kernel. -/
theorem continuous_expKernel : Continuous expKernel.toFun :=
  continuous_id.abs.neg.rexp

/-- The representation space for the exponential kernel has separable dual. -/
theorem separableSpace_dual_expKernel :
    SeparableSpace (StrongDual ℝ (GNSSpace expKernel)) := by
  have : SeparableSpace (GNSSpace expKernel) := separableSpace_gns expKernel continuous_expKernel
  exact (InnerProductSpace.toDual ℝ _).surjective.denseRange.separableSpace
    (InnerProductSpace.toDual ℝ _).continuous

/-- The orbit given by the exponential kernel embeds the line uniformly. -/
theorem isUniformEmbedding_expKernel : IsUniformEmbedding (gnsVec expKernel) := by
  let d (r : ℝ) := Real.sqrt (2 * (1 - Real.exp (-r)))
  have hd : ∀ x y, dist (gnsVec expKernel x) (gnsVec expKernel y) = d (dist x y) := by
    intro x y
    rw [dist_eq_norm, norm_gnsVec_sub]
    simp only [expKernel, abs_zero, neg_zero, Real.exp_zero, Real.dist_eq, d]
  have hc : Continuous d := (continuous_const.mul
    (continuous_const.sub continuous_id.neg.rexp)).sqrt
  have h₀ : d 0 = 0 := by simp [d]
  rw [Metric.isUniformEmbedding_iff']
  constructor
  · intro ε hε
    obtain ⟨δ, hδ, h⟩ := Metric.continuousAt_iff.mp (hc.continuousAt (x := 0)) ε hε
    refine ⟨δ, hδ, fun {x y} hxy ↦ ?_⟩
    have h' := h (x := dist x y) (by
      rw [Real.dist_eq, sub_zero, abs_of_nonneg dist_nonneg]
      exact hxy)
    rw [hd]
    rw [h₀, Real.dist_eq, sub_zero] at h'
    exact (le_abs_self _).trans_lt h'
  · intro δ hδ
    have hdδ : 0 < d δ :=
      Real.sqrt_pos.mpr (mul_pos zero_lt_two (sub_pos.mpr
        (Real.exp_lt_one_iff.mpr (neg_neg_of_pos hδ))))
    refine ⟨d δ, hdδ, fun {x y} hxy ↦ ?_⟩
    rw [hd] at hxy
    by_contra! h
    exact hxy.not_ge (Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left
      (sub_le_sub_left (Real.exp_le_exp.mpr (neg_le_neg h)) _) zero_le_two))

/-- The action on real-valued continuous maps embeds their additive group in
the strong operator topology through the orbit of a single constant vector. -/
theorem isEmbedding_expKernel_pointwise (K : Type*) [TopologicalSpace K] [CompactSpace K] :
    IsEmbedding (fun g : C(K, ℝ) ↦
      ((gnsAction expKernel continuous_expKernel).pointwise K).act g
        (ContinuousMap.const K (gnsVec expKernel 0))) := by
  apply IsometricRepresentation.isEmbedding_pointwise_orbit
  change IsEmbedding (fun t ↦ gnsRep expKernel t (gnsVec expKernel 0))
  simpa only [gnsRep_gnsVec, zero_add] using! isUniformEmbedding_expKernel.isEmbedding

end TopologyByExample.Banach
