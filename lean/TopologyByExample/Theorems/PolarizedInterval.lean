/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedStrategies
public import TopologyByExample.Theorems.CoverPairs
import TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# A polarized interval without single selections

Finite responses suffice on a countable union of compact sets. The
interval obstructs single responses via the length estimate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- The polarized relation holds on every σ-compact space. -/
theorem sigmaCompact [SigmaCompactSpace X] : Polarized X := by
  have : SigmaRelative X := sigmaRelative_of_sigmaCompact
  exact strategic markovOmega_of_sigmaRelative.strategic

/-- A continuous image equal to the unit interval precludes single
selections from ω-covers. -/
theorem not_single {f : X → unitInterval} (hf : Continuous f) (hs : Surjective f) :
    ¬ Wins .omega .one .sequence X := by
  intro h
  apply ForbiddenTriples.k13_4 _ h
  refine not_rothberger_of_interval (f := fun x ↦ 5 * (f x : ℝ))
    (continuous_const.mul (continuous_subtypeVal.comp hf)) ?_
  rintro t ⟨ht, ht'⟩
  obtain ⟨x, hx⟩ := hs ⟨t / 5, by constructor <;> linarith⟩
  exact ⟨x, by dsimp only; rw [hx]; dsimp; ring⟩

/-- The unit interval satisfies the polarized relation but fails
the single-selection property for ω-covers. -/
theorem interval : Polarized unitInterval ∧ ¬ Wins .omega .one .sequence unitInterval :=
  ⟨sigmaCompact, not_single continuous_id surjective_id⟩

end TopologyByExample.PolarizedCovers
