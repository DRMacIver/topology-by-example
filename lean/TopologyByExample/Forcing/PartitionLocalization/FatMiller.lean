/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionLocalization.Spec
public import TopologyByExample.Forcing.PartitionLocalization.SplittingMiller
public import TopologyByExample.Forcing.PartitionTight.Chains
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.TotallyProper
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# Fat trees and Miller forcing

Fat trees localise for the same widths and bounds as the splitting posets and make the
old reals meagre. They also preserve chains. Together with Miller forcing and totally proper
iterands they give small splitting, bounding and covering numbers, and large dominating
and uniformity numbers for category.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel ProperIteration ProperPreservation CreatureModel PartitionTight
open PartitionForcing PartitionForcing.Different

variable {M : CTM.{u}} {b : ZFSet.{u}} (D : CreatureQSet.Params M.carrier) (hb : b ∈ M.carrier)

/-- Fat trees preserve chains when the parameters belong to the submodel. -/
theorem supplies_fat_chainPreserving :
    Supplies (fatSpec D hb) fun N Q ↦
      IndexedRows.ChainPreserving N.carrier Q (ZFSet.pair primSet (code D)) :=
  (fatDescribed D).supplies_spec hb fun _ hN _ _ _ _ ↦
    (fusing (D := D) hN).chainPreserving fun _ _ A hP hl hc ↦
      mem_submodel hN A hP hl (hasParams_of_code A hc)

/-- The two iterands may be interleaved in any order with totally proper forcings.
Both must occur cofinally. -/
theorem last_model_fat_miller {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
    (hCH : CHIn M.carrier) (hAll : AllPic S)
    (h : ∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop,
      Supplies (fatSpec D hb) Φ → Supplies (millerIterSpec M) Φ →
        (∀ N Q, RowHitting.TotallyProper N.carrier Q → Φ N Q) → Supplies S Φ)
    (hF : ∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop,
      Supplies (fatSpec D hb) Φ → Cofinally S Φ)
    (hM : ∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop,
      Supplies (millerIterSpec M) Φ → Cofinally S Φ)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    InvariantValues (M.extend _ hG).carrier true false true false true false false ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      OneBoundLocalizationIn (M.extend _ hG).carrier := by
  obtain ⟨F, hw, hb'⟩ := exists_splittingPoset (CreatureTower.treeFacts D)
  have hf : Supplies (fatSpec D hb) F.Localizes := by
    unfold SplittingPoset.Localizes
    rw [hw, hb']
    exact supplies_localizes D hb
  have hm := isPartner_miller F
  have hL := h (fun N Q ↦ M.carrier ⊆ N.carrier → F.Localizes N Q)
    (hf.mono fun _ _ hl _ ↦ hl) (hm.localizes.mono fun _ _ hl _ ↦ hl)
    fun _ _ ht hs _ hH ↦ localizesIn_of_slalom hs (slalom_of_totallyProper ht hH) _ _
  have hr := h (PreservesIntervals M)
    ((fatDescribed D).supplies_spec hb fun _ hN _ _ _ _ _ hpM hp ↦
      rowPreservingOn_intervals (fatPoset_isProper hN) (fatPoset_bounding hN) (hN hpM) hp)
    (fun β hβ P ho Q h₁ h₂ h₃ K hK p hpM hp ↦ hm.rows p hpM hp β hβ P ho Q h₁ h₂ h₃ K hK)
    fun _ _ ht p _ _ ↦ RowHitting.RowPreservingFor.on (ht.rowPreserving (intervalRows p))
  exact last_model_splitting_unbounded (F := F) hCH (hAll.chStages hCH)
    (fun γ hγ K hK ↦ hL.stage γ hγ K hK (subset_genericExtension _ hK.one_mem)) hr.stage
    (hF _ ((supplies_makesMeagre D hb).mono fun _ _ he _ _ ↦ he))
    (hM _ supplies_miller_addsUnbounded)
    (hM _ (supplies_miller.mono fun N _ he ↦ he ▸ addsReal_miller N)) hw hb' hG

end TopologyByExample.Forcing.PartitionLocalization
