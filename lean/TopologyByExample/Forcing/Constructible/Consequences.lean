/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal
public import TopologyByExample.Forcing.Combinatorics.BoundingNumber
public import TopologyByExample.Forcing.Combinatorics.ClubGuessing
public import TopologyByExample.Forcing.Combinatorics.DiamondStar
public import TopologyByExample.Forcing.Combinatorics.SouslinTree.Diamond
public import TopologyByExample.Forcing.Combinatorics.TowerOfCH
public import TopologyByExample.Forcing.Constructible.CountableModel
public import TopologyByExample.Forcing.Constructible.DiamondStar

/-!
# Models of combinatorial principles from `L`

The combinatorial statements which hold in a transitive model of the axiom of constructibility,
among them the generalized continuum hypothesis, `♢`, `♣*` and the existence of a Souslin tree, and
a countable transitive model for each of them.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- **Jensen's `♢` in `L`**: every `[TransitiveModel M]` satisfying `axL` satisfies
`DiamondIn M`. -/
theorem diamondIn_of_satisfies_axL (hAx : Satisfies M axL.{u}) : DiamondIn M :=
  diamondStarIn_implies_diamondIn (diamondStarIn_of_satisfies_axL hAx)

/-- There exists a countable transitive model of `ZFC + V = L`,
which satisfies `GCH`, `♢*`, and `♢`. -/
theorem exists_ctm_constructible :
    ∃ M : CTM.{u}, Satisfies M.carrier axL.{u} ∧
      GCHIn M.carrier ∧ DiamondStarIn M.carrier ∧ DiamondIn M.carrier := by
  obtain ⟨M, hAx⟩ := exists_ctm_axL.{u}
  exact ⟨M, hAx, gchIn_of_satisfies_axL hAx, diamondStarIn_of_satisfies_axL hAx,
    diamondIn_of_satisfies_axL hAx⟩

/-- Model existence for `CH` (from `L`). -/
theorem exists_ctm_ch_constructible : ∃ M : CTM.{u}, CHIn M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, gchIn_implies_chIn hGCH⟩

/-- Model existence for `¬ (𝔠 = ℵ₂)` (from `L`). -/
theorem exists_ctm_not_continuumEqAleph2 : ∃ M : CTM.{u}, ¬ ContinuumEqAleph2In M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_not_continuumEqAleph2In (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `¬ (ℵ₂ < 𝔠)` (from `L`). -/
theorem exists_ctm_not_continuumGtAleph2 : ∃ M : CTM.{u}, ¬ ContinuumGtAleph2In M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_not_continuumGtAleph2In (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `¬ (ℵ_ω ≤ 𝔠)` (from `L`). -/
theorem exists_ctm_not_continuumGeAlephOmega :
    ∃ M : CTM.{u}, ¬ ContinuumGeAlephOmegaIn M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_not_continuumGeAlephOmegaIn (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `¬ (ℵ_ω ≤ 2^𝔠)` (from `L`). -/
theorem exists_ctm_not_powerContinuumGeAlephOmega :
    ∃ M : CTM.{u}, ¬ PowerContinuumGeAlephOmegaIn M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, gchIn_implies_not_powerContinuumGeAlephOmegaIn hGCH⟩

/-- Model existence for `¬ (2^{ℵ₁} = 𝔠)` (from `L`). -/
theorem exists_ctm_not_powerAleph1EqContinuum :
    ∃ M : CTM.{u}, ¬ PowerAleph1EqContinuumIn M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_not_powerAleph1EqContinuumIn (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `𝔟 = ℵ₁` (from `L`). -/
theorem exists_ctm_boundingNumberEqAleph1 : ∃ M : CTM.{u}, BoundingNumberEqAleph1In M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_boundingNumberEqAleph1In (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `𝔱 = ℵ₁` (from `L`). -/
theorem exists_ctm_towerNumberEqAleph1 : ∃ M : CTM.{u}, TowerNumberEqAleph1In M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_towerNumberEqAleph1In (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `𝔱 = 𝔠` (from `L`). -/
theorem exists_ctm_towerNumberEqContinuum : ∃ M : CTM.{u}, TowerNumberEqContinuumIn M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_towerNumberEqContinuumIn (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `♢` (from `L`). -/
theorem exists_ctm_diamond : ∃ M : CTM.{u}, DiamondIn M.carrier :=
  let ⟨M, _, _, _, hD⟩ := exists_ctm_constructible.{u}
  ⟨M, hD⟩

/-- Model existence for `♣*` (from `L`, via `♢* → ♣*`). -/
theorem exists_ctm_clubGuessingStar : ∃ M : CTM.{u}, ClubGuessingStarIn M.carrier :=
  let ⟨M, _, _, hDS, _⟩ := exists_ctm_constructible.{u}
  ⟨M, diamondStarIn_implies_clubGuessingStarIn hDS⟩

/-- Model existence for a normal binary Souslin tree (from `L`, via `♢ → Souslin tree`). -/
theorem exists_ctm_binarySouslinTree : ∃ M : CTM.{u}, ExistsBinarySouslinTreeIn M.carrier :=
  let ⟨M, _, _, _, hD⟩ := exists_ctm_constructible.{u}
  ⟨M, diamondIn_implies_existsBinarySouslinTreeIn hD⟩

end TopologyByExample.Forcing
