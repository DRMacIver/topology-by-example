/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionCorrection
public import TopologyByExample.Theorems.ProjectionGenerators

/-!
# Realising a union of prescribed changes

A list of property labels describes changes from a reference profile.
A family can combine such lists if every finite selection, including
the empty selection, has a space realising exactly its combined changes.
The labels start at one. The marker construction establishes the
combination rule for the 32 properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample

/-- A certificate for a family of profiles closed under finite unions of
changes. The reference profile fails precisely the properties in `negative`.
The labels in `fixed` may not be changed by a generator. -/
@[expose] def UnionProfileFamily (n : ℕ)
    (P : (X : Type) → [TopologicalSpace X] → Fin n → Prop) (seed : List ℕ → Prop)
    (negative fixed : List ℕ) : Prop :=
  ∀ ts : List (List ℕ), (∀ t ∈ ts, seed t) → (∀ j ∈ fixed, ¬ ∃ t ∈ ts, j ∈ t) →
    ∃ (X : Type) (_ : TopologicalSpace X), ∀ i : Fin n,
      P X i ↔ if i.val + 1 ∈ negative then (∃ t ∈ ts, i.val + 1 ∈ t)
        else ¬ ∃ t ∈ ts, i.val + 1 ∈ t

namespace IndependentProjection

/-- The requirements on each summand, with labels starting at one. -/
@[expose] def seed (t : List ℕ) : Prop := Inputs (Generators.changes t)

private theorem assemble {ts : List (List ℕ)} (h : ∀ t ∈ ts, seed t) :
    Inputs (fun i ↦ ∃ t ∈ ts, Generators.changes t i) := by
  induction ts with
  | nil => simpa using Inputs.empty
  | cons t ts ih =>
    simp only [List.forall_mem_cons] at h
    simpa only [List.mem_cons, or_and_right, exists_or, exists_eq_left] using
      Inputs.union (p := Generators.changes t) h.1 (ih h.2)

/-- Combine any finite selection, followed by the Euler and fixed-point adjustments. -/
theorem realise : UnionProfileFamily 32 property seed [11, 14, 16, 18, 24] [11, 18, 24] := by
  intro ts h hf
  obtain ⟨X, tx, hx⟩ := (assemble h).realise (hf 11 (by simp)) (hf 18 (by simp)) (hf 24 (by simp))
  refine ⟨X, tx, fun i ↦ ?_⟩
  have hi : i ∈ ({10, 13, 15, 17, 23} : Finset (Fin 32)) ↔
      i.val + 1 ∈ [11, 14, 16, 18, 24] := by
    simp [Fin.ext_iff]
  simpa only [hi, Generators.changes] using hx i

end IndependentProjection
end TopologyByExample
