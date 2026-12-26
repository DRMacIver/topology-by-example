/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.PathAmenability.Orthogonal

/-!
# Amenability of the continuous path group of SO(3)

Apply the invariant-mean theorem to the identity component of the orthogonal group
of real Euclidean three-space, and transport the average to the specified group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PathAmenability

open TopologyByExample.PathAmenability unitInterval

/-- Continuous paths in the identity component of the three-dimensional orthogonal group
form an amenable topological group (TBE-OP-0674). -/
theorem proved : Opit2Ch38To55.PestovContinuousLoopsSOThreeAmenable := by
  intro K _ _ eK _ h1 hm G _ _ eG _ _ hmul
  let e : G ≃ₜ C(I, (Subgroup.connectedComponentOfOne K)) := eG
  have he (a b : G) : e (a * b) = e a * e b :=
    ContinuousMap.ext fun t ↦ Subtype.ext (hmul a b t)
  obtain ⟨A, ha⟩ := invariant_of_homeomorph e he (orthogonal_paths eK h1 hm)
  exact ⟨A.app, A.add, A.smul, A.pos, A.one, fun g ↦ ha g⁻¹⟩

end TopologyByExample.OpenProblems.Solutions.PathAmenability
