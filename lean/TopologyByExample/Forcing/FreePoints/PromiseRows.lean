/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.PointFamilies.Internal
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.FilterMiller.Real
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.Laver.Splitting
import TopologyByExample.Forcing.Mathias.Real
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.BigFamilyRows
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.FreePoints.Frame
import TopologyByExample.Forcing.FreePoints.SmallPromise
import TopologyByExample.Forcing.PartitionPromise.Uniformity

/-!
# Free sets of points without closed partitions

The profiles in which `𝔡 = ℵ₁` and Cantor space has no partition into `ℵ₁` closed sets hold in
models without Souslin trees in which every point family has an uncountable free set of points, with
either value of `2^ℵ₁`.

* `exists_promise_pointFamiliesFreeIn`: the forcing with promises, `𝔡 = non(ℳ) = ℵ₁`;
* `exists_promise_wide_pointFamiliesFreeIn`: the forcing with promises and wide trees,
  `𝔡 = ℵ₁ < non(ℳ)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing RowHitting UniverseProfile
  PartitionPromise PartitionForcing.Different

/-- **The forcing with promises with free sets of points**, without Souslin trees. -/
theorem exists_promise_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn_one fewSpec
    (fun M ↦ supplies_fewSpec (supplies_promise_isPicIn M _ _)) smallNames_fewSpec
    (fun M ↦ supplies_fewSpec (supplies_promise_addsReal M _ _))
    (fun M J hCH hJ hAll G hG ↦ .of_dominating
      ((bounding_iteration hAll.proper (fun _ hγ _ hK _ hH ↦ hJ.freeMix_stage_one
        (Φ := GivesBounding) (supplies_fewSpec (supplies_promise_givesBounding M _ _))
        (fun _ _ h ↦ givesBounding_of_totallyProper h) hγ hK _ hH) _ (ZFSet.mem_insert _ _)
          G hG).dominatingNumberEqAleph1In (subset_genericExtension _ hG.one_mem) hCH
        (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG))
      (iff_of_false Bool.false_ne_true (not_not_intro (csIter_meagreUniformityEqAleph1In hCH
        isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ hJ.freeMix_stage_one
          (Φ := fun N Q ↦ RowPreserving N.carrier Q)
          (supplies_fewSpec (supplies_promise_rowPreserving M _ _))
          (fun _ _ h ↦ h.rowPreserving) hγ hK) (ZFSet.mem_insert _ _) hG)))
      (iff_of_false Bool.false_ne_true (PartitionPromise.not_closedPartitionIn_of_avoiding
        ((promiseStages_nonlimit_of_supplies (supplies_fewSpec (supplies_promise M _ _))
          _ _).avoiding hCH hAll hG)))) power

/-- **The forcing with promises and wide trees with free sets of points**, without Souslin trees. -/
theorem exists_promise_wide_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn fewSpec
    (fun M ↦ wideSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_fewSpec (supplies_promise_isPicIn M _ _))
    (fun M ↦ supplies_wide_isPicIn M _ _) smallNames_fewSpec
    (fun M ↦ .of_forall (BoundedQSet.isBackdrop_wide M).small)
    (fun M ↦ supplies_fewSpec (supplies_promise_addsReal M _ _))
    (fun M J hCH hJ hAll G hG ↦ .of_dominating
      ((bounding_iteration hAll.proper (fun _ hγ _ hK _ hH ↦ hJ.freeMix_stage
        (Φ := GivesBounding) (supplies_fewSpec (supplies_promise_givesBounding M _ _))
        (supplies_wide_givesBounding M _ _)
        (fun _ _ h ↦ givesBounding_of_totallyProper h) hγ hK _ hH) _ (ZFSet.mem_insert _ _)
          G hG).dominatingNumberEqAleph1In (subset_genericExtension _ hG.one_mem) hCH
        (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG))
      (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
        (supplies_wide_makesMeagre M _ _).cofinally_limitSucc))
      (iff_of_false Bool.false_ne_true (PartitionPromise.not_closedPartitionIn_of_avoiding
        ((promiseStages_nonlimit_of_supplies (supplies_fewSpec (supplies_promise M _ _))
          _ _).avoiding hCH hAll hG)))) power

assert_standard_axioms exists_promise_pointFamiliesFreeIn
assert_standard_axioms exists_promise_wide_pointFamiliesFreeIn

end TopologyByExample.Forcing
