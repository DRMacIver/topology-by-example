/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Endpoint
import TopologyByExample.Forcing.FreeBranches.Preparation
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free or bounded sets at a small splitting number

Start with the table preparation, then use cofinally many stages freeing entire families
of relations. Both choices of the remaining stages preserve the strict power gap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBook

open UniverseProfile CoherentNormality

/-- Free or bounded sets, separation, unpredictability and supported splitting hold together
with a small splitting number, large bounding and meagre covering numbers,
and the strict power gap. -/
theorem exists_hechler_power :
    ∃ N : CTM.{u}, (withoutTree true true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      SplittingCompacta.SupportedSplittingIn N.carrier := by
  obtain ⟨M, hc, hp, h⟩ := FreeBranches.exists_prepared.{u}
  exact exists_profile hc hp h

assert_standard_axioms exists_hechler_power

/-- A small bounding number can coexist with these conclusions. -/
theorem exists_narrow_power :
    ∃ N : CTM.{u}, (withoutTree true true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      SplittingCompacta.SupportedSplittingIn N.carrier := by
  obtain ⟨M, hc, hp, h⟩ := FreeBranches.exists_prepared.{u}
  exact exists_narrow_profile hc hp h

assert_standard_axioms exists_narrow_power

end TopologyByExample.Forcing.FreeBook
