/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Rational chains and support conditions

We use the concrete singular complex augmented by summing coefficients.
A chain supported in a subset uses only simplices lying entirely in it.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

/-- A singular simplex. -/
abbrev Simplex (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

/-- A rational singular chain. -/
abbrev Ch (X : Type*) [TopologicalSpace X] (n : ℕ) := ConcreteChain ℚ X n

/-- The rational boundary operator. -/
abbrev bd (X : Type*) [TopologicalSpace X] (n : ℕ) := concreteBoundary ℚ X n

/-- The augmentation of degree-zero chains. -/
def aug (X : Type*) [TopologicalSpace X] : Ch X 0 →ₗ[ℚ] ℚ :=
  Finsupp.lsum ℚ fun _ ↦ LinearMap.id

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

@[simp] theorem aug_single (s : Simplex X 0) (q : ℚ) :
    aug X (Finsupp.single s q) = q := by simp [aug]

/-- A cycle in the augmented complex. -/
def Cycle : ∀ {j : ℕ}, Ch X j → Prop
  | 0, c => aug X c = 0
  | j + 1, c => bd X j c = 0

/-- All simplices occurring with nonzero coefficient have image in the given set. -/
def Supported (U : Set X) (c : Ch X n) : Prop :=
  ∀ s ∈ c.support, range s ⊆ U

end TopologyByExample.Lefschetz
