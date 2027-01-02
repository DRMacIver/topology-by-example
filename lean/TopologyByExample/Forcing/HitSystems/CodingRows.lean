/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.QSets
public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.Combinatorics.TowerOfCH
import TopologyByExample.Forcing.HitSystems.Coding
import TopologyByExample.Forcing.OstaszewskiFull.SilverRows
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.RandomGuess.Model
import TopologyByExample.Forcing.Universe.Partition

/-!
# Uncountable `Q`-sets with small uniformity of category and countably compact dense systems

The iterations of coding posets and Miller forcing which give models with an uncountable `Q`-set and
`non(ℳ) = ℵ₁ < 𝔡` keep a full system of neighbourhoods of the ground model. So there is such a model
with a Souslin tree and a countably compact dense system.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation SubOstaszewski
open PartitionForcing hiding stagePoset

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, a Souslin tree and a countably
compact dense system.** The model satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_coding_tree_compactDenseSystem :
    ∃ N : CTM.{u}, (withQSet true false true false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := UniverseProfile.exists_codingGround M (hM.gch rfl)
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book (hM.gch rfl)
  have hbF := isFunction_of_isFunc hbf
  have hT := RandomGuess.companion_miller D
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (D.spec hb (millerIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have htree := existsSouslinTree_of_stages hM (hT.allPic D.ground hb)
    (RandomGuess.CodingGround.preservesSouslin hb hT
      (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N)) hG
  have hfull := RandomGuess.CodingGround.atStages hb hT
    (supplies_miller_keepsFull.mono (Ψ := KeepsHit ⊤) fun _ _ ↦ keepsHit_top.mpr)
    fun _ hN _ hY hc ↦ keepsHit_top.mpr fun _ hT hd hf _ hH ↦
      RandomGuess.codePoset_isFullIn D.ground hN hY hc hT hd hf hH
  have hd := (hT.allPic D.ground hb).not_dominating hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ supplies_miller_addsUnbounded hβ
      (fun hs ↦ ((mem_tasks hbF hβ hβb).mp hs).1 rfl) hK⟩
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := RandomGuess.CodingGround.last_model hb hT (hM.gch rfl)
    hbf hbs hG fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_withQSet ?_
    (iff_of_false Bool.false_ne_true (not_not_intro htree)) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    (existsHitSystemIn_iteration (w := ⊤) le_top hM.diamond (hT.allPic D.ground hb).proper hfull
      hG).existsCompactDenseSystemIn le_top⟩
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing
