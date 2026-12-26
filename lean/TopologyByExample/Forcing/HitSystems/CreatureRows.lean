/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Instance
public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
import TopologyByExample.Forcing.HitSystems.Creature
import TopologyByExample.Forcing.OstaszewskiFull.Steps
import TopologyByExample.Forcing.OstaszewskiFull.SilverRows
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# Uncountable `Q`-sets with large dominating number and countably compact dense systems

The iterations of splitting posets and Miller forcing which give models with an uncountable `Q`-set
and `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)` keep a full system of neighbourhoods of the ground model. So
there is such a model with a Souslin tree and a countably compact dense system.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation SubOstaszewski
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

/-- The splitting posets given by trees keep full systems. -/
theorem CreatureModel.supplies_fullDescribed_keepsHit {M : CTM.{u}} {D : Params M.carrier}
    {F : SplittingPoset M} {s b : ZFSet.{u}} {hs : Width M.carrier Num.s' s}
    (hF : F.E = fullDescribed D hs) (hb : b ∈ M.carrier) :
    Supplies (F.E.spec hb) (KeepsHit ⊤) := by
  rw [hF]
  exact (fullDescribed D hs).supplies_spec hb fun N hN _ _ hc hg ↦
    keepsHit_top.mpr fun _ hT hd hf _ hH ↦ Params.poset_isFullIn N hN omega_mem
      (target_mem (hN aleph1In_mem) hc hg) hT hd hf hH

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`, a Souslin tree and a countably
compact dense system.** The model satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_splitting_tree_compactDenseSystem :
    ∃ N : CTM.{u}, (withQSet true false true false true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, -, -, -, s, hs, hF⟩ := exists_splittingPoset_fullDescribed (CreatureTower.treeFacts D)
  obtain ⟨b, hb, hB⟩ : ∃ b ∈ M.carrier, IsBookkeeping M b := by
    obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book (hM.gch rfl)
    exact ⟨b, hb, hbf, hbs⟩
  have hT := isPartner_miller F
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb (millerIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have htree := existsSouslinTree_withSplitting hb hM hT.toIsLocalizing
    (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N) hG
  have hd := (hT.allPic hb).not_dominating hCH hG
    (cofinally_withSplitting hb supplies_miller_addsUnbounded hB)
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hB.1 hB.2 hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_withQSet ?_
    (iff_of_false Bool.false_ne_true (not_not_intro htree)) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    (existsHitSystemIn_iteration (w := ⊤) le_top hM.diamond (hT.allPic hb).proper
      (fun _ hγ _ hK ↦ F.withSplitting_stage hb (supplies_fullDescribed_keepsHit hF hb)
        (supplies_miller_keepsFull.mono fun _ _ ↦ keepsHit_top.mpr) hγ hK)
      hG).existsCompactDenseSystemIn le_top⟩
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing
