/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverAlternation.Iteration
public import TopologyByExample.Forcing.MeasuredModel.Borel
public import TopologyByExample.Forcing.TightnessModels.ClubSteps
public import TopologyByExample.Forcing.TightnessModels.FamilyTasks
import TopologyByExample.Forcing.MeasuredQSet.Keeps
import TopologyByExample.Forcing.PointKept.Keeps
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.SuppliedRates.Base
import TopologyByExample.Forcing.SuppliedRates.Splitting
import TopologyByExample.Forcing.SuppliedRates.TotallyProper
import all TopologyByExample.Forcing.MeasuredModel.Rows
import all TopologyByExample.Forcing.SuppliedRates.Large
import all TopologyByExample.Forcing.TightnessModels.FamilyTasks

/-!
# Laver forcing, splitting posets and posets for codes

We iterate Laver forcing, the splitting posets with measured creatures, Souslin trees and the
posets which code relations on the differences of a tower. All iterands have the one-step property
for the tests with values of the ground model and for all points, so the splitting number of the
last model is `ℵ₁`, and Borel's conjecture holds in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelCoding

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation LaverAlternation
open TowerCoding (ServesFreeStages towerStages towerStages_mem mem_towerStages)
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding part part_mem
open MeasuredModel RandomGuess PartitionTight

attribute [local irreducible] OneStepR

/-- **A large regular cardinal for iterands which consist of subsets of one set.** -/
theorem exists_large_of_subset {M : CTM.{u}} {κ A x : ZFSet.{u}} (S : CSIterSpec M κ)
    (hA : A ∈ M.carrier) (hx : x ∈ M.carrier) :
    ∃ l ∈ M.carrier, IsRegularCardinalIn M.carrier l ∧ aleph1In M.carrier ∈ l ∧
      x ∈ heredCardLtIn M.carrier l ∧ ∀ β (hβ : β ∈ insert κ κ) G
        (hG : IsGeneric (csIterPoset M S hβ) G), IsRegularCardinalIn (M.extend _ hG).carrier l ∧
          ∀ Q : ForcingPoset (M.extend _ hG).carrier, (∀ p ∈ Q.P, p ⊆ A) →
            powersetIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier Q.P) ∈
              heredCardLtIn (M.extend _ hG).carrier l := by
  obtain ⟨l, hl, hr, h1, hxl, h⟩ := SuppliedRates.exists_large_power S hA hx
  refine ⟨l, hl, hr, h1, hxl, fun β hβ G hG ↦ ⟨(h β hβ G hG).1, fun Q hQ ↦ ?_⟩⟩
  obtain ⟨h2, h3⟩ := h β hβ G hG
  have hAG : A ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hA
  have hlG : l ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hl
  have hpA := powersetIn_mem hAG
  have hQ1 := Q.P_mem
  have hQ2 := powersetIn_mem hQ1
  refine subset_mem_heredCardLtIn_of_mem hlG h2.1 (powersetIn_mem hQ2) h3 fun Y hY ↦ ?_
  obtain ⟨hY, hYs⟩ := (mem_powersetIn hQ2).mp hY
  refine (mem_powersetIn (powersetIn_mem hpA)).mpr ⟨hY, fun X hX ↦ ?_⟩
  obtain ⟨hX, hXs⟩ := (mem_powersetIn hQ1).mp (hYs hX)
  exact (mem_powersetIn hpA).mpr ⟨hX, fun p hp ↦
    (mem_powersetIn hAG).mpr ⟨trans hQ1 (hXs hp), hQ p (hXs hp)⟩⟩

variable {M : CTM.{u}} (F : SplittingPoset M) (K : ClubData M.carrier)

/-- The posets used in the iteration: those of the alternation of Laver forcing with splitting
posets and Souslin trees, and the posets for codes. -/
@[expose] def IsClubIterand (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier)
    (Q : ForcingPoset N.carrier) : Prop :=
  IsIterand F N hN Q ∨ ∃ (c g : ZFSet.{u}) (hc : c ∈ N.carrier) (hg : g ∈ N.carrier),
    Q = K.clubPoset N.carrier hN hc hg

variable {F K} {S : CSIterSpec M (aleph2In M.carrier)} {U : ZFSet.{u} → Set ℕ} {s : ZFSet.{u}}
  {hs : Width M.carrier Num.s' s}

/-- The conditions of all iterands are subsets of one set of the ground model. -/
theorem exists_base (F : SplittingPoset M) (K : ClubData M.carrier) : ∃ A ∈ M.carrier,
    ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) Q, aleph1In N.carrier = aleph1In M.carrier →
      IsClubIterand F K N hN Q → ∀ p ∈ Q.P, p ⊆ A := by
  have hA : SuppliedRates.base F ∈ M.carrier := union_mem (union_mem (finSeqs_mem_of_mem omega_mem)
    F.E.X_mem) (prod_mem aleph1In_mem (trans omega_mem (zfNat_mem_omega 2)))
  refine ⟨_, hA, fun N hN Q h1 hQ p hp ↦ ?_⟩
  rcases hQ with hQ | ⟨c, g, hc, hg, rfl⟩
  · exact SuppliedRates.subset_base h1 hQ hp
  · obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s
    obtain ⟨s, hs⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
    exact fun z hz ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl
      (Params.full_sub ((K.described hσ hs).poset_subset N.carrier hN hc hg p hp hz)))))

/-- **All iterands have the one-step property for the tests with values of the ground model.** -/
theorem exists_values_step (hM : IsMeasured M U K.D) (hU : K.Shuns U)
    (hF : F.E = fullDescribed K.D hs) :
    ∃ z₀ ∈ M.carrier, ∀ (N : CTM.{u}) (hMN : M.carrier ⊆ N.carrier),
      aleph1In N.carrier = aleph1In M.carrier → K.Avoids N.carrier →
        ∀ δ ∈ aleph1In M.carrier, ∀ l ∈ M.carrier, IsRegularCardinalIn N.carrier l →
          aleph1In N.carrier ∈ l → ∀ Q, IsClubIterand F K N hMN Q →
            powersetIn N.carrier (powersetIn N.carrier Q.P) ∈ heredCardLtIn N.carrier l →
              OneStepR N (baseSystem M.carrier U δ) MeasuredQSet.rates Q
                (ZFSet.pair z₀ (heredCardLtIn N.carrier l)) := by
  obtain ⟨z₁, hz₁, h₁⟩ := MeasuredModel.exists_values_step (MeasuredQSet.keepsValues hM) hM.base hF
  obtain ⟨z₂, hz₂, h₂⟩ := K.exists_values_step hM hU
  refine ⟨ZFSet.pair z₁ z₂, TransitiveModel.pair_mem hz₁ hz₂,
    fun N hMN h1 hav δ hδ l hl hreg h1' Q hQ hp ↦ ?_⟩
  rcases hQ with hQ | ⟨c, g, hc, hg, rfl⟩
  · exact MeasuredModel.oneStepR_mono (h₁ N hMN h1 δ hδ l hl hreg h1' Q hQ hp) fst_mem
  · exact MeasuredModel.oneStepR_mono (h₂ N hMN h1 hav δ hδ l (hMN hl) hreg h1' hc hg hp) snd_mem

/-- **All iterands have the one-step property for all points.** -/
theorem exists_points_step (hM : IsMeasured M U K.D) (hF : F.E = fullDescribed K.D hs) :
    ∃ z₀ ∈ M.carrier, ∀ (N : CTM.{u}) (hMN : M.carrier ⊆ N.carrier),
      aleph1In N.carrier = aleph1In M.carrier → K.Avoids N.carrier → ∀ l ∈ M.carrier,
        IsRegularCardinalIn N.carrier l → aleph1In N.carrier ∈ l →
          ∀ Q, IsClubIterand F K N hMN Q → IsProperIn N.carrier Q →
            powersetIn N.carrier (powersetIn N.carrier Q.P) ∈ heredCardLtIn N.carrier l →
              ∀ (k : ℕ → ℕ) (y : ℕ → Bool),
                (Ar (reals N.carrier) fun p : ℕ × ℕ ↦ k p.1 = p.2) →
                {i | y i = true} ∈ reals N.carrier →
                  OneStepR N (PointKept.pointSystem y) (PointKept.rates k) Q
                    (ZFSet.pair z₀ (heredCardLtIn N.carrier l)) := by
  obtain ⟨z₁, hz₁, h₁⟩ := MeasuredModel.exists_points_step (PointKept.keepsPoints hM) hF
  obtain ⟨z₂, hz₂, h₂⟩ := K.exists_points_step hM
  refine ⟨ZFSet.pair z₁ z₂, TransitiveModel.pair_mem hz₁ hz₂,
    fun N hMN h1 hav l hl hreg h1' Q hQ hpr hp k y hk hy ↦ ?_⟩
  rcases hQ with hQ | ⟨c, g, hc, hg, rfl⟩
  · exact MeasuredModel.oneStepR_mono (h₁ N hMN h1 l hl hreg h1' Q hQ hpr hp k y hk hy) fst_mem
  · exact MeasuredModel.oneStepR_mono (h₂ N hMN h1 hav l (hMN hl) hreg h1' hc hg hp k y hy) snd_mem

/-- All stages of the iteration `S` are given by the posets of the iteration with codes. -/
@[expose] def ClubStages (F : SplittingPoset M) (K : ClubData M.carrier)
    (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ γ (hγ : γ ∈ aleph2In M.carrier) L
    (hL : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) L),
      IsClubIterand F K (M.extend _ hL) (subset_genericExtension _ hL.one_mem)
        ((csIterStageQ M S hγ).eval hL)

/-- All families given by codes avoid slaloms at all stages of `S`. -/
@[expose] def AvoidsAlong (K : ClubData M.carrier) (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) L
    (hL : IsGeneric (csIterPoset M S hβ) L), K.Avoids (M.extend _ hL).carrier

variable {G : Set ZFSet.{u}}

/-- **The splitting number after the iteration.** -/
theorem splittingNumberEqAleph1In_of_clubStages (hM : IsMeasured M U K.D) (hU : K.Shuns U)
    (hF : F.E = fullDescribed K.D hs) (hprop : CSIterAllProper M S) (hS : ClubStages F K S)
    (hav : AvoidsAlong K S) (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨A, hA, hAs⟩ := exists_base F K
  obtain ⟨l, hl, -, h1, -, hlarge⟩ := exists_large_of_subset S hA (empty_mem _)
  obtain ⟨z₁, hz₁, h₁⟩ := exists_values_step hM hU hF
  have h1K {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      {L : Set ZFSet.{u}} (hL : IsGeneric (csIterPoset M S hβ) L) :
      aleph1In (M.extend _ hL).carrier = aleph1In M.carrier :=
    PartitionForcing.iter_aleph1 hprop hβ hL
  obtain ⟨ι, r, hB⟩ := hM.base
  refine SuppliedRates.splittingNumberEqAleph1In_of_suppliedR hB
    (subset_genericExtension _ hG.one_mem) (h1K (ZFSet.mem_insert _ _) hG)
    (SuppliedRates.suppliedR_base hB hprop hz₁ hl (fun β hβ G hG ↦ (hlarge β hβ G hG).1)
      (fun γ hγ L hL δ hδ ↦ ?_) (ZFSet.mem_insert _ _) hG)
  obtain ⟨hreg, hpow⟩ := hlarge γ (ZFSet.mem_insert_of_mem _ hγ) L hL
  have hQ := hS γ hγ L hL
  exact h₁ _ _ (h1K _ hL) (hav _ _ L hL) δ hδ l hl hreg (h1K _ hL ▸ h1) _ hQ
    (hpow _ (hAs _ _ _ (h1K _ hL) hQ))

/-- **Borel's conjecture after an iteration with further iterands.** The iterands which are not of
the given kind have the Laver property, and their conditions are subsets of a fixed set. -/
theorem borelIn_of_clubStages_or {B : ZFSet.{u}} (hB : B ∈ M.carrier) (hCH : CHIn M.carrier)
    (hM : IsMeasured M U K.D) (hF : F.E = fullDescribed K.D hs) (hAll : AllPic S)
    (hlav : LaverStages S) (hS : ∀ γ (hγ : γ ∈ aleph2In M.carrier) L
      (hL : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) L),
        IsClubIterand F K (M.extend _ hL) (subset_genericExtension _ hL.one_mem)
            ((csIterStageQ M S hγ).eval hL) ∨
          HasLaverProperty ((csIterStageQ M S hγ).eval hL) ∧
            ∀ p ∈ ((csIterStageQ M S hγ).eval hL).P, p ⊆ B)
    (hav : AvoidsAlong K S) (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier := by
  have hprop := hAll.proper
  obtain ⟨A, hA, hAs⟩ := exists_base F K
  obtain ⟨l, hl, -, h1, -, hlarge⟩ := exists_large_of_subset S (union_mem hA hB) (empty_mem _)
  obtain ⟨z₁, hz₁, h₁⟩ := exists_points_step hM hF
  refine borelIn_of_laverStages hAll hlav hCH
    (TransitiveModel.pair_mem hz₁ PointKept.inclusions_mem) hl (fun γ hγ _ L hL ↦ ?_) hG
  have h1K : aleph1In (M.extend _ hL).carrier = aleph1In M.carrier :=
    PartitionForcing.iter_aleph1 hprop _ hL
  obtain ⟨hreg, hpow⟩ := hlarge γ (ZFSet.mem_insert_of_mem _ hγ) L hL
  have h1' : aleph1In (M.extend _ hL).carrier ∈ l := h1K ▸ h1
  refine ⟨hreg, h1', fun k y hk hy ↦ ?_⟩
  rcases hS γ hγ L hL with hQ | ⟨hQ, hQs⟩
  · exact MeasuredModel.oneStepR_mono (h₁ _ _ h1K (hav _ _ L hL) l hl hreg h1' _ hQ
      (hprop γ hγ L hL) (hpow _ fun p hp z hz ↦
        ZFSet.mem_union.mpr (.inl (hAs _ _ _ h1K hQ p hp hz))) k y hk hy) fst_mem
  · exact oneStepR_point_pair hQ (hprop γ hγ L hL) hy
      (subset_genericExtension _ hL.one_mem hl) hreg h1'

/-- **Borel's conjecture after the iteration.** -/
theorem borelIn_of_clubStages (hCH : CHIn M.carrier) (hM : IsMeasured M U K.D)
    (hF : F.E = fullDescribed K.D hs) (hAll : AllPic S) (hlav : LaverStages S)
    (hS : ClubStages F K S) (hav : AvoidsAlong K S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier :=
  borelIn_of_clubStages_or (empty_mem _) hCH hM hF hAll hlav
    (fun γ hγ L hL ↦ .inl (hS γ hγ L hL)) hav hG

end TopologyByExample.Forcing.LevelCoding
