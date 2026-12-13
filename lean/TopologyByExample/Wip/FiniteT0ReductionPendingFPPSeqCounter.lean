/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.Count
public import TopologyByExample.Crosswalk.AssertDecl

/-!
# The sequential exactly-one counter used in fixed-point searches

The counter uses an auxiliary Boolean after each input except the last. A true input
or a true preceding auxiliary forces the next auxiliary to be true. A true input and
a true preceding auxiliary cannot occur together. The at-least-one clause makes this
an encoding of exactly one true input.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

/-- The sequential at-most-one clauses for the remaining inputs. `seen` is the preceding
auxiliary variable. At the start this variable is replaced by the constant `false`.
The last input has no auxiliary variable. -/
def SequentialCounter : Bool → List Bool → List Bool → Prop
  | _, [], aux => aux = []
  | seen, [x], aux => aux = [] ∧ (!x || !seen) = true
  | seen, x :: y :: xs, s :: aux =>
      ((!seen || s) = true ∧ (!x || !seen) = true ∧ (!x || s) = true) ∧
        SequentialCounter s (y :: xs) aux
  | _, _ :: _ :: _, [] => False

private theorem exists_sequentialCounter_iff (seen : Bool) (xs : List Bool) :
    (∃ aux, SequentialCounter seen xs aux) ↔ xs.count true + seen.toNat ≤ 1 := by
  induction xs generalizing seen with
  | nil =>
      cases seen <;> simp [SequentialCounter]
  | cons x xs ih =>
      cases xs with
      | nil =>
          cases seen <;> cases x <;> simp [SequentialCounter]
      | cons y ys =>
          constructor
          · rintro ⟨aux | ⟨s, aux⟩, h⟩
            · simp [SequentialCounter] at h
            · have hr := (ih s).mp ⟨aux, h.2⟩
              have hc := h.1
              cases seen <;> cases x <;> cases s <;>
                simp_all [Bool.toNat, List.count_cons]
          · intro h
            have hr : (y :: ys).count true + (seen || x).toNat ≤ 1 := by
              cases seen <;> cases x <;>
                simp_all [Bool.toNat, List.count_cons]
            obtain ⟨aux, haux⟩ := (ih (seen || x)).mpr hr
            refine ⟨(seen || x) :: aux, ?_, haux⟩
            cases seen <;> cases x <;>
              simp_all [Bool.toNat, List.count_cons]

/-- The at-least-one clause and the sequential at-most-one clauses. PySAT uses a
single binary inequality clause for two inputs. -/
def SequentialExactlyOne (xs aux : List Bool) : Prop :=
  xs.any id = true ∧
    match xs with
    | [x, y] => aux = [] ∧ (!x || !y) = true
    | _ => SequentialCounter false xs aux

/-- Hiding the fresh auxiliary variables leaves exactly the assignments with one true input. -/
theorem exists_sequentialExactlyOne_iff (xs : List Bool) :
    (∃ aux, SequentialExactlyOne xs aux) ↔ xs.count true = 1 := by
  have hSome : xs.any id = true ↔ 0 < xs.count true := by
    rw [List.count_pos_iff, List.any_eq_true]
    simp
  have hCounter : (∃ aux,
      match xs with
      | [x, y] => aux = [] ∧ (!x || !y) = true
      | _ => SequentialCounter false xs aux) ↔ xs.count true ≤ 1 := by
    cases xs with
    | nil => simp [SequentialCounter]
    | cons x xs =>
      cases xs with
      | nil => simpa using exists_sequentialCounter_iff false [x]
      | cons y ys =>
        cases ys with
        | nil => cases x <;> cases y <;> simp
        | cons z zs => simpa using exists_sequentialCounter_iff false (x :: y :: z :: zs)
  constructor
  · rintro ⟨aux, hAtLeastOne, hAtMostOne⟩
    have hp := hSome.mp hAtLeastOne
    have hle := hCounter.mp ⟨aux, hAtMostOne⟩
    omega
  · intro h
    obtain ⟨aux, hAtMostOne⟩ := hCounter.mpr (by omega)
    exact ⟨aux, hSome.mpr (by omega), hAtMostOne⟩

assert_standard_axioms exists_sequentialExactlyOne_iff

end TopologyByExample.FinitePoset
