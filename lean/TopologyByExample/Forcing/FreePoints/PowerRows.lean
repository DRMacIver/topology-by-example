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

/-!
# Free sets of points in models without Souslin trees

Models of `𝔠 = ℵ₂` without Souslin trees in which every point family has an uncountable free set of
points, with their profiles and with either truth value of `2^ℵ₁ > 𝔠`:

* `exists_sacks_pointFamiliesFreeIn`: Sacks forcing, `𝔡 = non(ℳ) = ℵ₁`, with a partition of Cantor
  space into `ℵ₁` closed sets;
* `exists_wide_pointFamiliesFreeIn`: wide trees, `𝔡 = ℵ₁ < non(ℳ)`, with such a partition;
* `exists_miller_pointFamiliesFreeIn`: Miller forcing, `non(ℳ) = cov(ℳ) = ℵ₁ < 𝔡`;
* `exists_cohen_pointFamiliesFreeIn`: Cohen forcing, `non(ℳ) = ℵ₁ < cov(ℳ)`;
* `exists_narrow_pointFamiliesFreeIn`: `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`;
* `exists_bigFamilies_pointFamiliesFreeIn`: filter Miller forcing, `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`;
* `exists_bigFamilies_cohen_pointFamiliesFreeIn`: filter Miller and Cohen forcing,
  `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`;
* `exists_laver_pointFamiliesFreeIn`: Laver forcing, `𝔰 = ℵ₁ < 𝔟`, with Borel's conjecture;
* `exists_hechler_pointFamiliesFreeIn`: Hechler forcing, `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`;
* `exists_mathias_pointFamiliesFreeIn`: Mathias forcing, `ℵ₁ < 𝔰, 𝔟`, with Borel's conjecture;
* `exists_mathias_cohen_pointFamiliesFreeIn`: Mathias and Cohen forcing, `ℵ₁ < 𝔰, 𝔟, cov(ℳ)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing RowHitting UniverseProfile
  PartitionPromise PartitionForcing.Different

/-- **Sacks forcing with free sets of points**, without Souslin trees. -/
theorem exists_sacks_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn_one
    sacksIterSpec (fun M ↦ supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks)
    (fun _ ↦ smallNames_sacks)
    (fun M ↦ supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _)
    (fun M J hCH hJ hAll G hG ↦ by
      obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
      refine .of_sacks ?_ (h.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦ hJ.freeMix_stage_one
        (Φ := fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C
          (PartitionTight.Index M.carrier) B X)
        (supplies_sacks.mono fun N _ hQ ↦ hQ ▸ PartitionTight.preservesLines_sacksPoset
          fun θ N' hN hX ↦ (h.params N.carrier θ N' hN hX).2.2)
        (fun _ _ h ↦ PartitionTight.preservesLines_of_totallyProper h) hγ hK) hG)
      exact csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ hJ.freeMix_stage_one (Φ := fun N Q ↦ RowPreserving N.carrier Q)
          (supplies_sacks.mono fun _ _ h ↦ h ▸ PartitionTight.rowPreserving_sacks)
          (fun _ _ h ↦ h.rowPreserving) hγ hK) (ZFSet.mem_insert _ _) hG) power

/-- **Wide trees with free sets of points**, without Souslin trees. -/
theorem exists_wide_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn_one
    (fun M ↦ wideSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_wide_isPicIn M _ _)
    (fun M ↦ .of_forall (BoundedQSet.isBackdrop_wide M).small)
    (fun M ↦ (supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre)
    (fun M J hCH hJ hAll G hG ↦ by
      obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
      obtain ⟨Y, hY, hYJ⟩ := h.withParam (nodeCode_mem M)
      have hP := hY.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦ hJ.freeMix_stage_one
        (Φ := fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C
          (PartitionTight.Index M.carrier) B Y)
        (PartitionTight.supplies_wide_preservesLines M _ _ hYJ)
        (fun _ _ h ↦ PartitionTight.preservesLines_of_totallyProper h) hγ hK) hG
      exact .of_dominating
        (not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP)
        (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
          (supplies_wide_makesMeagre M _ _).cofinally_nonlimit)) (iff_of_true rfl hP)) power

/-- **Miller forcing with free sets of points**, without Souslin trees. -/
theorem exists_miller_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn_one
    millerIterSpec (fun M ↦ supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller)
    (fun _ ↦ smallNames_miller)
    (fun M ↦ supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _)
    (fun M J hCH hJ hAll G hG ↦ .of_miller
      (csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ hJ.freeMix_stage_one (Φ := fun N Q ↦ RowPreserving N.carrier Q)
          (supplies_miller.mono fun _ _ h ↦ h ▸ rowPreserving_miller)
          (fun _ _ h ↦ h.rowPreserving) hγ hK) (ZFSet.mem_insert _ _) hG)
      (AllLaver.meagreCoveringEqAleph1In (fun γ hγ K hK ↦ hJ.freeMix_stage_one
        (Φ := fun _ Q ↦ HasLaverProperty Q) supplies_miller_hasLaverProperty
        (fun _ _ h ↦ hasLaverProperty_of_totallyProper h) hγ hK) hAll.proper hCH hG)
      (hAll.not_dominating hCH hG supplies_miller_addsUnbounded.cofinally_nonlimit)) power

/-- **Cohen forcing with free sets of points**, without Souslin trees. -/
theorem exists_cohen_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn_one
    (niceCohen)
    (fun M ↦ (supplies_cohen_isPicIn M _ _).niceCohen)
    (fun _ ↦ smallNames_cohen)
    (fun M ↦ (supplies_cohen_addsReal M _ _).niceCohen)
    (fun M J hCH hJ hAll G hG ↦ by
      have hn := csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ hJ.freeMix_stage_one (Φ := fun N Q ↦ RowPreserving N.carrier Q)
          (supplies_cohen_rowPreserving M _ _).niceCohen (fun _ _ h ↦ h.rowPreserving) hγ hK)
        (ZFSet.mem_insert _ _) hG
      have hcov := hAll.not_meagreCovering hCH hG
        (supplies_cohen_addsCohen M _ _).niceCohen.cofinally_nonlimit
      have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
      exact .of_large
        (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
        (iff_of_false Bool.false_ne_true (not_not_intro hb))
        (iff_of_true rfl hcov) (iff_of_false Bool.false_ne_true (not_not_intro hn))
        (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
        (not_borelIn_of_boundingNumberEqAleph1In hb)) power

/-- **The model for `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)` with free sets of points**, without Souslin
trees. -/
theorem exists_narrow_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn_one
    (fun M ↦ niceNarrow M)
    (fun M ↦ (supplies_narrow_isPicIn M _ _).niceNarrow)
    (fun _ ↦ smallNames_narrow)
    (fun M ↦ (supplies_narrow_addsReal M _ _).niceNarrow)
    (fun M J hCH hJ hAll G hG ↦ by
      have hcov := hAll.not_meagreCovering hCH hG
        (supplies_narrow_addsCohen M _ _).niceNarrow.cofinally_nonlimit
      have hn := hAll.not_meagreUniformity hCH hG
        (supplies_narrow_makesMeagre M _ _).niceNarrow.cofinally_nonlimit
      obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
      obtain ⟨hb, hs⟩ := csIter_bounding_splitting hCH hAll.proper isLimitOrdinal_aleph2In.2.2
        hpM hp (fun γ hγ K hK ↦ hJ.freeMix_stage_one
          (Φ := fun N Q ↦ RowPreservingOn N.carrier Q (intervalRows p) (shrinking p))
          (supplies_narrow_rowPreservingOn M _ _ hpM hp).niceNarrow
          (fun _ _ h ↦ RowPreservingFor.on (h.rowPreserving _)) hγ hK)
        (ZFSet.mem_insert _ _) hG
      exact .of_large (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
        (iff_of_true rfl hcov) (iff_of_true rfl hn)
        (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
        (not_borelIn_of_boundingNumberEqAleph1In hb)) power

/-- **Filter Miller forcing with free sets of points**, without Souslin trees. -/
theorem exists_bigFamilies_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn_one
    FilterMiller.iterSpec (fun _ ↦ FilterMiller.supplies_isPicIn)
    (fun _ ↦ smallNames_filterMiller)
    (fun _ ↦ FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
    (fun M J hCH hJ hAll G hG ↦ by
      have hs := hAll.not_splitting hCH hG FilterMiller.supplies_addsUnsplit.cofinally_nonlimit
      obtain ⟨U, hu⟩ := exists_pPoint_of_ch hCH
      have hr := hu.reaping hCH (csIter_isProper _ hAll.proper) hG
        (csIter_generates hAll.proper (fun γ hγ K hK ↦ hJ.freeMix_stage_one (Φ := PreservesPPoints)
          FilterMiller.supplies_preservesPPoints (fun _ _ h ↦ h.preservesPPoints) hγ hK)
          hu _ _ G hG)
      have hb := hr.boundingNumberEqAleph1In
      have hf := Bool.false_ne_true
      exact .of_large (iff_of_false hf hs) (iff_of_false hf (not_not_intro hb))
        (iff_of_false hf (not_not_intro hr.meagreCoveringEqAleph1In))
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
        (mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs)
        (not_borelIn_of_boundingNumberEqAleph1In hb)) power

/-- **Filter Miller and Cohen forcing with free sets of points**, without Souslin trees. -/
theorem exists_bigFamilies_cohen_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn
    FilterMiller.iterSpec (niceCohen)
    (fun _ ↦ FilterMiller.supplies_isPicIn) (fun M ↦ (supplies_cohen_isPicIn M _ _).niceCohen)
    (fun _ ↦ smallNames_filterMiller) (fun _ ↦ smallNames_cohen)
    (fun _ ↦ FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
    (fun M J hCH hJ hAll G hG ↦ by
      have hs := hAll.not_splitting hCH hG FilterMiller.supplies_addsUnsplit.cofinally_nonlimit
      have hcov := hAll.not_meagreCovering hCH hG
        (supplies_cohen_addsCohen M _ _).niceCohen.cofinally_limitSucc
      have hb : BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
        csIter_bounding hCH hAll.proper isLimitOrdinal_aleph2In.2.2
          (fun γ hγ K hK ↦ hJ.freeMix_stage
            (Φ := fun N Q ↦ RowPreservingOn N.carrier Q columnRows lowerRight)
            (FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
              FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem)
            ((supplies_cohen_rowPreserving M _ _).niceCohen.mono
              fun _ _ h ↦ RowPreservingFor.on (h _))
            (fun _ _ h ↦ RowPreservingFor.on (h.rowPreserving _)) hγ hK)
          (ZFSet.mem_insert _ _) hG
      exact .of_large (iff_of_false Bool.false_ne_true hs)
        (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hcov)
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
        (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
        (not_borelIn_of_boundingNumberEqAleph1In hb)) power

/-- **Laver forcing with free sets of points**, without Souslin trees. -/
theorem exists_laver_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn_one
    laverIterSpec (fun M ↦ supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
    (fun _ ↦ smallNames_laver)
    (fun M ↦ supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _)
    (fun M J hCH hJ hAll G hG ↦ .of_laver
      (csIter_splittingNumberEqAleph1In hCH hAll.proper isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ hJ.freeMix_stage_one
          (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
          supplies_laver_rowPreservingFor (fun _ _ h ↦ h.rowPreserving _) hγ hK)
        (ZFSet.mem_insert _ _) hG)
      (hAll.not_bounding hCH hG supplies_laver_addsDominating.cofinally_nonlimit)
      (AllLaver.borelIn (fun γ hγ K hK ↦ hJ.freeMix_stage_one
        (Φ := fun _ Q ↦ HasLaverProperty Q) supplies_laver_hasLaverProperty
        (fun _ _ h ↦ hasLaverProperty_of_totallyProper h) hγ hK) hAll hCH
        supplies_laver_addsAvoiding.cofinally_nonlimit hG)) power

/-- **Hechler forcing with free sets of points**, without Souslin trees. -/
theorem exists_hechler_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn_one
    (fun M ↦ niceHechler M)
    (fun M ↦ (supplies_hechler_isPicIn M _ _).niceHechler)
    (fun _ ↦ smallNames_hechler)
    (fun M ↦ (supplies_hechler_addsReal M _ _).niceHechler)
    (fun M J hCH hJ hAll G hG ↦ by
      have hcov := hAll.not_meagreCovering hCH hG
        (supplies_hechler_addsCohen M _ _).niceHechler.cofinally_nonlimit
      have hb := hAll.not_bounding hCH hG
        (supplies_hechler_addsDominating M _ _).niceHechler.cofinally_nonlimit
      have hs := csIter_splittingNumberEqAleph1In hCH hAll.proper isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ hJ.freeMix_stage_one
          (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
          (supplies_hechler_rowPreservingFor _ _).niceHechler (fun _ _ h ↦ h.rowPreserving _) hγ hK)
        (ZFSet.mem_insert _ _) hG
      exact .of_large (iff_of_true rfl hs) (iff_of_true rfl hb) (iff_of_true rfl hcov)
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
        (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
        (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)) power

/-- **Mathias forcing with free sets of points**, without Souslin trees. -/
theorem exists_mathias_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn_one
    mathiasIterSpec (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
    (fun _ ↦ smallNames_mathias)
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
    (fun M J hCH hJ hAll G hG ↦ .of_mathias
      (hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_nonlimit)
      (hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_nonlimit)
      (AllLaver.borelIn (fun γ hγ K hK ↦ hJ.freeMix_stage_one
        (Φ := fun _ Q ↦ HasLaverProperty Q) supplies_mathias_hasLaverProperty
        (fun _ _ h ↦ hasLaverProperty_of_totallyProper h) hγ hK) hAll hCH
        supplies_mathias_addsAvoiding.cofinally_nonlimit hG)) power

/-- **Mathias and Cohen forcing with free sets of points**, without Souslin trees. -/
theorem exists_mathias_cohen_pointFamiliesFreeIn (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  refine exists_noTree_pointFamiliesFreeIn
    mathiasIterSpec (niceCohen)
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
    (fun M ↦ (supplies_cohen_isPicIn M _ _).niceCohen)
    (fun _ ↦ smallNames_mathias) (fun _ ↦ smallNames_cohen)
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
    (fun M J hCH hJ hAll G hG ↦ by
      have hb := hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_nonlimit
      have hs := hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_nonlimit
      have hcov := hAll.not_meagreCovering hCH hG
        (supplies_cohen_addsCohen M _ _).niceCohen.cofinally_limitSucc
      exact .of_large (iff_of_false Bool.false_ne_true hs) (iff_of_true rfl hb)
        (iff_of_true rfl hcov)
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
        (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
        (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)) power

assert_standard_axioms exists_sacks_pointFamiliesFreeIn
assert_standard_axioms exists_wide_pointFamiliesFreeIn
assert_standard_axioms exists_miller_pointFamiliesFreeIn
assert_standard_axioms exists_cohen_pointFamiliesFreeIn
assert_standard_axioms exists_narrow_pointFamiliesFreeIn
assert_standard_axioms exists_bigFamilies_pointFamiliesFreeIn
assert_standard_axioms exists_bigFamilies_cohen_pointFamiliesFreeIn
assert_standard_axioms exists_laver_pointFamiliesFreeIn
assert_standard_axioms exists_hechler_pointFamiliesFreeIn
assert_standard_axioms exists_mathias_pointFamiliesFreeIn
assert_standard_axioms exists_mathias_cohen_pointFamiliesFreeIn

end TopologyByExample.Forcing
