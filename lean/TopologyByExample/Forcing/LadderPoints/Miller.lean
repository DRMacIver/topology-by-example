/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderPoints.AfterLimits
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.ConvergenceModels.IterationModels
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.MillerModels.IterationApproximation
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SilverModels.Models

/-!
# Miller grouping and approximation with ladder uniformisation and compact points

Miller forcing at the first free stage after each limit gives both grouping and
simultaneous approximation. Using Miller forcing at all free stages with empty
bookkeeping value preserves P-points, hence a small reaping family. Using Silver
forcing at the second such stage after each limit ensures that every small family
is split. Both models satisfy bounded localisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect ProperPreservation Silver

private theorem miller_ladder (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hpic : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q)
    (hsmall : ∀ M, SmallNames (A M)) (hreal : ∀ M, Supplies (A M) AddsReal)
    (hrow : ∀ M, Supplies (A M) fun N Q ↦ IndexedRows.RowPreserving N.carrier Q)
    (hlav : ∀ M, Supplies (A M) fun _ Q ↦ HasLaverProperty Q)
    (hfirst : ∀ M, ∀ β ∈ aleph2In M.carrier, (∀ k, β ∈ offsets M k ↔ 5 = k) →
      SameStage (A M) (millerIterSpec M) β)
    {J : CTM.{u} → Prop}
    (hJ : ∀ (M : CTM.{u}), CHIn M.carrier → ∀ (B : FarRelationRows.Book M)
      {b : ZFSet.{u}} (hb : b ∈ M.carrier), IsPointBook M b →
      (∀ β ∈ aleph2In M.carrier, β ∈ offsets M 5 ∨ β ∈ offsets M 6 → ZFSet.pair β ∅ ∈ b) →
      ∀ {E L : ZFSet.{u}} (S : LadderPoset.System M.carrier E L),
        CHStages (interleave B hb S.smallSpec (A M)) →
        ∀ G (hG : IsGeneric (full (interleave B hb S.smallSpec (A M))) G), J (finalModel hG)) :
    ∃ N : CTM.{u},
      (UniverseProfile.withoutTree false true false true false false false false).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
          SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
            SplittingColumns.SplittingColumnsIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
              LadderUniformisationIn N.carrier ∧ MillerGroupingIn N.carrier ∧
                MillerApproximationIn N.carrier ∧ J N := by
  refine (exists_ladder_points A hpic hsmall hreal hrow (s := true) (t := false) (d := true)
    (c := false) (a := false) (p := false) (J := fun N ↦ BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier ∧ MillerApproximationIn N.carrier ∧ J N) ?_).imp
        fun _ ⟨h, h2, hpp, hfp, hsq, hsc, ⟨hbl, hg, ha, hj⟩, hul⟩ ↦
          ⟨h, h2, hpp, hfp, hsq, hsc, hbl, hul, hg, ha, hj⟩
  intro M hCH B b hb hB hc E L S ha G hG hn
  have hl : AllLaver (interleave B hb S.smallSpec (A M)) :=
    (supplies_ladderPoints (hlav M) (fun _ _ ↦ hasLaverProperty_of_totallyProper)).stage
  have hd := ha.not_dominating hG (cofinally_of_clear hB hc (.inl rfl) (hfirst M)
    supplies_miller_addsUnbounded)
  exact ⟨.of_miller hn (hl.meagreCoveringEqAleph1In ha.proper hCH hG) hd,
    hl.boundedLocalizationIn_of_chStages ha hG,
    ha.millerGroupingIn hG (afterLimits_of_clear hB hc hG (hfirst M) supplies_miller_addsGrouping),
    ha.millerApproximationIn hl hG
      (afterLimits_of_clear hB hc hG (hfirst M) supplies_miller_addsPredictor),
    hJ M hCH B hb hB hc S ha G hG⟩

/-- **Miller forcing with ladder uniformisation and the point principles.** There is a
reaping family of size `ℵ₁`. -/
theorem exists_miller_ladder_points : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
          SplittingColumns.SplittingColumnsIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
            LadderUniformisationIn N.carrier ∧ MillerGroupingIn N.carrier ∧
              MillerApproximationIn N.carrier ∧ MillerReapingIn N.carrier := by
  refine miller_ladder millerIterSpec
    (fun _ ↦ supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller)
    (fun _ ↦ smallNames_miller) (fun _ ↦ supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _)
    (fun _ ↦ SplittingColumns.supplies_miller_rowPreserving)
    (fun _ ↦ supplies_miller_hasLaverProperty) (fun _ _ _ _ ↦ .refl _ _)
    (J := fun N ↦ MillerReapingIn N.carrier) ?_
  intro M hCH B b hb _ _ E L S ha G hG
  have hp : Supplies (millerIterSpec M) PreservesPPoints :=
    supplies_miller.mono fun _ _ h ↦ h ▸ fun _ hu _ hH ↦ PPointLimit.generates_of_decisions hu
      (fun _ _ h _ ht ↦ MillerPPoint.decisions hu h ht) hH
  exact csIter_millerReaping hCH ha.proper
    (supplies_ladderPoints hp (fun _ _ h ↦ h.preservesPPoints)) hG

/-- **Miller and Silver forcing with ladder uniformisation and the point principles.**
Every family of `ℵ₁` infinite sets of natural numbers has a common splitting set. -/
theorem exists_miller_silver_ladder_points : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
          SplittingColumns.SplittingColumnsIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
            LadderUniformisationIn N.carrier ∧ MillerGroupingIn N.carrier ∧
              MillerApproximationIn N.carrier ∧ ¬ MillerReapingIn N.carrier := by
  refine miller_ladder (fun M ↦ mix (millerIterSpec M) (silverSpec M) (offsets_mem M 5))
    (fun _ ↦ supplies_mix _ (supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller)
      supplies_silver_isPicIn)
    (fun _ ↦ smallNames_miller.mix (.of_forall silverSpec_small) _)
    (fun _ ↦ supplies_mix _ (supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _)
      (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal))
    (fun _ ↦ supplies_mix _ SplittingColumns.supplies_miller_rowPreserving
      supplies_silver_indexedRows)
    (fun _ ↦ supplies_mix _ supplies_miller_hasLaverProperty supplies_silver_hasLaverProperty)
    (fun _ _ _ ho ↦ .mix_left _ ((ho 5).mpr rfl)) (J := fun N ↦ ¬ MillerReapingIn N.carrier) ?_
  intro M _ B b hb hB hc E L S ha G hG
  exact ha.not_millerReaping hG (cofinally_of_clear hB hc (.inr rfl)
    (fun _ _ ho ↦ .mix_right _ fun h ↦ (by decide : (6 : ℕ) ≠ 5) ((ho 5).mp h))
    supplies_silver_addsSplitting)

end TopologyByExample.Forcing.CompactPoints

assert_standard_axioms TopologyByExample.Forcing.CompactPoints.exists_miller_ladder_points
assert_standard_axioms TopologyByExample.Forcing.CompactPoints.exists_miller_silver_ladder_points
