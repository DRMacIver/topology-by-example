/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Spaces.MengerCells.FixedSets

/-!
# Complete invariance for homeomorphisms of the Menger curve

Iwamoto's fixed-set theorem for compact zero-dimensional groups on Menger manifolds covers
this case, with the two-element group. Here we use a direct construction in the ternary
model. See Y. Iwamoto, *Structure of Menger manifolds and transformation groups*,
University of Tsukuba, 1996, Theorem 6.1.1.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-- Chigogidze–Kawamura–Tymchatyn Problem 6.4.3, TBE-OP-0914. -/
theorem mengerUniversalCurve_hasCiph : ChigogidzeKawamuraTymchatynMengerUniversalCurveHasCiph := by
  have he : mengerCurveSet = MengerCurve.carrier := MengerCells.carrier_eq.symm
  change HasCiph ↥mengerCurveSet
  rw [he]
  intro A hA _
  obtain ⟨h, _, hf⟩ := MengerCells.exists_involution hA
  exact ⟨h, hf⟩

end TopologyByExample.OpenProblems.HoustonAndNadlerContinua
