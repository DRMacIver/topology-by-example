/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.GroundChoice
public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.ProperTreeAxiom.Kept
import TopologyByExample.Forcing.ProperTreeAxiom.Names

/-!
# Limit stages and successor stages free of coding tasks

Reserve the even stages for independent iterands. Use one at the limit stages of
the iteration and another at the even successor stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open PartitionForcing hiding stagePoset

/-- A constructible ground model admits definable choices. -/
theorem hasDefinableChoice_of_axL {M : CTM.{u}} (hL : Satisfies M.carrier axL.{u}) :
    HasDefinableChoice M.carrier := by
  obtain ⟨Q, hQ, -⟩ := exists_trivial_poset M
  obtain ⟨G, hG, -⟩ := exists_generic M Q Q.one_mem_P
  exact extend_eq_of_trivial M Q hQ hG ▸ hasDefinableChoice_extend M Q hG hL

/-- An iterand used at the even nonlimit stages has all its properties
cofinally often, even after interleaving tasks at odd stages. -/
theorem SplitsFreeStages.nonlimit {M : CTM.{u}} {b : ZFSet.{u}}
    {S A B C : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hf : SplitsFreeStages M b) (h : UsesAtEmpty b S (alternate (limitMix A B) C))
    (hB : Supplies B Φ) : Cofinally S Φ := by
  intro α hα
  obtain ⟨γ, hγ, hαγ, hodd⟩ := (exists_even_odd hα).2
  have hβ := isLimitOrdinal_aleph2In.2.2 γ hγ
  have he := (succ_mem_evens hγ hβ).mpr hodd
  have hs : insert γ γ ∉ limits (aleph2In M.carrier) := fun h ↦
    ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp h).2.2.2 _ (ZFSet.mem_insert _ _))
  refine ⟨_, hβ, fun _ hx ↦ ZFSet.mem_insert_of_mem _ (hαγ hx), fun hβ _ hK ↦ ?_⟩
  exact ((h _ hβ (hf.even _ he hβ)).trans
    (.trans (.mix_left _ he) (.mix_right _ hs))).stage hB hβ hK

/-- At limit stages the alternating schedule uses the first iterand of the limit mix. -/
theorem SplitsFreeStages.limit {M : CTM.{u}} {b : ZFSet.{u}}
    {S A B C : CSIterSpec M (aleph2In M.carrier)}
    (hf : SplitsFreeStages M b) (h : UsesAtEmpty b S (alternate (limitMix A B) C))
    (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (hl : IsLimitOrdinal α) :
    SameStage S A α := by
  have he := mem_evens_of_isLimitOrdinal hα hl
  have hl' : α ∈ limits (aleph2In M.carrier) := ZFSet.mem_sep.mpr ⟨hα, hl⟩
  exact (h α hα (hf.even α he hα)).trans (.trans (.mix_left _ he) (.mix_left _ hl'))

end TopologyByExample.Forcing
