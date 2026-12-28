/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BinaryHomology
import all TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Spaces.RigidBouquetPlane
import Mathlib.LinearAlgebra.Countable

/-!
# Uncountable groups of retracts

The section of a retraction injects the groups of the retract
into the corresponding groups of the original space. Neither
connectivity nor separation is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Uncountability of a fundamental group passes from a retract
to the ambient space at the image base point. -/
theorem uncountable_fundamentalGroup_of_retract
    (i : C(X, Y)) (r : C(Y, X)) (h : LeftInverse r i)
    (x : X) (hx : Uncountable (FundamentalGroup X x)) :
    Uncountable (FundamentalGroup Y (i x)) :=
  (fundamental_leftInverse i r h x).injective.uncountable

/-- Uncountability of singular homology in any given degree and
with any given coefficients passes up a split inclusion. -/
theorem uncountable_singularHomology_of_retract (R : Type) [CommRing R] (n : ℕ)
    (i : C(X, Y)) (r : C(Y, X)) (h : LeftInverse r i)
    (hx : Uncountable (SingularHomology R X n)) :
    Uncountable (SingularHomology R Y n) :=
  (CWComplexes.split_linear R i r h n).injective.uncountable

/-- A single uncountable rational homology group violates the
finiteness requirement in the definition of Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace_of_uncountable (n : ℕ)
    (hu : Uncountable (SingularHomology ℚ X n)) : ¬EulerCharacteristicZeroSpace X := by
  intro h
  obtain ⟨_, -, hf, -⟩ := h.out
  have := hf n
  exact hu.not_countable (Countable.of_moduleFinite (R := ℚ))

end TopologyByExample
