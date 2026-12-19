/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module

public import NilBohr.AlweissVertical
public import NilBohr.AlweissOrbit

/-! # Eigenvalues parametrized by integer rows -/

@[expose] public section
noncomputable section
namespace NilBohr.Alweiss

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z] {N : ℕ}

def rowValue (a : Torus N) (w : Fin N → ℤ) : UnitAddCircle := ∑ i, w i • a i

def realRow (w : Fin N → ℤ) : Fin N → ℝ := fun i => (w i : ℝ)

def IsEigen (T : X ≃ₜ X) (u : UnitAddCircle) (f : X → UnitAddCircle) : Prop :=
  Continuous f ∧ ∀ z, f (T z) = f z + u

/-- A real vector space of rows capturing every eigenvalue at the fixed
list of frequencies. -/
def SpectrumBound (R : Z ≃ₜ Z) (a : Torus N) (D : ℕ) : Prop :=
  ∃ W : Submodule ℝ (Fin N → ℝ), Module.finrank ℝ W ≤ D ∧
    ∀ w : Fin N → ℤ, ∀ f, IsEigen R (rowValue a w) f → realRow w ∈ W

end NilBohr.Alweiss
