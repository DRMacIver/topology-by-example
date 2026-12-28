/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.LadderRows.General
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.FilterMiller.Souslin
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.HitSystems.BigRows
import TopologyByExample.Forcing.HitSystems.MathiasRows
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.Mathias.Souslin
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.OstaszewskiFull.MoreRows
import TopologyByExample.Forcing.OstaszewskiFull.WideRows
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Ladder uniformisation in models obtained from two iterands

Each construction gives models of `𝔠 = ℵ₂` with ladder uniformisation and a countably
compact dense system for both values of Souslin's hypothesis and both values of `2^ℵ₁ > 𝔠`.

* Mathias and Cohen forcing give `ℵ₁ < 𝔰, 𝔟, cov(ℳ)`.
* Filter Miller and Cohen forcing give `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`.
* The forcing with promises and wide trees gives `𝔡 = ℵ₁ < non(ℳ)` without
  partitions of Cantor space into `ℵ₁` nonempty closed sets.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing RowHitting UniverseProfile
  PartitionPromise PartitionForcing.Different LadderPoset SubOstaszewski

/-- **Mathias and Cohen forcing with ladder uniformisation**. -/
theorem exists_mathias_cohen_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_ladder_two.{u} tree
    mathiasIterSpec (fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
    (fun M ↦ supplies_cohen_isPicIn M _ _)
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
    (fun _ ↦ supplies_mathias.mono fun N _ h ↦ h ▸ preservesSouslin_mathias N)
    (fun M ↦ supplies_cohen_preservesSouslin M _ _)
    le_rfl (fun _ ↦ supplies_mathias_keepsHit) (fun _ ↦ supplies_cohen_keepsHit _ _)
    (fun M E L S hCH hAll G hG ↦ by
      have hb := hAll.not_bounding hG supplies_mathias_addsDominating.cofinally_limit
      have hs := hAll.not_splitting hG supplies_mathias_addsUnsplit.cofinally_limit
      have hcov := hAll.not_meagreCovering hG
        (supplies_cohen_addsCohen M _ _).cofinally_nonlimit
      exact .of_large (iff_of_false Bool.false_ne_true hs) (iff_of_true rfl hb)
        (iff_of_true rfl hcov)
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
        (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
        (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)) power
  exact ⟨N, h⟩

/-- **Filter Miller and Cohen forcing with ladder uniformisation**. -/
theorem exists_bigFamilies_cohen_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_ladder_two.{u} tree
    FilterMiller.iterSpec (fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun _ ↦ FilterMiller.supplies_isPicIn) (fun M ↦ supplies_cohen_isPicIn M _ _)
    (fun _ ↦ FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
    (fun _ ↦ FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ fun _ hH _ hT hTS ↦
      FilterMiller.fmPoset_souslin N hT hTS hH)
    (fun M ↦ supplies_cohen_preservesSouslin M _ _)
    le_top (fun _ ↦ supplies_fmPoset_keepsHit) (fun _ ↦ supplies_cohen_keepsHit _ _)
    (fun M E L S hCH hAll G hG ↦ by
      have hs := hAll.not_splitting hG FilterMiller.supplies_addsUnsplit.cofinally_limit
      have hcov := hAll.not_meagreCovering hG
        (supplies_cohen_addsCohen M _ _).cofinally_nonlimit
      have hb : BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
        csIter_bounding hCH hAll.proper isLimitOrdinal_aleph2In.2.2
          (fun γ hγ K hK ↦ S.mixedTwo_stage
            (Φ := fun N Q ↦ RowPreservingOn N.carrier Q columnRows lowerRight)
            (FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
              FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem)
            ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ RowPreservingFor.on (h _))
            (fun _ _ h ↦ RowPreservingFor.on (h.rowPreserving _)) hγ hK)
          (ZFSet.mem_insert _ _) hG
      exact .of_large (iff_of_false Bool.false_ne_true hs)
        (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hcov)
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
        (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
        (not_borelIn_of_boundingNumberEqAleph1In hb)) power
  exact ⟨N, h⟩

/-- **Forcing with promises, wide trees and ladder uniformisation**. -/
theorem exists_promise_wide_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_ladder_two.{u} tree
    (fun M ↦ promiseSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ wideSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_promise_isPicIn M _ _) (fun M ↦ supplies_wide_isPicIn M _ _)
    (fun M ↦ supplies_promise_addsReal M _ _)
    (fun M ↦ (supplies_promise_finitelyDecisive M _ _).mono fun _ _ ↦
      preservesSouslin_of_finitelyDecisive)
    (fun M ↦ supplies_wide_preservesSouslin M _ _)
    le_top (fun _ ↦ (supplies_promise_keepsFull _ _).mono fun _ _ ↦ keepsHit_top.mpr)
    (fun _ ↦ (supplies_wide_keepsFull _ _).mono fun _ _ ↦ keepsHit_top.mpr)
    (fun M E L S hCH hAll G hG ↦ .of_dominating
      ((bounding_iteration hAll.proper (fun _ hγ _ hK _ hH ↦ S.mixedTwo_stage (Φ := GivesBounding)
        (supplies_promise_givesBounding M _ _) (supplies_wide_givesBounding M _ _)
        (fun _ _ h ↦ givesBounding_of_totallyProper h) hγ hK _ hH) _ (ZFSet.mem_insert _ _)
          G hG).dominatingNumberEqAleph1In (subset_genericExtension _ hG.one_mem) hCH
        (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG))
      (iff_of_true rfl (hAll.not_meagreUniformity hG
        (supplies_wide_makesMeagre M _ _).cofinally_nonlimit))
      (iff_of_false Bool.false_ne_true (BoundedQSet.not_closedPartitionIn_of_avoiding
        ((promiseStages_limitMix _ _ _ _).avoiding_of_chStages hAll hG)))) power
  exact ⟨N, h⟩

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_mathias_cohen_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_bigFamilies_cohen_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_promise_wide_ladder
