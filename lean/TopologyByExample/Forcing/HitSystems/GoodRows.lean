/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Iterand
public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
import TopologyByExample.Forcing.OstaszewskiFull.SilverRows
import TopologyByExample.Forcing.HitSystems.CreatureRows
import TopologyByExample.Forcing.HitSystems.GoodFamilies
import TopologyByExample.Forcing.FiniteNorm.AlternateModel
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.FiniteNorm.Localize
import TopologyByExample.Forcing.FiniteNorm.Real
import TopologyByExample.Forcing.FiniteNorm.Souslin
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Uncountable `Q`-sets with large splitting number and countably compact dense systems

The iterations of splitting posets and of the forcing with good families which give models with an
uncountable `Q`-set and `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` keep a full system of neighbourhoods of the ground
model. So there is such a model with a Souslin tree and a countably compact dense system.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation SubOstaszewski CreatureTower
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding IsFamily

/-- Over each countable transitive model there is an iteration whose iterands add unsplit reals,
localize functions and keep full systems. -/
theorem FiniteNorm.exists_unsplitIteration_keepsHit (M : CTM.{u}) :
    ∃ U : FiniteNorm.UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier),
      Supplies U.T (KeepsHit ⊤) := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  refine ⟨.ofDescribed (fkDescribed M.carrier) (fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small) ht)
    (hasInjectionIn_trans (finSeqs_mem_of_mem hω) hω aleph1In_mem isCountableIn_finSeqs_omega
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    fun N hN _ _ _ _ ↦ ⟨fkPoset_isPicIn, fkPoset_almostBounding, fkPoset_souslin N,
      fkPoset_localizes hN, fkPoset_addsUnsplit N⟩, ?_⟩
  have h (N : CTM.{u}) : KeepsHit ⊤ N (fkPoset N.carrier) := fun T hT hd hf H hH ↦
    isHitIn_top.mpr (fkPoset_isFullIn N hT hd (isHitIn_top.mp hf) hH)
  exact (fkDescribed M.carrier).supplies_spec (empty_mem _) fun N _ _ _ _ _ ↦ h N

/-- **An uncountable `Q`-set with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, a Souslin tree and a countably compact
dense system.** The model satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_unsplit_tree_compactDenseSystem :
    ∃ N : CTM.{u}, (withQSet false false true false true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, h𝒲, h𝓑, -, s, hs, hF⟩ := exists_splittingPoset_fullDescribed (treeFacts D)
  obtain ⟨U, hUk⟩ : ∃ U : FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑, Supplies U.T (KeepsHit ⊤) := by
    rw [h𝒲, h𝓑]
    exact FiniteNorm.exists_unsplitIteration_keepsHit M
  obtain ⟨b, hb, hB⟩ : ∃ b ∈ M.carrier, IsBookkeeping M b := by
    obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book (hM.gch rfl)
    exact ⟨b, hb, hbf, hbs⟩
  have hT := FiniteNorm.isCompanion_unsplit U
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (F.withSplitting hb U.T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have htree := existsSouslinTree_withSplitting hb hM hT.toIsLocalizing
    (U.supplies.mono fun _ _ h ↦ h.souslin) hG
  obtain ⟨hQ, hcov, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hB.1 hB.2
    (cofinally_withSplitting hb (U.supplies.mono fun _ _ h ↦ h.unsplit) hB) hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_withQSet ?_
    (iff_of_false Bool.false_ne_true (not_not_intro htree)) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    (existsHitSystemIn_iteration (w := ⊤) le_top hM.diamond (hT.allPic hb).proper
      (fun _ hγ _ hK ↦ F.withSplitting_stage hb (supplies_fullDescribed_keepsHit hF hb) hUk hγ hK)
      hG).existsCompactDenseSystemIn le_top⟩
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing
