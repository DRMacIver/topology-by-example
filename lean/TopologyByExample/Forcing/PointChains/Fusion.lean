/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Common
public import TopologyByExample.Forcing.PointChains.Trees.Fusion

/-!
# Mixing the single-family forcing with tree stages

Use the two auxiliary models available at limit coordinates to handle
the point families. Any number of limit stages may also be tree stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel ProperIteration PartitionForcing.SmallTrees NoNewReals

variable {M : CTM.{u}} {I : ZFSet.{u}}

/-- The mixed iteration adds no countable subsets of old sets, even at
intermediate stages. -/
theorem noNew (A : CSIterSpec M (aleph2In M.carrier)) (hI : I ∈ M.carrier)
    (hl : ∀ ξ ∈ I, IsLimitOrdinal ξ)
    (hA : ∀ ξ ∈ aleph2In M.carrier, ∀ P L, A.stageQone ξ P L = ∅) (he : Supplies A Eligible) :
    let S := mix A (smallTreeSpec M) hI
    CSIterAllProper M S → ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      NoNew (csIterPoset M S hβ) := by
  intro S hp
  obtain ⟨o, hf⟩ := fusion_mix A hI hA hp fun {_} ht ξ hξ h ↦ by
    have hq (G) (hG : IsGeneric (before S hξ) G) := mix_of_mem hI he hξ h hG
    exact ⟨fun G hG ↦ (hq G hG).chainMasters, fun _ _ ↦ .inr ⟨pairStage_limit (hl ξ h),
      extendsFiltersWith ht hξ hp (common (fun _ hG ↦ aleph1_stage hp _ hG) hq)⟩⟩
  exact fun _ hβ ↦ hf.noNew hβ

end TopologyByExample.Forcing.PointProduct.Single
