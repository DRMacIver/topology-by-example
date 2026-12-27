/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Distortion

/-!
# Sphere orbits and the left completion

Pestov defines distortion for homogeneous spaces. As the action on a
Banach sphere may be intransitive, this formulation asks for an orbit
with distortion. For a transitive action that orbit is the entire sphere.
The finite criterion of TBE-OP-0875 has different quantifiers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open TopologicalSpace TopologyByExample.Banach.Oscillation

namespace TopologyByExample.OpenProblems.Opit2Ch38To55

/-- An orbit version of Hjorth's question
[pearl-2007-open-problems-ii, Ch. 44, Question 26, p. 445].
Does some unit vector have an orbit with distortion, defined using
the right ideals of the strong left completion? -/
def HjorthSphereOrbitDistortion : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E],
    CompleteSpace E → SeparableSpace E → (¬ FiniteDimensional ℝ E) →
    ∃ x : E, ‖x‖ = 1 ∧ OrbitDistortion x

end TopologyByExample.OpenProblems.Opit2Ch38To55
