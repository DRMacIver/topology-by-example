/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Presentation
public import TopologyByExample.Forcing.Boolean.Factorization.Refinement

/-!
# Dense comparison of the iteration with the completed forcing

The Boolean event preserves the order and reflects compatibility by lifting
common extensions in the second coordinate. On each basic open in the target,
a single reduction and a full-pool name witness density.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient

open ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {i : CompleteEmbedding P Q}
  {D : ForcedPosetData M P} (h : i.PresentsQuotient D) {s t : ZFSet.{u}}

include h

theorem monotone (hl : (twoStepPoset M P D).Le s t) :
    Q.booleanPoset.Le (i.factorCode s) (i.factorCode t) := by
  obtain ⟨p, σ, rfl⟩ := TwoStep.pair_of_mem hl.mem_left
  obtain ⟨q, τ, rfl⟩ := TwoStep.pair_of_mem hl.mem_right
  refine Q.boolean_le.mpr ⟨h.positive hl.mem_left, h.positive hl.mem_right,
    openCode_subset_iff.mpr (show i.factorValue _ ≤ i.factorValue _ from
      le_iff_point.mpr fun H hH hs ↦ ?_)⟩
  obtain ⟨hp, hv⟩ := (i.point_factorPair hH hl.mem_left).mp hs
  have hG := i.preimage_isGeneric hH
  have hpq := (twoStepPoset_le_iff.mp hl).2.2.1
  have he := TwoStep.eval_le hG hl hp
  exact (i.point_factorPair hH hl.mem_right).mpr
    ⟨hG.upward hp hpq.mem_right hpq, (h.generic hH).upward hv he.mem_right he⟩

theorem compatible (hs : s ∈ (twoStepPoset M P D).P) (ht : t ∈ (twoStepPoset M P D).P)
    (hc : Q.booleanPoset.Compat (i.factorCode s) (i.factorCode t)) :
    (twoStepPoset M P D).Compat s t := by
  obtain ⟨p, σ, rfl⟩ := TwoStep.pair_of_mem hs
  obtain ⟨q, τ, rfl⟩ := TwoStep.pair_of_mem ht
  obtain ⟨a, ha, has, hat⟩ := hc
  obtain ⟨w, hw, hwa⟩ := basicOpen_dense ha
  obtain ⟨H, hH, hwH⟩ := exists_generic M Q hw
  have hwa' := (basicOpen_le_iff hw ha).mp hwa
  obtain ⟨hp, hv⟩ := (i.point_factorPair hH hs).mp
    ⟨w, hwH, (Q.boolean_le.mp has).2.2 hwa'⟩
  obtain ⟨hq, hu⟩ := (i.point_factorPair hH ht).mp
    ⟨w, hwH, (Q.boolean_le.mp hat).2.2 hwa'⟩
  obtain ⟨r, -, ν, h₁, h₂⟩ := TwoStep.lift_compat (i.preimage_isGeneric hH)
    hs hp ht hq ((h.generic hH).toIsFilter.compat hv hu)
  exact ⟨_, h₁.mem_left, h₁, h₂⟩

theorem dense (ht : t ∈ Q.positive) :
    ∃ s ∈ (twoStepPoset M P D).P, Q.booleanPoset.Le (i.factorCode s) t := by
  obtain ⟨q, hq, hqt⟩ := basicOpen_dense ht
  obtain ⟨p, hp, hr⟩ := i.reduction q hq
  obtain ⟨τ, ha, he⟩ := h.pair_of_reduction (p := p) (q := q) ⟨hp, hr⟩
  refine ⟨_, ha, ForcingPoset.Le.trans ?_ hqt⟩
  have hl : i.factorValue (ZFSet.pair p τ) ≤ Q.atCondition hq := by
    refine le_iff_point.mpr fun H hH hs ↦ (hH.point_atCondition hq).mpr ?_
    obtain ⟨hg, hv⟩ := (i.point_factorPair hH ha).mp hs
    rwa [he _ (i.preimage_isGeneric hH) hg] at hv
  refine Q.boolean_le.mpr ⟨h.positive ha, basicOpen_mem hq, ?_⟩
  rw [basicOpen_eq hq]
  exact openCode_subset_iff.mpr hl

/-- A dense comparison made in the original ground model. -/
theorem denseMap : DenseMap (twoStepPoset M P D) Q.booleanPoset i.factorCode where
  definable := i.factorCode_definable
  maps := fun _ ↦ h.positive
  one := by
    change i.factorCode (ZFSet.pair P.one D.qOne) = Q.P
    rw [h.factorCode_first P.one_mem_P, i.map_one, Q.basicOpen_one]
  mono := h.monotone
  compatible := fun _ hs _ ht ↦ h.compatible hs ht
  dense := fun _ ↦ h.dense

end TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient
