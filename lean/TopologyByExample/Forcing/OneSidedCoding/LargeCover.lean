/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Forcing.BoundedQSet.Unbounded
public import TopologyByExample.Forcing.MergingFamilies.Schedule
public import TopologyByExample.Forcing.OneSidedCoding.WideRows
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
import TopologyByExample.Forcing.FilterMiller.Souslin
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.SouslinFree.Countable.Meagre
import TopologyByExample.Forcing.TrivialInPowerRows.BigFamilyEscape

/-!
# Adding a Q-set with small bounding and large covering

Use a given row-preserving iteration at the limit stages. Add Cohen reals at the even
successor stages and use the one-sided coding and optional tree tasks at odd stages.
At the remaining stages add unsplit sets, make the old reals meagre, or add further
Cohen reals. All the iterands preserve escaping pairs. In the last case all preserve
arbitrary rows, so the old reals stay nonmeagre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u


namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing.Different BoundedQSet
open TrivialInPowerRows RowHitting

/-- The two values in a row are the images of its index under the two injections. -/
theorem TrivialInPowerRows.Digits.rowsOfTwo {c₀ c₁ : ZFSet.{u}} (h : Digits c₀ c₁) :
    OneSidedCoding.RowsOfTwo (c₀ ∪ c₁) := by
  intro m hm
  obtain ⟨i, hi, hi'⟩ := h.zero.1.2 m hm
  obtain ⟨j, hj, hj'⟩ := h.one.1.2 m hm
  exact ⟨i, (ZFSet.pair_mem_prod.mp (h.zero.1.1 hi)).2, j,
    (ZFSet.pair_mem_prod.mp (h.one.1.1 hj)).2, ZFSet.mem_union.mpr (.inl hi),
    ZFSet.mem_union.mpr (.inr hj), fun l _ hl ↦ (ZFSet.mem_union.mp hl).imp
      (fun h ↦ hi' _ h) (fun h ↦ hj' _ h)⟩

/-- Choose the iterand at free odd stages according to splitting and uniformity. -/
theorem exists_largeCover_iterand (M : CTM.{u}) (s n : Bool) :
    ∃ R : CSIterSpec M (aleph2In M.carrier), Supplies R (KeepsRows s) ∧
      Iterand.HasSmallNames R ∧ Supplies R PreservesSouslin ∧
      (Supplies R fun N Q ↦ KeepsEscape N.carrier Q) ∧
      Supplies R (if n then (if s then MakesMeagre else AddsUnsplit)
        else fun N Q ↦ RowPreserving N.carrier Q) := by
  cases n
  · have hr := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
    exact ⟨cohenSpec M aleph2In_mem isOrdinal_aleph2In,
      ((supplies_cohen_isPicIn M _ _).and hr).mono fun _ _ h ↦ .of_rows h.1 h.2,
      (cohenBounded M).spec_small, supplies_cohen_preservesSouslin M _ _,
      hr.mono fun _ _ h ↦ h.keepsEscape, hr⟩
  cases s
  · refine ⟨FilterMiller.iterSpec M, ?_, fun _ _ ↦ Iterand.small_niceName,
      ?_, ?_, FilterMiller.supplies_addsUnsplit⟩
    · exact FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
        ⟨FilterMiller.isPicIn_fmPoset,
          FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem,
          fun h ↦ (Bool.false_ne_true h).elim⟩
    · exact FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ fun _ hH _ hT hTS ↦
        FilterMiller.fmPoset_souslin N hT hTS hH
    · exact FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸ FilterMiller.fmPoset_keepsEscape
  · refine ⟨wideSpec M aleph2In_mem isOrdinal_aleph2In, ?_,
      (wideBounded M (nodeCode_mem M)).spec_small, supplies_wide_preservesSouslin M _ _,
      ?_, supplies_wide_makesMeagre M _ _⟩
    · exact ((supplies_wide_isPicIn M _ _).and (supplies_wide_givesBounding M _ _)).mono
        fun _ _ h ↦ .of_bounding h.1 h.2
    · exact fun β hβ P hP Q h₁ h₂ h₃ K hK _ _ hd ↦
        OneSidedCoding.supplies_wide_rowPreservingFor M _ _ hd.rowsOfTwo β hβ P hP Q h₁ h₂ h₃ K hK

/-- The final profile follows from the cofinal stages, and in the case of small
uniformity from row preservation. -/
theorem holds_qSet_largeCover_of_stages {M : CTM.{u}} {s n sh : Bool}
    {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hQ : ExistsQSetIn (M.extend _ hG).carrier)
    (htree : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier)
    (hbnd : BoundingNumberEqAleph1In (M.extend _ hG).carrier)
    (hsplit : s = true → SplittingNumberEqAleph1In (M.extend _ hG).carrier)
    (h : n = false → s = true) (hC : Cofinally S AddsCohen)
    (hr : Cofinally S (if n then (if s then MakesMeagre else AddsUnsplit)
      else fun N Q ↦ RowPreserving N.carrier Q))
    (hrows : n = false → Supplies S fun N Q ↦ RowPreserving N.carrier Q) :
    (UniverseProfile.withQSet s false true true n false false sh).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier := by
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
      aleph1In_mem (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
      hAll.continuum_le hCH hG⟩
  have hcov := hAll.not_meagreCovering hCH hG hC
  have hv : InvariantValues (M.extend _ hG).carrier s false true true n false false := by
    cases n
    · rw [h rfl]
      exact .of_small_uniformity (csIter_meagreUniformityEqAleph1In hCH
        isLimitOrdinal_aleph2In.2.2 (hrows rfl).stage (ZFSet.mem_insert _ _) hG) hcov
    · cases s
      · exact .of_canjar (hAll.not_splitting hCH hG hr) hbnd hcov
      · exact .of_iteratedRandom (hsplit rfl) hbnd hcov (hAll.not_meagreUniformity hCH hG hr)
  exact ⟨hv.holds_withQSet hc hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbnd) htree, hc⟩

/-- Insert the given iteration at limit stages, keeping its applications of guessing.
The choices of splitting and uniformity are subject to `𝔰 ≤ non(ℳ)`. -/
theorem exists_qSet_largeCover_extension {M : CTM.{u}} (hM : IsGround M.carrier false)
    {A : CSIterSpec M (aleph2In M.carrier)}
    (hAp : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAr : Supplies A fun N Q ↦ RowPreserving N.carrier Q)
    (ha : Iterand.HasSmallNames A) (hAS : Supplies A PreservesSouslin)
    (s n sh : Bool) (h : n = false → s = true) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), AllPic S ∧
      (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier ∧
      (∀ α ∈ aleph2In M.carrier, IsLimitOrdinal α → SameStage S A α) ∧
      (Supplies S fun N Q ↦ KeepsEscape N.carrier Q) ∧
      ∃ G, ∃ hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G,
        (UniverseProfile.withQSet s false true true n false false sh).Holds
          (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier := by
  let C := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  have hCr := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
  have hA : Supplies A (KeepsRows s) := (hAp.and hAr).mono fun _ _ h ↦ .of_rows h.1 h.2
  have hC : Supplies C (KeepsRows s) :=
    ((supplies_cohen_isPicIn M _ _).and hCr).mono fun _ _ h ↦ .of_rows h.1 h.2
  obtain ⟨R, hR, hr, hrS, hrE, hr'⟩ := exists_largeCover_iterand M s n
  obtain ⟨b, hb, hB, hf⟩ := exists_splitsFreeStages (M := M) (hM.gch rfl)
  let J := alternate (limitMix A C) R
  have hJ : Supplies J (KeepsRows s) := supplies_mix _ (supplies_limitMix hA hC) hR
  have hj : Iterand.HasSmallNames J := .mix _ (.mix _ ha (cohenBounded M).spec_small) hr
  have hjS : Supplies J PreservesSouslin :=
    supplies_mix _ (supplies_limitMix hAS (supplies_cohen_preservesSouslin M _ _)) hrS
  obtain ⟨S, hu, hAll, hs, hkeep, G, hG, htree, hQ, hbnd, hsplit⟩ :=
    exists_extension_of_unbounded hM hb hB hJ hj hjS sh
  refine ⟨S, hAll, hs, hf.limit hu, hkeep _ ?_ fun _ _ h ↦ h.keepsEscape,
    G, hG, holds_qSet_largeCover_of_stages hAll hM.ch hG hQ htree hbnd hsplit h
      (hf.nonlimit hu (supplies_cohen_addsCohen M _ _)) ((hf.cofinally hu).2 _ hr') ?_⟩
  · exact supplies_mix _ ((supplies_limitMix hAr hCr).mono fun _ _ h ↦ h.keepsEscape) hrE
  · rintro rfl
    exact hkeep _ (supplies_mix _ (supplies_limitMix hAr hCr) hr') fun _ _ h ↦ h

end TopologyByExample.Forcing
