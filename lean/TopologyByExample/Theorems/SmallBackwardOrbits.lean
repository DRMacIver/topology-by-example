/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BackwardSaturation
public import Mathlib.Data.Set.Countable

/-!
# Countability of backward orbits

Countable targets and countable fibres suffice. We record the
corresponding finiteness statement at each finite depth as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {X : Type*} {f : X → X} {S : Set X}

/-- The preimage of a finite set under any fixed iterate of a
finite-to-one map is finite. -/
theorem finite_preimage_iterate_of_finite (hf : ∀ T : Set X, T.Finite → (f ⁻¹' T).Finite)
    (hs : S.Finite) (n : ℕ) : (f^[n] ⁻¹' S).Finite := by
  induction n with
  | zero => exact hs
  | succ n ih => exact hf _ ih

/-- A countable union of countable backwards levels is countable. -/
theorem countable_backwardSaturation (hf : ∀ T : Set X, T.Countable → (f ⁻¹' T).Countable)
    (hs : S.Countable) : (backwardSaturation f S).Countable := by
  apply countable_iUnion
  intro n
  induction n with
  | zero => exact hs
  | succ n ih => exact hf _ ih

/-- For finite targets finite fibres are enough to make all
backward levels together countable. -/
theorem countable_backwardSaturation_of_finite
    (hf : ∀ T : Set X, T.Finite → (f ⁻¹' T).Finite) (hs : S.Finite) :
    (backwardSaturation f S).Countable :=
  countable_iUnion fun n ↦ (finite_preimage_iterate_of_finite hf hs n).countable

end TopologyByExample
