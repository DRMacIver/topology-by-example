/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.ReachingStages

/-!
# Interleaving two iterands on reaching sets of limit stages

The other stages may handle arbitrary bookkeeping. The only input needed here is agreement
of the actual iterands at limit ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel TrivialGluing

variable {M : CTM.{u}} {S A B C : CSIterSpec M (aleph2In M.carrier)}
  {T : ZFSet.{u}} {hT : T ∈ M.carrier} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- Agreement of two iteration specifications at every limit stage. -/
@[expose] def SameOnLimits (S A : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ ξ ∈ aleph2In M.carrier, IsLimitOrdinal ξ → SameStage S A ξ

/-- Alternating with a third iterand leaves the limit stages unchanged. -/
theorem sameOnLimits_alternate : SameOnLimits (alternate (limitMix A B) C) A := by
  intro ξ hξ h
  exact (SameStage.mix_left _ (mem_evens_of_isLimitOrdinal hξ h)).trans
    (.mix_left _ (ZFSet.mem_sep.mpr ⟨hξ, h⟩))

/-- Agreement of two iteration specifications on the limit stages in a prescribed set. -/
@[expose] def SameAtLimits (S A : CSIterSpec M (aleph2In M.carrier)) (T : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph2In M.carrier, IsLimitOrdinal ξ → ξ ∈ T → SameStage S A ξ

/-- The specified iterand occurs cofinally if the prescribed set is reaching. -/
theorem SameAtLimits.cofinally (h : SameAtLimits S A T)
    (hr : letI := M.model; Reaching M.carrier T) (ha : Supplies A Φ) :
    Cofinally S Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hs, hl⟩ := Reaching.exists_limit hr hα
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ (h β hβ hl hs).stage ha hβ hK⟩

/-- On a reaching set, the iterand on the left is used arbitrarily late. -/
theorem SameOnLimits.cofinally_left (h : SameOnLimits S (mix A B hT))
    (hr : letI := M.model; Reaching M.carrier T) (ha : Supplies A Φ) :
    Cofinally S Φ :=
  SameAtLimits.cofinally (fun ξ hξ hl ht ↦ (h ξ hξ hl).trans (.mix_left _ ht)) hr ha

/-- The same holds on the right if the complement is reaching. -/
theorem SameOnLimits.cofinally_right (h : SameOnLimits S (mix A B hT))
    (hr : letI := M.model; Reaching M.carrier (aleph2In M.carrier \ T)) (hb : Supplies B Φ) :
    Cofinally S Φ :=
  SameAtLimits.cofinally (fun ξ hξ hl ht ↦
    (h ξ hξ hl).trans (.mix_right _ (ZFSet.mem_sdiff.mp ht).2)) hr hb

end TopologyByExample.Forcing.ProperIteration
