/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Codes
public import TopologyByExample.Forcing.Boolean.Embedding.Comparison
public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# The first algebra in an existing two-step iteration

For the library's two-step forcing with a name for the second poset, the
complete homomorphism induced by adjoining its top condition is inverse
image under restriction to the first coordinate. Thus a first-stage
Boolean value can be tested on a pair without inspecting its second name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open OrderDual

namespace TopologyByExample.Forcing.TwoStep

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}

/-- First-coordinate decomposition for a condition of the two-step forcing. -/
theorem coordinates (r : (twoStepPoset M P Q).Conditionsᵒᵈ) :
    ∃ p : P.Conditionsᵒᵈ, ∃ τ, (ofDual r).val = ZFSet.pair (ofDual p).val τ := by
  have hr : (ofDual r).val ∈ twoStepP M P Q := (ofDual r).property
  obtain ⟨p, hp, τ, _, he⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hr)
  exact ⟨P.cond p hp, τ, he⟩

/-- Restriction of a pair of conditions to its first stage. -/
def first (r : (twoStepPoset M P Q).Conditionsᵒᵈ) : P.Conditionsᵒᵈ :=
  (coordinates r).choose

theorem first_spec (r : (twoStepPoset M P Q).Conditionsᵒᵈ) :
    ∃ τ, (ofDual r).val = ZFSet.pair (ofDual (first r)).val τ :=
  (coordinates r).choose_spec

theorem first_pair {p τ} (h : ZFSet.pair p τ ∈ twoStepP M P Q) :
    first ((twoStepPoset M P Q).cond _ h) = P.cond p (mem_twoStepP.mp h).1 := by
  obtain ⟨σ, he⟩ := first_spec ((twoStepPoset M P Q).cond _ h)
  exact congrArg toDual (Subtype.ext (ZFSet.pair_inj.mp he).1.symm)

theorem first_mono : Monotone (first (Q := Q)) := by
  intro r s hrs
  obtain ⟨τ, he⟩ := first_spec r
  obtain ⟨σ, hf⟩ := first_spec s
  change (twoStepPoset M P Q).Le (ofDual r).val (ofDual s).val at hrs
  rw [he, hf] at hrs
  exact (twoStepPoset_le_iff.mp hrs).2.2.1

theorem first_projection : RO.IsProjection (first (Q := Q)) where
  mono := first_mono
  onto := fun p ↦ ⟨_, first_pair (pair_one_mem_twoStepP (Q := Q) (ofDual p).property)⟩
  lift := by
    intro r p hp
    obtain ⟨τ, he⟩ := first_spec r
    have hr : ZFSet.pair (ofDual (first r)).val τ ∈ twoStepP M P Q := he ▸ (ofDual r).property
    obtain ⟨_, ht, hforce⟩ := mem_twoStepP.mp hr
    have hp' : P.Le (ofDual p).val (ofDual (first r)).val := hp
    have hs := mem_twoStepP.mpr ⟨(ofDual p).property, ht, hforce.mono hp'⟩
    refine ⟨(twoStepPoset M P Q).cond _ hs, ?_, (first_pair hs).le⟩
    change (twoStepPoset M P Q).Le (ZFSet.pair (ofDual p).val τ) (ofDual r).val
    rw [he]
    have hrefl := (twoStepPoset M P Q).le_refl _ hs
    exact twoStepPoset_le_iff.mpr ⟨hs, hr, hp', (twoStepPoset_le_iff.mp hrefl).2.2.2⟩

theorem le_first (r : (twoStepPoset M P Q).Conditionsᵒᵈ) :
    r ≤ (twoStepFstEmbedding M P Q).condition (first r) := by
  obtain ⟨τ, he⟩ := first_spec r
  have hp := (ofDual (first r)).property
  have hr : ZFSet.pair (ofDual (first r)).val τ ∈ twoStepP M P Q := he ▸ (ofDual r).property
  have htop := (twoStepPoset M P Q).le_one _ hr
  change (twoStepPoset M P Q).Le (ofDual r).val
    (apply (twoStepFstEmbedding M P Q).fn (ofDual (first r)).val)
  rw [he, twoStepFstEmbedding_apply hp]
  exact twoStepPoset_le_iff.mpr ⟨hr, pair_one_mem_twoStepP hp, .refl hp,
    (twoStepPoset_le_iff.mp htop).2.2.2⟩

theorem values_eq_pull : (twoStepFstEmbedding M P Q).values = first_projection.pull :=
  CompleteEmbedding.values_eq_pull _ first_projection le_first

theorem mem_values {p τ} (h : ZFSet.pair p τ ∈ twoStepP M P Q) (a : P.Values) :
    (twoStepPoset M P Q).cond _ h ∈ (twoStepFstEmbedding M P Q).values a ↔
      P.cond p (mem_twoStepP.mp h).1 ∈ a := by
  rw [values_eq_pull, RO.IsProjection.mem_pull, first_pair]

/-- The code of a first-stage event at a pair is tested on the first coordinate. -/
theorem mem_mapCode {p τ} (h : ZFSet.pair p τ ∈ twoStepP M P Q) (a : P.Values) :
    ZFSet.pair p τ ∈ (twoStepFstEmbedding M P Q).mapCode (P.openCode a) ↔ p ∈ P.openCode a := by
  rw [CompleteEmbedding.mapCode_openCode, ForcingPoset.mem_openCode
    (show ZFSet.pair p τ ∈ (twoStepPoset M P Q).P from h), mem_values,
    ForcingPoset.mem_openCode (mem_twoStepP.mp h).1]

end TopologyByExample.Forcing.TwoStep
