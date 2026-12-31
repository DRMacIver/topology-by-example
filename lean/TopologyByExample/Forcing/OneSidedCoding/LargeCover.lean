/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Unbounded
public import TopologyByExample.Forcing.FilterMiller.Spec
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

Choose an iterand to be used cofinally alongside one-sided coding and Cohen forcing.
According to the required splitting and uniformity numbers, add unsplit sets,
make the old reals meagre, or add further Cohen reals. Each choice preserves
escaping pairs. The last one also preserves arbitrary rows, so in an iteration
preserving these rows the old reals stay nonmeagre.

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

/-- A cofinal iterand selected by the splitting and uniformity numbers. -/
noncomputable abbrev largeCoverSpec (M : CTM.{u}) (s n : Bool) :
    CSIterSpec M (aleph2In M.carrier) :=
  if n then (if s then wideSpec M aleph2In_mem isOrdinal_aleph2In else FilterMiller.iterSpec M)
  else cohenSpec M aleph2In_mem isOrdinal_aleph2In

/-- Preservation properties and effect of the chosen iterand. -/
theorem largeCoverSpec_supplies (M : CTM.{u}) (s n : Bool) :
    let R := largeCoverSpec M s n
    Supplies R (KeepsRows s) ∧ Iterand.HasSmallNames R ∧ Supplies R PreservesSouslin ∧
      (Supplies R fun N Q ↦ KeepsEscape N.carrier Q) ∧
      Supplies R (if n then (if s then MakesMeagre else AddsUnsplit)
        else fun N Q ↦ RowPreserving N.carrier Q) := by
  cases n
  · have hr := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
    exact ⟨((supplies_cohen_isPicIn M _ _).and hr).mono fun _ _ h ↦ .of_rows h.1 h.2,
      (cohenBounded M).spec_small, supplies_cohen_preservesSouslin M _ _,
      hr.mono fun _ _ h ↦ h.keepsEscape, hr⟩
  cases s
  · refine ⟨?_, fun _ _ ↦ Iterand.small_niceName,
      ?_, ?_, FilterMiller.supplies_addsUnsplit⟩
    · exact FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
        ⟨FilterMiller.isPicIn_fmPoset,
          FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem,
          fun h ↦ (Bool.false_ne_true h).elim⟩
    · exact FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ fun _ hH _ hT hTS ↦
        FilterMiller.fmPoset_souslin N hT hTS hH
    · exact FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸ FilterMiller.fmPoset_keepsEscape
  · refine ⟨?_,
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

end TopologyByExample.Forcing
