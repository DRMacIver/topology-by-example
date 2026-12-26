/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.TightnessModels.FamilyTasks
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.FiniteNorm.AlternateModel
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets

/-!
# Uniformising towers with an uncountable `Q`-set and `𝔟 = ℵ₁ < 𝔡`

The iterations of splitting posets with Miller forcing, or with iterands which add unsplit reals,
give models with an uncountable `Q`-set and `𝔟 = cov(ℳ) = ℵ₁`. At some of the stages without a task
we use the posets which code relations on the differences of a tower of the ground model. The
profiles do not change, and there is a uniformising tower in the last model.

The proofs of the profiles repeat those in `Forcing/JointProfiles/CreatureQSets.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation LevelCoding
open TowerCoding (exists_servesFreeStages)
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

/-- **Uniformising towers with an uncountable `Q`-set and `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`.** The
argument says whether there are no Souslin trees. -/
theorem exists_qSet_splitting_uniformisingTower (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsUniformisingTowerIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨K, -⟩ := exists_clubData hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts K.D)
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s
  obtain ⟨s, hs⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  obtain ⟨b, hb, b', hb', hB, hfree⟩ := exists_servesFreeStages (hM.gch rfl)
  have hR := isPartner_withClubs K hσ hs hb' h𝒲 h𝓑 (isPartner_miller F)
  obtain ⟨T, hT, hS, G, hG, hs'⟩ := F.exists_filler hb hM hB (fun _ h ↦ h.toIsLocalizing) hR
    (fun _ hk ↦ isPartner_withTrees hb hk hR) (supplies_withClubs_preservesSouslin K hσ hs hb'
      (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N)) sh
  obtain ⟨hc, h⟩ := hT.holds hb (hM.gch rfl) hB hG
    (cofinally_of_sameStage_clubs K hσ hs hb' hfree hS supplies_miller_addsUnbounded) hs'
  exact ⟨_, h, hc,
    existsUniformisingTowerIn_withSplitting K hσ hs hb hb' hCH h𝒲 h𝓑 hT.toIsLocalizing hfree hS hG⟩

/-- **Uniformising towers with an uncountable `Q`-set and `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`.** The argument
says whether there are no Souslin trees. -/
theorem exists_qSet_unsplit_uniformisingTower (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsUniformisingTowerIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨K, -⟩ := exists_clubData hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts K.D)
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s
  obtain ⟨s, hs⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  obtain ⟨U⟩ : Nonempty (FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑) :=
    h𝒲 ▸ h𝓑 ▸ FiniteNorm.nonempty_unsplitIteration M
  obtain ⟨b, hb, b', hb', hB, hfree⟩ := exists_servesFreeStages (hM.gch rfl)
  have hR := isCompanion_withClubs K hσ hs hb' h𝒲 h𝓑 (FiniteNorm.isCompanion_unsplit U)
  obtain ⟨T, hT, hS, G, hG, hs'⟩ := F.exists_filler hb hM hB (fun _ h ↦ h.toIsLocalizing) hR
    (fun _ hk ↦ isCompanion_withTrees hb hk hR) (supplies_withClubs_preservesSouslin K hσ hs hb'
      (U.supplies.mono fun _ _ h ↦ h.souslin)) sh
  obtain ⟨hc, h⟩ := hT.holds hb (hM.gch rfl) hB hG
    (cofinally_of_sameStage_clubs K hσ hs hb' hfree hS (U.supplies.mono fun _ _ h ↦ h.unsplit)) hs'
  exact ⟨_, h, hc,
    existsUniformisingTowerIn_withSplitting K hσ hs hb hb' hCH h𝒲 h𝓑 hT.toIsLocalizing hfree hS hG⟩

assert_standard_axioms exists_qSet_splitting_uniformisingTower
assert_standard_axioms exists_qSet_unsplit_uniformisingTower

end TopologyByExample.Forcing.UniverseProfile
