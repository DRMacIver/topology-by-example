/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Ladder
public import TopologyByExample.Forcing.LadderRows.General
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.FanGuides.Collapse
import TopologyByExample.Forcing.LadderRows.Ground
import TopologyByExample.Forcing.MixedRows.Partitions
import TopologyByExample.Forcing.PartitionPromise.Iterand
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Guided prediction together with ladder uniformisation

Alternate perfect trees and the ladder forcing throughout an iteration of length `ω₂`.
Ordinary perfect trees preserve a partition of Cantor space into `ℵ₁` closed sets. Adding
promises instead rules out every such partition. In both cases the optional collapse keeps
the guided predictor and the ladder uniformisation, and yields splitting columns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise ProperIteration SubOstaszewski
  UniverseProfile LadderPoset MixedRows
open _root_.TopologyByExample.Forcing.SplittingColumns

private theorem exists_ladder_guided (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    {partition : Bool} (ha : ∀ M, CHIn M.carrier → PerfectCompanion (A M) partition)
    (hA : ∀ M, Supplies (A M) PerfectStep) (power : Bool) :
    ∃ N : CTM.{u}, (withoutQSet power true true false false false false false partition).Holds
      N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ SlalomPropertyIn N.carrier ∧
      (SplittingColumnsIn N.carrier ↔ power = false) ∧ GuidedIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨d, p, hd⟩ := DiamondTable.exists_table hM.diamond
  obtain ⟨E, L, l, T, S, hL, hl, hE, hTM, hT, hTE, hbits⟩ :=
    exists_ground_of_sequence hd.sequence hd.predicts
  obtain ⟨hc, hr⟩ := ha M hM.ch
  obtain ⟨G, hG, N, hAll, hN, hWN, hh, hcont, hUL, hCD, hSP⟩ :=
    hc.ladder_with hr hM S hL hl hE hTM hT hTE power true
  obtain ⟨hg, hs⟩ := guidedIn_mixed S (hA M) hd hbits hM.ch hAll hG
  refine ⟨N, hh, hcont, hUL, hCD, hSP, ⟨fun h ↦ ?_, fun hp ↦ ?_⟩, hg.up hWN⟩
  · exact Bool.eq_false_of_not_eq_true fun hp ↦
      hh.largePower.mp hp ((splittingColumnsIn_iff hcont).mp h).1
  exact hN.splittingColumnsIn_of_holds (hAll.continuumEqAleph2In hG hc.real.cofinally_limit)
    hs hh hp

/-- **Forcing with promises and ladder uniformisation.** The guided predictor coexists with
uniformisation and a compact dense system in both power-set cases, without a closed partition. -/
theorem exists_promise_ladder_guided (power : Bool) :
    ∃ N : CTM.{u}, (withoutQSet power true true false false false false false false).Holds
      N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ SlalomPropertyIn N.carrier ∧
      (SplittingColumnsIn N.carrier ↔ power = false) ∧ GuidedIn N.carrier :=
  exists_ladder_guided (fun M ↦ promiseSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun _ ↦ promise_companion) (fun M ↦
      (supplies_promise M _ _).mono fun _ _ h ↦ Or.inl h) power

/-- **Sacks forcing and ladder uniformisation.** The guided predictor coexists with
uniformisation and a compact dense system in both power-set cases, with a closed partition. -/
theorem exists_sacks_ladder_guided (power : Bool) :
    ∃ N : CTM.{u}, (withoutQSet power true true false false false false false true).Holds
      N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ SlalomPropertyIn N.carrier ∧
      (SplittingColumnsIn N.carrier ↔ power = false) ∧ GuidedIn N.carrier :=
  exists_ladder_guided sacksIterSpec (fun _ ↦ sacks_companion)
    (fun _ ↦ supplies_sacks.mono fun _ _ h ↦ Or.inr h) power

assert_standard_axioms exists_promise_ladder_guided
assert_standard_axioms exists_sacks_ladder_guided

end TopologyByExample.Forcing.FanIteration
