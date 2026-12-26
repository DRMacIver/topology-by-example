/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OdSpace.Stretch
public import TopologyByExample.Theorems.SequentialInverseLimit
public import Mathlib.Topology.Metrizable.Uniformity

/-!
# The inverse limit of a fixed star bond

The inverse sequence has the same coordinate star at each stage. All projections are
surjective. Compactness and connectedness come from the general inverse-limit theorems.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OdSpace

open SequentialInverseLimit

/-- The stationary sequence of bonding maps. -/
def system (n : ℕ) (_ : ℕ) : C(Star (n + 1), Star (n + 1)) := ⟨bond, continuous_bond⟩

/-- The inverse-limit continuum. -/
abbrev Space (n : ℕ) := Limit (X := fun _ ↦ Star (n + 1)) (system n)

/-- A compatible metric on the continuum. -/
abbrev metric (n : ℕ) : MetricSpace (Space n) := TopologicalSpace.metrizableSpaceMetric _

variable {n : ℕ}

@[simp] theorem system_apply (k : ℕ) (x : Star (n + 1)) : system n k x = bond x := rfl

theorem surjective_system (n k : ℕ) : Surjective (system n k) := surjective_bond

/-- Projection onto the coordinate star at stage `k`. -/
abbrev stage (n k : ℕ) : C(Space n, Star (n + 1)) :=
  projection (X := fun _ ↦ Star (n + 1)) (system n) k

theorem surjective_stage (n k : ℕ) : Surjective (stage n k) :=
  surjective_projection (X := fun _ ↦ Star (n + 1)) (system n) (surjective_system n) k

@[simp] theorem bond_stage (k : ℕ) (x : Space n) :
    bond (stage n (k + 1) x) = stage n k x := x.property k

theorem bond_image_stage (A : Set (Space n)) (k : ℕ) :
    bond '' (stage n (k + 1) '' A) = stage n k '' A := by
  rw [image_image]
  congr 1
  exact funext (bond_stage k)

instance : Nontrivial (Space n) := (surjective_stage n 0).nontrivial

end TopologyByExample.OdSpace
