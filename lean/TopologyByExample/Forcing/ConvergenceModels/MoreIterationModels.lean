/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Iterations
public import TopologyByExample.Forcing.ConvergenceModels.LastStep
public import TopologyByExample.Forcing.JointProfiles.Iterations
public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.PartitionPromise.Iterand
public import TopologyByExample.Forcing.ProperModels.Cohen
public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.ConvergenceModels.Rows.Requirements
import TopologyByExample.Forcing.JointProfiles.NoPartition
import TopologyByExample.Forcing.JointProfiles.SmallInvariants
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.PartitionPromise.Rows

/-!
# The splitting columns condition in further models

Finitely decisive posets have conditions which meet countably many sets that are dense in a
countable elementary submodel, so they are row preserving for all index sets. Countable posets are
row preserving as well. Hence in the iteration of the forcing with promises, with or without Souslin
trees, and in the iteration of Cohen forcing without Souslin trees, every free filter and every
dense family of infinite sets of naturals are tested by at most `ℵ₁` sets. If moreover `2^ℵ₁ = 𝔠`
then the splitting columns condition holds. We realise it together with the profiles of these
models, and in the first two of them with the slalom property and bounded localisation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing PartitionPromise ProperPreservation

/-- **Finitely decisive posets meet countably many traces.** -/
theorem PartitionPromise.meetsTraces_of_finitelyDecisive {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ForcingPoset V} (hQ : FinitelyDecisive V Q) : RowHitting.MeetsTraces V Q := by
  intro θ N A T hθ hr hw hn hP hl hA hc hd hT hTP
  by_cases h1 : aleph1In V ∈ θ
  · exact exists_meets hQ ⟨hθ, hr, h1, hn⟩ hP hl hA hc hd hT hTP
  -- If `θ` is at most `ℵ₁` then the poset is countable, so it is contained in the submodel.
  obtain ⟨κ, hκ, hi⟩ :=
    exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθ hr.1 (hn.2.2.1 hP)
  have hκ1 : κ ∈ aleph1In V := by
    rcases hr.1.1.mem_trichotomous (isOrdinal_aleph1In (M := V)) with h | h | h
    · exact (isOrdinal_aleph1In (M := V)).isTransitive.mem_trans hκ h
    · exact h ▸ hκ
    · exact (h1 h).elim
  have hPc : IsCountableIn V Q.P := hasInjectionIn_trans Q.P_mem (trans hθ hκ) omega_mem hi
    (isCountableIn_of_mem_aleph1In hκ1)
  have hsub := elemSubmodel_countable_subset hθ hr hw hn.2.2 hP hPc
  refine ⟨T, .refl hTP, fun E hE r hr ↦ ?_⟩
  obtain ⟨X, -, hXE, hXr⟩ := hd E hE r (hsub hr.mem_left) hr.mem_left
  exact ⟨X, hXE, X, hXr.mem_left, hXr, .refl hXr.mem_left⟩

namespace SplittingColumns

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {κ : ZFSet.{u}}

/-- The iterands of the forcing with promises are row preserving for all index sets. -/
theorem supplies_promise_rowPreserving (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (promiseSpec M hκ ho) fun N Q ↦ IndexedRows.RowPreserving N.carrier Q :=
  (supplies_promise_finitelyDecisive M hκ ho).mono fun _ _ h ↦
    IndexedRows.rowPreserving_of_meetsTraces (meetsTraces_of_finitelyDecisive h)

/-- The Cohen iterands are row preserving for all index sets. -/
theorem supplies_cohen_rowPreserving (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (cohenSpec M hκ ho) fun N Q ↦ IndexedRows.RowPreserving N.carrier Q :=
  (cohenBounded M).supplies hκ ho fun _ hN ↦ IndexedRows.rowPreserving_of_countable <| by
    rw [cohenBounded_P hN]
    exact isCountableIn_rndBinSeqs

private theorem splittingColumnsIn_of_holds {v : UniverseProfile} {W N : CTM.{u}}
    (hN : LastStep W N) (hc : ContinuumEqAleph2In W.carrier) (hW : SmallTestsIn W.carrier)
    (h : v.Holds N.carrier) (hv : v.largePower = false) : SplittingColumnsIn N.carrier :=
  hN.splittingColumnsIn hc hW <| not_not.mp fun h' ↦
    Bool.false_ne_true (hv.symm.trans (h.largePower.mpr h'))

open UniverseProfile

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin trees and the splitting columns
condition. -/
theorem realised_cohen_noTree_splittingColumns :
    ∃ N : CTM.{u}, (withoutTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingColumnsIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_cohen_noTree.{u} false
  exact ⟨N, h, hN.continuumEqAleph2In hc, splittingColumnsIn_of_holds hN hc
    (smallTestsIn_souslinFree (supplies_cohen_isPicIn M _ _)
      (supplies_cohen_rowPreserving _ _) hM.ch hG) h rfl⟩

/-- `𝔡 = non(ℳ) = ℵ₁` without a partition of Cantor space into `ℵ₁` closed sets, with
`2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, the slalom property, bounded localisation and the splitting columns
condition. -/
theorem realised_noPartition_splittingColumns :
    ∃ N : CTM.{u}, (withTree false true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SplittingColumnsIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hs, hc, hN, h⟩ := exists_noPartition_tree.{u} false
  have hAll := (supplies_promise_isPicIn M aleph2In_mem isOrdinal_aleph2In).stage
  obtain ⟨hSP, hBL⟩ := AllPic.principles_of_slalom hAll hM.ch hG hs
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.slalomPropertyIn hSP, hN.boundedLocalizationIn hBL,
    splittingColumnsIn_of_holds hN hc (smallTestsIn_iteration hAll
      (supplies_promise_rowPreserving _ _).stage hM.ch hG) h rfl⟩

/-- `𝔡 = non(ℳ) = ℵ₁` without a partition of Cantor space into `ℵ₁` closed sets, with
`2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin trees, the slalom property, bounded localisation and the splitting
columns condition. -/
theorem realised_noPartition_noTree_splittingColumns :
    ∃ N : CTM.{u}, (withoutTree false true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SplittingColumnsIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hs, hc, hN, h⟩ := exists_noPartition_noTree.{u} false
  have hA := supplies_promise_isPicIn M aleph2In_mem isOrdinal_aleph2In
  obtain ⟨hSP, hBL⟩ := AllPic.principles_of_slalom (allPic_souslinFree hA) hM.ch hG hs
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.slalomPropertyIn hSP, hN.boundedLocalizationIn hBL,
    splittingColumnsIn_of_holds hN hc (smallTestsIn_souslinFree hA
      (supplies_promise_rowPreserving _ _) hM.ch hG) h rfl⟩

end SplittingColumns

end TopologyByExample.Forcing

assert_standard_axioms
  TopologyByExample.Forcing.PartitionPromise.meetsTraces_of_finitelyDecisive
assert_standard_axioms
  TopologyByExample.Forcing.SplittingColumns.realised_cohen_noTree_splittingColumns
assert_standard_axioms
  TopologyByExample.Forcing.SplittingColumns.realised_noPartition_splittingColumns
assert_standard_axioms
  TopologyByExample.Forcing.SplittingColumns.realised_noPartition_noTree_splittingColumns
