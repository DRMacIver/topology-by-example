/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.LindelofCones.Sentences
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.JointProfiles.Localize
import TopologyByExample.Forcing.LadderRows.TwoIterands
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.FilterMiller.Real
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.Mathias.Real
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.BigFamilyRows
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Ladder uniformisation in models obtained from two iterands

Models of `𝔠 = ℵ₂` without Souslin trees in which ladder uniformisation holds, with their profiles
and with both values of `2^ℵ₁ > 𝔠`:

* `exists_mathias_cohen_ladder`: Mathias and Cohen forcing, `ℵ₁ < 𝔰, 𝔟, cov(ℳ)`;
* `exists_bigFamilies_cohen_ladder`: filter Miller and Cohen forcing, `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`;
* `exists_promise_wide_ladder`: the forcing with promises and wide trees, `𝔡 = ℵ₁ < non(ℳ)`, without
  partitions of Cantor space into `ℵ₁` closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing RowHitting UniverseProfile
  PartitionPromise PartitionForcing.Different LadderPoset

/-- **Mathias and Cohen forcing with ladder uniformisation**, without Souslin trees. -/
theorem exists_mathias_cohen_ladder (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_noTree_two.{u}
    mathiasIterSpec (fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
    (fun M ↦ supplies_cohen_isPicIn M _ _)
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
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

/-- **Filter Miller and Cohen forcing with ladder uniformisation**, without Souslin trees. -/
theorem exists_bigFamilies_cohen_ladder (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_noTree_two.{u}
    FilterMiller.iterSpec (fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun _ ↦ FilterMiller.supplies_isPicIn) (fun M ↦ supplies_cohen_isPicIn M _ _)
    (fun _ ↦ FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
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

/-- **Forcing with promises, wide trees and ladder uniformisation**, without Souslin trees. -/
theorem exists_promise_wide_ladder (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_noTree_two.{u}
    (fun M ↦ promiseSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ wideSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_promise_isPicIn M _ _) (fun M ↦ supplies_wide_isPicIn M _ _)
    (fun M ↦ supplies_promise_addsReal M _ _)
    (fun M E L S hCH hAll G hG ↦ .of_dominating
      ((bounding_iteration hAll.proper (fun _ hγ _ hK _ hH ↦ S.mixedTwo_stage (Φ := GivesBounding)
        (supplies_promise_givesBounding M _ _) (supplies_wide_givesBounding M _ _)
        (fun _ _ h ↦ givesBounding_of_totallyProper h) hγ hK _ hH) _ (ZFSet.mem_insert _ _)
          G hG).dominatingNumberEqAleph1In (subset_genericExtension _ hG.one_mem) hCH
        (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG))
      (iff_of_true rfl (hAll.not_meagreUniformity hG
        (supplies_wide_makesMeagre M _ _).cofinally_nonlimit))
      (iff_of_false Bool.false_ne_true (PartitionPromise.not_closedPartitionIn_of_avoiding
        ((promiseStages_limitMix _ _ _ _).avoiding_of_chStages hAll hG)))) power
  exact ⟨N, h⟩

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_mathias_cohen_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_bigFamilies_cohen_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_promise_wide_ladder
