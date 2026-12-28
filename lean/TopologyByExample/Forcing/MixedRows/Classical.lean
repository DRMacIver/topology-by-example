/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.BoundedLocalization.Models
public import TopologyByExample.Forcing.MixedRows.Construction
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.HittingRows.Models
import TopologyByExample.Forcing.HitSystems.MathiasRows
import TopologyByExample.Forcing.HitSystems.NoTreeHechlerRows
import TopologyByExample.Forcing.HitSystems.Rows
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.Laver.Souslin
import TopologyByExample.Forcing.Mathias.Souslin
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.OstaszewskiFull.Narrow
import TopologyByExample.Forcing.OstaszewskiFull.SilverRows
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep

/-!
# Miller, Laver, Mathias, Hechler and narrow iterands

* Miller forcing gives `non(ℳ) = cov(ℳ) = ℵ₁ < 𝔡`.
* Laver forcing gives `𝔰 = ℵ₁ < 𝔟` and Borel's conjecture.
* Mathias forcing gives `ℵ₁ < 𝔰, 𝔟` and Borel's conjecture.
* Hechler forcing gives `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`.
* Narrow sets give `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`.

The first three models also satisfy bounded localisation.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedRows

open TransitiveModel ProperIteration ProperPreservation RowHitting UniverseProfile
  SubOstaszewski

private theorem TotalStages.mixed_allLaver {M : CTM.{u}}
    {A F : CSIterSpec M (aleph2In M.carrier)} (S : TotalStages F)
    (hA : Supplies A fun _ Q ↦ HasLaverProperty Q) : AllLaver (alternate (limitMix A A) F) :=
  fun _ hγ _ hK ↦ S.mixed_stage (Φ := fun _ Q ↦ HasLaverProperty Q) hA
    (fun _ _ h ↦ hasLaverProperty_of_totallyProper h) hγ hK

/-- Miller forcing. -/
theorem miller : Construction.{u} true false true false false false false
    (fun N ↦ BoundedLocalizationIn N.carrier) := by
  intro M hCH
  refine ⟨millerIterSpec M, _, _,
    .single (supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller)
      (supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _)
      (supplies_miller.mono fun N _ h ↦ h ▸ CreatureModel.preservesSouslin_miller N)
      le_top (supplies_miller_keepsFull.mono fun _ _ ↦ keepsHit_top.mpr), ?_⟩
  intro F S hAll G hG
  refine ⟨?_, by simp, ?_⟩
  · exact .of_miller
      (csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ S.mixed_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q)
          (supplies_miller.mono fun _ _ h ↦ h ▸ rowPreserving_miller)
          (fun _ _ h ↦ h.rowPreserving) hγ hK) (ZFSet.mem_insert _ _) hG)
      ((S.mixed_allLaver supplies_miller_hasLaverProperty).meagreCoveringEqAleph1In
        hAll.proper hCH hG)
      (hAll.not_dominating hG supplies_miller_addsUnbounded.cofinally_limit)
  intro N hN
  exact hN.boundedLocalizationIn (AllLaver.boundedLocalizationIn_of_chStages
    (S.mixed_allLaver supplies_miller_hasLaverProperty) hAll hG)

/-- Laver forcing. -/
theorem laver : Construction.{u} true true true false true true false
    (fun N ↦ BoundedLocalizationIn N.carrier) := by
  intro M hCH
  refine ⟨laverIterSpec M, _, _,
    .single (supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
      (supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _)
      (supplies_laver.mono fun N _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver N)
      le_rfl supplies_laver_keepsHit, ?_⟩
  intro F S hAll G hG
  refine ⟨?_, by simp, ?_⟩
  · exact .of_laver
      (csIter_splittingNumberEqAleph1In hCH hAll.proper isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ S.mixed_stage
          (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
          supplies_laver_rowPreservingFor (fun _ _ h ↦ h.rowPreserving _) hγ hK)
        (ZFSet.mem_insert _ _) hG)
      (hAll.not_bounding hG supplies_laver_addsDominating.cofinally_limit)
      ((S.mixed_allLaver supplies_laver_hasLaverProperty).borelIn_of_chStages hAll
        supplies_laver_addsAvoiding.cofinally_limit hG)
  intro N hN
  exact hN.boundedLocalizationIn (AllLaver.boundedLocalizationIn_of_chStages
    (S.mixed_allLaver supplies_laver_hasLaverProperty) hAll hG)

/-- Mathias forcing. -/
theorem mathias : Construction.{u} false true true false true true false
    (fun N ↦ BoundedLocalizationIn N.carrier) := by
  intro M hCH
  refine ⟨mathiasIterSpec M, _, _,
    .single (supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
      (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
      (supplies_mathias.mono fun N _ h ↦ h ▸ PartitionForcing.preservesSouslin_mathias N)
      le_rfl supplies_mathias_keepsHit, ?_⟩
  intro F S hAll G hG
  refine ⟨?_, by simp, ?_⟩
  · exact .of_mathias
      (hAll.not_splitting hG supplies_mathias_addsUnsplit.cofinally_limit)
      (hAll.not_bounding hG supplies_mathias_addsDominating.cofinally_limit)
      ((S.mixed_allLaver supplies_mathias_hasLaverProperty).borelIn_of_chStages hAll
        supplies_mathias_addsAvoiding.cofinally_limit hG)
  intro N hN
  exact hN.boundedLocalizationIn (AllLaver.boundedLocalizationIn_of_chStages
    (S.mixed_allLaver supplies_mathias_hasLaverProperty) hAll hG)

/-- Hechler forcing. -/
theorem hechler : Construction.{u} true true true true true false false := by
  intro M hCH
  refine ⟨hechlerSpec M aleph2In_mem isOrdinal_aleph2In, _, _,
    .single (supplies_hechler_isPicIn M _ _)
      (supplies_hechler_addsReal M _ _)
      (supplies_hechler_preservesSouslin _ _)
      le_rfl (supplies_hechler_keepsHit _ _), ?_⟩
  intro F S hAll G hG
  refine ⟨?_, by simp, fun _ _ ↦ trivial⟩
  have hcov := hAll.not_meagreCovering hG (supplies_hechler_addsCohen M _ _).cofinally_limit
  have hb := hAll.not_bounding hG (supplies_hechler_addsDominating M _ _).cofinally_limit
  have hs := csIter_splittingNumberEqAleph1In hCH hAll.proper isLimitOrdinal_aleph2In.2.2
    (fun γ hγ K hK ↦ S.mixed_stage
      (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
      (supplies_hechler_rowPreservingFor _ _) (fun _ _ h ↦ h.rowPreserving _) hγ hK)
    (ZFSet.mem_insert _ _) hG
  exact .of_large (iff_of_true rfl hs) (iff_of_true rfl hb) (iff_of_true rfl hcov)
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
    (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)

/-- The model for `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`. -/
theorem narrow : Construction.{u} true false true true true false false := by
  intro M hCH
  refine ⟨narrowSpec M aleph2In_mem isOrdinal_aleph2In, _, _,
    .single (supplies_narrow_isPicIn M _ _)
      (supplies_narrow_addsReal M _ _)
      (supplies_narrow_preservesSouslin M _ _)
      le_top ((supplies_narrow_keepsFull M _ _).mono fun _ _ ↦ keepsHit_top.mpr), ?_⟩
  intro F S hAll G hG
  refine ⟨?_, by simp, fun _ _ ↦ trivial⟩
  have hcov := hAll.not_meagreCovering hG (supplies_narrow_addsCohen M _ _).cofinally_limit
  have hn := hAll.not_meagreUniformity hG (supplies_narrow_makesMeagre M _ _).cofinally_limit
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  obtain ⟨hb, hs⟩ := csIter_bounding_splitting hCH hAll.proper isLimitOrdinal_aleph2In.2.2
    hpM hp (fun γ hγ K hK ↦ S.mixed_stage
      (Φ := fun N Q ↦ RowPreservingOn N.carrier Q (intervalRows p) (shrinking p))
      (supplies_narrow_rowPreservingOn M _ _ hpM hp)
      (fun _ _ h ↦ RowPreservingFor.on (h.rowPreserving _)) hγ hK)
    (ZFSet.mem_insert _ _) hG
  exact .of_large (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_true rfl hcov) (iff_of_true rfl hn)
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

end TopologyByExample.Forcing.MixedRows
