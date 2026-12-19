/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGenerators
public import TopologyByExample.Theorems.ProjectionPolyhedra

/-!
# Single changes and choices deferred to the final components

Reindex the four individual changes on compact CW complexes. The Euler
and fixed point choices are made when adjoining the final components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection.Generators

private theorem final_choice {k : ℕ} (hk : k = 13 ∨ k = 28) : Inputs (changes [k]) := by
  obtain ⟨X, tx, fx, ex, hx⟩ := Inputs.empty
  refine ⟨X, tx, fx, fun _ ↦ ex not_false, fun i hi ↦ ?_⟩
  have hn : i.val + 1 ≠ k := by
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hi
    omega
  simpa only [changes, List.mem_singleton, hn] using hx i hi

private theorem singleton_change (i : Fin 32) :
    changes [i.val + 1] = fun j ↦ j = i := by
  funext j
  simp [changes, Fin.ext_iff]

private theorem single (i : Fin 32) (hi : Inputs (fun j ↦ j = i)) :
    Inputs (changes [i.val + 1]) := by
  rwa [singleton_change]

/-- The acyclic presentation complex. -/
theorem presentation : Inputs (changes [9]) := single 8 inputs_nonabelian

/-- A single point. -/
theorem point : Inputs (changes [14]) := single 13 inputs_h

/-- The product of a circle and a sphere. -/
theorem circleSphere : Inputs (changes [22]) := single 21 inputs_first

/-- The suspended projective plane. -/
theorem suspendedPlane : Inputs (changes [25]) := single 24 inputs_torsion

/-- Request nonvanishing Euler characteristic. -/
theorem euler : Inputs (changes [13]) := final_choice (.inl rfl)

/-- Request a fixed-point-free homeomorphism. -/
theorem swap : Inputs (changes [28]) := final_choice (.inr rfl)

end TopologyByExample.IndependentProjection.Generators
