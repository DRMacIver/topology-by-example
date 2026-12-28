/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Rows
public import TopologyByExample.Forcing.MeasuredModel.Slots.Ground
public import TopologyByExample.Forcing.SuppliedRates.Base
public import TopologyByExample.Forcing.MeasuredModel.Slots.Iterand
import TopologyByExample.Forcing.MeasuredModel.Final
import TopologyByExample.Forcing.MeasuredModel.Param
import TopologyByExample.Forcing.MeasuredQSet.Decisive
import TopologyByExample.Forcing.MeasuredTrees.Rates.Points
import TopologyByExample.Forcing.MeasuredTrees.Rates.Values
import TopologyByExample.Forcing.MillerValues.Step
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.SuppliedRates.Large
import TopologyByExample.Forcing.TestSystems.Submodels
import TopologyByExample.Forcing.TestSystems.TotallyProper

/-!
# Tests with values and Borel's conjecture in the iteration with slots

We use the same tests with values at all stages. Silver forcing preserves them by finite
decisiveness, and measured trees preserve them because the slaloms of the ground family carry
tags. For Miller forcing, Fatou's lemma with values gives the required splitting. All three
arguments use the same two merger codes. Totally proper iterands add no new sequences. For
point tests we can use any sequence of lengths at all these extra stages. Thus Laver stages
which occur arbitrarily late give Borel's conjecture in the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight RandomGuess CreatureModel CreatureQSet
open MeasuredQSet MeasuredTrees ProperIteration ProperPreservation Silver SuppliedRates

variable {M : CTM.{u}} {F : SplittingPoset M} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {D : Params M.carrier} {ι r β : ZFSet.{u}}

attribute [local irreducible] OneStepR

/-- Good submodels for the systems of tests with values exist at every stage. -/
theorem SlottedStages.suppliedR (hS : SlottedStages F S) (hAll : AllPic S)
    (hB : Slots.Ground M.carrier ι r U) (hD : IsMeasured M U D) (hF : F.E = fullDescribed D)
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M S hβ) G) :
    SuppliedR (M.extend _ hG).carrier (baseSystems M.carrier U) rates := by
  obtain ⟨l, hl, -, h1, -, hlarge⟩ := exists_large_of_proper F hAll.proper (empty_mem _)
  obtain ⟨z₀, hz₀, hstep⟩ := exists_values_step (UniverseProfile.splittingKeeps.values M U D hD)
    hD.base hF
  obtain ⟨O, hO, J, hJ, hOJ⟩ := MeasuredQSet.exists_mergesR M.carrier
  let z := ZFSet.pair z₀ (ZFSet.pair primSet (ZFSet.pair O J))
  have hz : z ∈ M.carrier := TransitiveModel.pair_mem hz₀
    (TransitiveModel.pair_mem primSet_mem (TransitiveModel.pair_mem hO hJ))
  refine suppliedR_base hB.toIsBase hAll.proper hz hl (fun β hβ K hK ↦ (hlarge β hβ K hK).1)
    (fun γ hγ K hK δ hδ ↦ ?_) hβ hG
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have he := iter_aleph1 hAll.proper _ hK
  have h1' : aleph1In (M.extend _ hK).carrier ∈ l := he ▸ h1
  obtain ⟨hreg, hpow⟩ := hlarge γ (ZFSet.mem_insert_of_mem _ hγ) K hK
  rcases hS γ hγ K hK hMN with hQ | hQ
  · exact oneStepR_mono (hstep _ hMN he δ hδ l hl hreg h1' _ hQ (hpow _ hQ)) fst_mem
  have hi := (hB.toIsBase.isIn hδ).mono hMN
  have hp (θ N : ZFSet.{u}) (hm : Model (M.extend _ hK).carrier θ N)
      (hn : ZFSet.pair z (heredCardLtIn (M.extend _ hK).carrier l) ∈ N) :
      primSet ∈ N ∧ O ∈ N ∧ J ∈ N := by
    have proj {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ N) :=
      elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
    obtain ⟨hprim, ho⟩ := proj (proj (proj hn).1).2
    exact ⟨hprim, proj ho⟩
  rcases hQ with hQ | hQ | hQ | hQ
  · rw [hQ]
    exact oneStepR_finitelyDecisive (silver_finitelyDecisive hMN) he.symm hi (hOJ _ _ _) hp
  · rw [hQ]
    exact oneStepR_measured_values hMN he.symm hi (hB.tagged hδ) (hOJ _ _ _) hp
  · obtain ⟨hA, hB'⟩ := baseSystem_mem_hered hi.A (hMN hl) hreg h1'
    exact oneStepR_pair_of_totallyProper hQ hi (hMN hl) hreg h1' hA hB'
  · rw [hQ]
    refine oneStepR_miller_values he.symm hi (hOJ _ _ _) fun θ N hm hn ↦ ?_
    obtain ⟨hprim, ho, hj⟩ := hp θ N hm hn
    refine ⟨hprim, ho, hj, ?_⟩
    have ha : ArithModel (M.extend _ hK).carrier θ N := ⟨hm, hprim⟩
    have hA : (baseSystem M.carrier U δ).A ∈ N := by
      have har := ha.arithClosed
      have hx : Ar (reals N) fun n : ℕ ↦ ∃ t : RandomKept.Test, Encodable.encode t = n :=
        by arith har
      unfold Ar at hx
      have : {n : ℕ | ∃ t : RandomKept.Test, Encodable.encode t = n} ∈ reals N := by
        simpa using hx
      exact this
    have hH := (elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hn).2
    have hωl : ZFSet.omega ∈ l := hreg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1'
    have hωH := omega_mem_heredCardLtIn (hMN hl) hreg.1 hωl
    have hwH := prod_mem_heredCardLtIn (hMN hl) hreg hωl hωH hωH
    have hAH := (baseSystem_mem_hered hi.A (hMN hl) hreg h1').1
    exact powerset_mem hm (hMN hl) hreg hH (hm.prod_mem (hm.prod_mem ha.omega ha.omega) hA)
      (prod_mem_heredCardLtIn (hMN hl) hreg hωl hwH hAH)

/-- Arbitrarily late Laver stages give Borel's conjecture after the iteration. -/
theorem SlottedStages.borelIn (hS : SlottedStages F S) (hAll : AllPic S) (hL : LaverStages S)
    (hCH : CHIn M.carrier) (hD : IsMeasured M U D) (hF : F.E = fullDescribed D)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier := by
  obtain ⟨l, hl, -, h1, -, hlarge⟩ := exists_large_of_proper F hAll.proper (empty_mem _)
  obtain ⟨z, hz, hstep⟩ := exists_points_step (UniverseProfile.splittingKeeps.points M U D hD) hF
  refine borelIn_of_laverStages hAll hL hCH
    (TransitiveModel.pair_mem hz RandomPoint.lineParam_mem) hl (fun γ hγ _ K hK ↦ ?_) hG
  obtain ⟨hreg, hpow⟩ := hlarge γ (ZFSet.mem_insert_of_mem _ hγ) K hK
  have he := iter_aleph1 hAll.proper _ hK
  have h1' : aleph1In (M.extend _ hK).carrier ∈ l := he ▸ h1
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hpr := hAll.proper γ hγ K hK
  refine ⟨hreg, h1', fun k y hk hy ↦ ?_⟩
  rcases hS γ hγ K hK hMN with hQ | hQ
  · exact oneStepR_mono (hstep _ hMN he l hl hreg h1' _ hQ hpr (hpow _ hQ) k y hk hy) fst_mem
  have hs : RandomPoint.StageSteps (M.extend _ hK) ((csIterStageQ M S hγ).eval hK) := by
    have of_laver (h : HasLaverProperty ((csIterStageQ M S hγ).eval hK)) :
        RandomPoint.StageSteps (M.extend _ hK) ((csIterStageQ M S hγ).eval hK) :=
      fun _ _ hl hr h1 _ hy ↦ oneStepR_point_pair h hpr hy hl hr h1
    rcases hQ with hQ | hQ | hQ | hQ
    · apply of_laver
      rw [hQ]
      exact hasLaverProperty_of_finitelyDecisive (silver_finitelyDecisive hMN)
    · rw [hQ]
      exact stageSteps_measured hMN
    · exact of_laver (hasLaverProperty_of_totallyProper hQ)
    · apply of_laver
      rw [hQ]
      exact hasLaverProperty_miller
  exact oneStepR_mono (hs k l (hMN hl) hreg h1' y hy) snd_mem

end TopologyByExample.Forcing.MeasuredModel
