/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialityPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FilterMiller.Model
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.BigFamilyRows
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Iterand
import TopologyByExample.Forcing.TrivialInPowerRows.BigFamilyEscape

/-!
# Trivial automorphisms with the forcing with big families

Add the forcing with big families to the iteration of Silver forcing and Cohen forcing. Then
`𝔟 = ℵ₁` and `𝔰 = cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂` in the last model. The forcing with big families keeps
escapes, so each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with
finite rows. There are such models with and without Souslin trees, and with each value of
`2^ℵ₁ > 𝔠`.

* `exists_bigFamilies_noTree_automorphismsInduced`, `exists_bigFamilies_tree_automorphismsInduced`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration ProperPreservation PartitionPromise
open TrivialGluing Silver RowHitting

/-- The values which the forcing with big families gives. -/
private theorem givesValues_bigFamilies {C : Iterands.{u}}
    (hC : ∀ M, Supplies (C M) fun N Q ↦ RowPreserving N.carrier Q) :
    GivesValues cohens (fun M ↦ FilterMiller.iterSpec M) C
      false false true true true false false := by
  intro M T hT hCH hTr hAll G hG
  have hAr := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
  let Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop := fun N Q ↦
    RowPreservingOn N.carrier Q columnRows lowerRight
  have hD : Supplies _ Φ := supplies_limitMix
    (supplies_mix hT (hAr.mono fun _ _ h ↦ RowPreservingFor.on (h columnRows))
      (supplies_silver_rowPreserving.mono fun _ _ h ↦ RowPreservingFor.on (h columnRows)))
    (FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
      FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem)
  have hb : BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
    csIter_bounding hCH hAll.proper isLimitOrdinal_aleph2In.2.2 (fun _ hγ _ hK ↦
      alternate_stage (Φ := Φ) hD
        ((hC M).mono fun _ _ h ↦ RowPreservingFor.on (h columnRows)) hγ hK)
      (ZFSet.mem_insert _ _) hG
  have hs := hAll.not_splitting hCH hG FilterMiller.supplies_addsUnsplit.cofinally_nonlimit
  have hcov := hAll.not_meagreCovering hCH hG
    (cofinally_silverMix_left hT hTr (supplies_cohen_addsCohen M _ _))
  exact .of_large (iff_of_false Bool.false_ne_true hs)
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hcov)
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

/-- A model of `𝔟 = ℵ₁` and `𝔰 = cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`,
without Souslin trees, in which each automorphism of the subsets of `ω` modulo finite sets is
induced by a relation with finite rows. -/
theorem exists_bigFamilies_noTree_automorphismsInduced (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree_of_iterand isCatcher_cohen
    (givesValues_bigFamilies fun _ ↦ supplies_treePoset_rowPreserving _ _)
    (fun _ ↦ FilterMiller.supplies_isPicIn)
    (fun _ ↦ FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸ FilterMiller.fmPoset_keepsEscape)
    (fun _ ↦ FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal) power

/-- A model of `𝔟 = ℵ₁` and `𝔰 = cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`,
with a Souslin tree and without uncountable `Q`-sets, in which each automorphism of the subsets of
`ω` modulo finite sets is induced by a relation with finite rows. -/
theorem exists_bigFamilies_tree_automorphismsInduced (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree_of_iterand isCatcher_cohen
    (givesValues_bigFamilies fun M ↦ supplies_cohen_rowPreserving M _ _)
    (fun _ ↦ FilterMiller.supplies_isPicIn)
    (fun _ ↦ FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸ FilterMiller.fmPoset_keepsEscape)
    (fun _ ↦ FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ fun _ hH _ hT hTS ↦
      FilterMiller.fmPoset_souslin N hT hTS hH) power

assert_standard_axioms exists_bigFamilies_noTree_automorphismsInduced
assert_standard_axioms exists_bigFamilies_tree_automorphismsInduced

end TopologyByExample.Forcing.TrivialInPowerRows
