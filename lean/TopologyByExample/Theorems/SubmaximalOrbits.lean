/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.DenseSets
import TopologyByExample.Theorems.SubmaximalFiltered
import TopologyByExample.Theorems.TinyBundle055

/-!
# Homeomorphism orbits of compact submaximal spaces

A compact submaximal space has only finitely many nonisolated points.
The incidence of each isolated point with these exceptional points
determines its orbit up to a finite list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SubmaximalSpace

/-- Compact submaximal spaces have finitely many homeomorphism orbits. -/
theorem finite_orbits {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (h : SubmaximalSpace X) : FinitelyManyOrbitsSpace X := by
  let A := {x : X | ¬IsOpen ({x} : Set X)}
  exact HomeoGroups.finite_orbits_of_finite_exceptions A
    (h.finite_nonisolated isCompact_univ (subset_univ A) (fun _ hx ↦ hx))
    (fun _ hx ↦ by_contra hx)

end TopologyByExample.SubmaximalSpace
