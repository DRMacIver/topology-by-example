/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.UltraLimit
public import TopologyByExample.Forcing.MillerModels.UltraPredictor
public import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.Model
import all TopologyByExample.Forcing.ProperPreservation.Iterate

/-!
# Simultaneous approximation in iterations which preserve P-points

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands preserve
P-points and have the Laver property modulo P-points. If at each limit stage a predictor is added,
then every assignment of at most `ℵ₁` functions to the sequences of sets of natural numbers admits
simultaneous approximation: the last model satisfies Miller approximation. This applies to the
forcing with big families.

The proof follows that for iterands with the Laver property in
`TopologyByExample.Forcing.MillerModels.IterationApproximation`, whose last step follows the proof
for the Miller iteration written by Codex (OpenAI's AI model) under the direction of
David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel PPointLimit PartitionForcing ProperPreservation UltraLaver

/-- Every generic extension by the poset has the Laver property modulo each P-point of a smaller
model which generates an ultrafilter in the extension. -/
@[expose] def HasUltraLaverProperty (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ L : CTM.{u}, L.carrier ⊆ N.carrier → ∀ U, IsPPointIn L.carrier U → ∀ H (hH : IsGeneric Q H),
    Generates (N.extend Q hH).carrier U →
      LocalizesMod U L.carrier N.carrier (N.extend Q hH).carrier

/-- The Laver property implies the Laver property modulo P-points. -/
theorem _root_.TopologyByExample.Forcing.ProperPreservation.HasLaverProperty.hasUltraLaverProperty
    {N : CTM.{u}} {Q : ForcingPoset N.carrier} (h : HasLaverProperty Q) :
    HasUltraLaverProperty N Q := by
  intro L hL U hu H hH _ c γ hc hg h1 X hX F hF hFX hFin f hf hfun hfF
  obtain ⟨S, hS, hfS⟩ := (h H hH).of_subset hL c γ hc hg h1 X hX F hF hFX hFin f hf hfun hfF
  exact ⟨S, ⟨hS.mem, hS.sub, _, hu.omega_mem, fun n _ ↦ hS.bound n⟩, hfS⟩

/-- The forcing with big families has the Laver property modulo P-points. -/
theorem hasUltraLaverProperty_fmPoset (N : CTM.{u}) :
    HasUltraLaverProperty N (FilterMiller.fmPoset N.carrier) := fun _ hL _ hu _ hH hgen ↦
  FilterMiller.localizesMod_fmPoset hL hH (fun _ hA ↦ ⟨hL (hu.mem_model hA), hu.infinite hA⟩) hgen

section Iteration

variable {M : CTM.{u}} {κ U : ZFSet.{u}} {S : CSIterSpec M κ}

/-- What holds for all extensions of stages by their iterands. -/
@[expose] def AtStages (S : CSIterSpec M κ) (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) :
    Prop :=
  ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
    Φ (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)

/-- What both iterands supply holds at all stages of the alternating iteration. -/
theorem atStages_alternate {A B : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ) (hB : Supplies B Φ) :
    AtStages (alternate A B) Φ := by
  intro γ hγ K hK
  by_cases hs : γ ∈ evens (aleph2In M.carrier)
  exacts [mix_of_mem _ hA hγ hs hK, mix_of_notMem _ hB hγ hs hK]

/-- If the iterands preserve P-points and have the Laver property modulo P-points, then the
extension at each stage has the Laver property over all earlier stages modulo each P-point of the
ground model. -/
theorem localizesMod_iteration (hprop : CSIterAllProper M S) (hP : AtStages S PreservesPPoints)
    (hL : AtStages S HasUltraLaverProperty) (hu : IsPPointIn M.carrier U) :
    ∀ β (hβ : β ∈ insert κ κ) d (hd : d ∈ insert κ κ) (hdb : d ⊆ β), BetweenMod U S hd hβ hdb := by
  have hgen := csIter_generates hprop hP hu
  refine ultraLaver_iteration hu hprop hgen fun γ hγ K hK H hH ↦ ?_
  have hp := csIter_isProper_of_shelahIH S (ZFSet.mem_insert_of_mem _ hγ)
    (csIter_shelah_extension S hprop (ZFSet.mem_insert_of_mem _ hγ))
  have hk := hu.extend hp hK (hgen _ _ K hK)
  exact hL γ hγ K hK M (subset_genericExtension _ hK.one_mem) U hu H hH
    (hk.extend (hprop γ hγ K hK) hH (hP γ hγ K hK _ hk H hH)).generates_of_generated

end Iteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

open StageReflect in
/-- **Predictors at limit stages give simultaneous approximation**, if all iterands preserve
P-points and have the Laver property modulo P-points. -/
theorem AllPic.millerApproximationIn_of_pPoints (hAll : AllPic S)
    (hP : AtStages S PreservesPPoints) (hL : AtStages S HasUltraLaverProperty)
    (hCH : CHIn M.carrier) (hS : AtLimits S AddsUltraPredictor)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MillerApproximationIn (M.extend _ hG).carrier := by
  intro F hF hFunc hsmall
  obtain ⟨U, hu⟩ := exists_pPoint_of_ch hCH
  obtain ⟨α, hα, hcb, href⟩ := reflect_approximation hG hAll hCH hF hFunc hsmall
  have hl := MillerReflect.isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
    (ground_subset hG (trans aleph2In_mem hα)) hcb
  have hsα : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hα
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hsα
  have hdk := csIter_subset_kappa S hd
  have hJ := csIter_generic_restrict S hd (ZFSet.mem_insert _ _) hdk hG
  obtain ⟨hK, H, hH, he⟩ := exists_split_restrict (S := S) hα hd hJ
  have hst : (stage hG hα).carrier = (M.extend _ hK).carrier :=
    extend_congr (generic_upTo hG hα) hK (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1,
      csIterP_mono S (trans aleph2In_mem hα) (trans aleph2In_mem hsα)
        (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩)
  have hloc := localizesMod_iteration hAll.proper hP hL hu _ (ZFSet.mem_insert _ _) _ hd hdk G hG
  have hle := restrict_extension_subset (S := S) (hd := hd) (hk := ZFSet.mem_insert _ _) hdk hG
  rw [he] at hloc hle
  have hsub := stage_subset hG hα
  rw [hst] at href hsub
  obtain ⟨d, hdm, hpred⟩ := hS α hα hl _ hK H hH
  obtain ⟨hdV, hdf⟩ := mem_omegaFunsIn.mp hdm
  refine ⟨d, mem_omegaFunsIn.mpr ⟨hle hdV, hdf⟩, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, h⟩ := hpred M (M.extend _ hG) (subset_genericExtension _ hK.one_mem) hle U hu
    hloc x hx
  have ha' : a ∈ funsIn (M.extend _ hG).carrier ZFSet.omega
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) := by
    obtain ⟨ham, haf⟩ := (mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha
    refine (mem_funsIn omega_mem (powersetIn_mem omega_mem)).mpr ⟨hsub ham, fun p hp ↦ ?_, haf.2⟩
    obtain ⟨j, hj, z, hz, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hp)
    obtain ⟨hzm, hzω⟩ := (mem_powersetIn omega_mem).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (mem_powersetIn omega_mem).mpr ⟨hsub hzm, hzω⟩⟩
  have ham := ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha).1
  refine ⟨a, ha', fun b hb ↦ h b (mem_omegaFunsIn.mpr ⟨href a ha' ham b hb, ?_⟩)⟩
  exact (mem_omegaFunsIn.mp
    (((mem_powersetIn omegaFunsIn_mem).mp (apply_mem_codomain hFunc ha')).2 hb)).2

/-- The iterand of the forcing with big families has the Laver property modulo P-points. -/
theorem supplies_fmPoset_hasUltraLaverProperty :
    Supplies (FilterMiller.iterSpec M) HasUltraLaverProperty :=
  FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ hasUltraLaverProperty_fmPoset N

/-- The iterand of the forcing with big families adds a predictor. -/
theorem supplies_fmPoset_addsUltraPredictor :
    Supplies (FilterMiller.iterSpec M) AddsUltraPredictor :=
  FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ FilterMiller.addsUltraPredictor_fmPoset N

/-- Miller approximation holds in the iteration of the forcing with big families. -/
theorem millerApproximationIn_filterMiller (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M (FilterMiller.iterSpec M) (ZFSet.mem_insert _ _)) G) :
    MillerApproximationIn (M.extend _ hG).carrier :=
  AllPic.millerApproximationIn_of_pPoints (S := FilterMiller.iterSpec M)
    FilterMiller.supplies_isPicIn.stage FilterMiller.supplies_preservesPPoints.stage
    supplies_fmPoset_hasUltraLaverProperty.stage hCH
    supplies_fmPoset_addsUltraPredictor.atLimits hG

/-- An iteration which alternates a poset that adds a predictor, preserves P-points and has the
Laver property modulo P-points with the poset destroying Souslin trees gives simultaneous
approximation. -/
theorem souslinFree_millerApproximationIn_of_pPoints {A : CSIterSpec M (aleph2In M.carrier)}
    (hCH : CHIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hP : Supplies A PreservesPPoints) (hL : Supplies A HasUltraLaverProperty)
    (hp : Supplies A AddsUltraPredictor)
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    MillerApproximationIn (M.extend _ hG).carrier :=
  (allPic_souslinFree hA).millerApproximationIn_of_pPoints
    (atStages_alternate hP
      ((supplies_treePoset_totallyProper _ _).mono fun _ _ h ↦ h.preservesPPoints))
    (atStages_alternate hL ((supplies_treePoset_hasLaverProperty _ _).mono
      fun _ _ h ↦ h.hasUltraLaverProperty)) hCH hp.atLimits_alternate hG

end TopologyByExample.Forcing.ProperIteration
