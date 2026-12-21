/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Path

/-!
# Simultaneous changes of space and time on a path

We keep track of which homeomorphisms of the space lift to changes
of parameter and of a finite set meeting every parameter orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open unitInterval

namespace TopologyByExample

variable {X : Type} [TopologicalSpace X] {x y : X}

/-- An endpoint-fixing change of time realising a given change of space. -/
def PathChange (p : Path x y) (g : X ≃ₜ X) (e : I ≃ₜ I) : Prop :=
  e 0 = 0 ∧ e 1 = 1 ∧ ∀ t, p (e t) = g (p t)

/-- Every allowed change of space can be lifted, and there are finitely
many parameter orbits under the simultaneous changes. -/
structure FinitePathOrbits (G : (X ≃ₜ X) → Prop) (p : Path x y) : Prop where
  lift : ∀ g, G g → ∃ e, PathChange p g e
  reps : ∃ S : Set I, S.Finite ∧ ∀ t : I, ∃ g, G g ∧ ∃ e, PathChange p g e ∧ e t ∈ S

end TopologyByExample
