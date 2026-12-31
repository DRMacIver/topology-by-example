/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.FanGuides.Perfect
public import TopologyByExample.Forcing.OstaszewskiFull.MoreRows
public import TopologyByExample.Forcing.PromiseSeparation.Rows
import TopologyByExample.Forcing.BorelGuesses.Steps
import TopologyByExample.Forcing.ConvergenceModels.Diamond.PromiseRead
import TopologyByExample.Forcing.ConvergenceModels.MoreIterationModels
import TopologyByExample.Forcing.ConvergenceModels.Small
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.FanGuides.Collapse
import TopologyByExample.Forcing.FanGuides.Size
import TopologyByExample.Forcing.Unpredictable.LastStep

/-!
# Guided prediction in the model without closed partitions

The forcing with promises supplies both the perfect tree preservation theorem and
room for all finite words. Its iteration keeps the Souslin tree and the dense
system. The same generic extension separates the prescribed families and
satisfies the unpredictability principle. The optional collapse preserves prediction
because its tests, including the dense sets, can be coded by sequences of length `ω₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise ProperIteration SubOstaszewski
  UniverseProfile ProperPreservation TraceIteration CoherentNormality
open _root_.TopologyByExample.Forcing.SplittingColumns

/-- The promise iteration satisfies guided prediction. -/
theorem guidedIn_promise {M : CTM.{u}} {G : Set ZFSet.{u}}
    (hd : DiamondIn M.carrier) (hc : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M (promiseSpec M aleph2In_mem isOrdinal_aleph2In)
      (ZFSet.mem_insert _ _)) G)
    (hs : Slalom M.carrier (M.extend _ hG).carrier) : GuidedIn (M.extend _ hG).carrier := by
  have hp := (supplies_promise M aleph2In_mem isOrdinal_aleph2In).stage
  have hi : PerfectIterands (promiseSpec M aleph2In_mem isOrdinal_aleph2In) :=
    fun β hβ F hF ↦ .inl (hp β hβ F hF)
  refine hi.guidedIn ?_ hd hc hG hs
  intro β hβ F hF
  rw [hp β hβ F hF, ← ProperIteration.iter_aleph1 hi.allProper (ZFSet.mem_insert_of_mem _ hβ) hF]
  exact words_inject_promise

/-- Guided prediction, separation, unpredictability and the splitting diamond with
`𝔡 = non(ℳ) = ℵ₁`, no partition into `ℵ₁` closed sets, and either power-set value. -/
theorem exists_noPartition_guided (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      (SplittingColumnsIn N.carrier ↔ power = false) ∧ SplittingDiamondIn N.carrier ∧
      GuidedIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hs, hc, hN, hWN, h⟩ := exists_noPartition_tree_preserving.{u} power
  have hAll : AllPic (promiseSpec M aleph2In_mem isOrdinal_aleph2In) :=
    (supplies_promise_isPicIn M aleph2In_mem isOrdinal_aleph2In).stage
  obtain ⟨hSP, hBL⟩ := AllPic.principles_of_slalom hAll hM.ch hG hs
  have hcN := hN.continuumEqAleph2In hc
  refine ⟨N, h, hcN, hN.slalomPropertyIn hSP, hN.boundedLocalizationIn hBL,
    (hWN.existsFullSystemIn (existsFullSystemIn_iteration hM.diamond hAll.proper
      (supplies_promise_keepsFull _ _).stage hG)).existsCompactDenseSystemIn,
    ⟨fun h' ↦ ?_, fun h' ↦ ?_⟩, hN.splittingDiamondIn (splittingDiamondIn_promise hM.ch hG),
    (guidedIn_promise hM.diamond hM.ch hG hs).up hWN,
    hWN.separationPrincipleIn (separationPrincipleIn_promise hM.ch hG),
    hWN.unpredictabilityPrincipleIn (unpredictabilityPrincipleIn_promise hM.ch hG)⟩
  · exact Bool.eq_false_of_not_eq_true fun hp ↦
      h.largePower.mp hp ((splittingColumnsIn_iff hcN).mp h').1
  · exact hN.splittingColumnsIn hc (smallTestsIn_iteration hAll
      (SplittingColumns.supplies_promise_rowPreserving _ _).stage hM.ch hG)
      (not_not.mp fun h1 ↦ Bool.false_ne_true (h' ▸ h.largePower.mpr h1))

assert_standard_axioms guidedIn_promise
assert_standard_axioms exists_noPartition_guided

end TopologyByExample.Forcing.FanIteration
