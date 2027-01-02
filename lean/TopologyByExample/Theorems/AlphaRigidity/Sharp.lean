/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Replica
public import TopologyByExample.Theorems.AlphaRigidity.First

/-!
# A first-gap retract of a second-gap compactum

Starting with the labelled first-gap construction, each nondecreasing
weight gives a rank-three compactum still having α₂ and failing α₁.
Bounded weights preserve the first gap, while unbounded weights give
the second. The projection is open, closed and finite-to-one. A section
preserves both nonempty Cantor–Bendixson derivatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Labelled

open CardinalCharacteristics Copies

/-- The first-gap family admits arbitrary finite replication. The
boundedness of the weight decides the gap for every nondecreasing weight. -/
theorem first_transition (h : pseudoIntersectionNumber = 𝔠) :
    ∃ A : Labelled, Space .half A.compactum ∧ ¬Space .one A.compactum ∧
      ∀ r : ℕ → ℕ, Monotone r →
        let B := (weighted r).replicate A
        Space .two B.compactum ∧ ¬Space .one B.compactum ∧
          (Space .half B.compactum ↔ BddAbove (range r)) := by
  obtain ⟨A, ha, hn⟩ := BranchPromises.exists_family h
  refine ⟨A, ha, hn, fun r hr ↦ ⟨?_, ?_, ?_⟩⟩
  · exact ((weighted r).unchanged A.data (by simp)).mpr (half_two ha)
  · exact fun h' ↦ hn ((weighted r).descend A.data h')
  change Space .half (OnePoint ((weighted r).expand A.data).Space) ↔ _
  rw [weighted_half A.data hr]
  exact ⟨fun h' ↦ (h'.resolve_left hn).1, fun hb ↦ .inr ⟨hb, ha⟩⟩

/-- A compactified labelled Ψ-space having α₁.₅ but not α₁ is a
closed retract of one having α₂ but not α₁.₅. Even an open finite-to-one
projection with a derivative-preserving section does not reflect α₁.₅. -/
theorem second_onto_first (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (A B : Labelled) (f : B.compactum → A.compactum) (i : A.compactum → B.compactum),
      (Space .half A.compactum ∧ ¬Space .one A.compactum) ∧
      (Space .two B.compactum ∧ ¬Space .half B.compactum) ∧
      Continuous f ∧ IsOpenMap f ∧ IsClosedMap f ∧ Surjective f ∧
      (∀ y, (f ⁻¹' {y}).Finite) ∧ IsClosedEmbedding i ∧ RightInverse i f ∧
      i '' cbDerivedSet univ = cbDerivedSet univ ∧
      i '' cbDerivedSetIter 2 univ = cbDerivedSetIter 2 univ := by
  obtain ⟨A, ha, hn, hw⟩ := first_transition h
  let q := weighted id
  obtain ⟨i, hi, hri, hd, hd'⟩ := q.section_over_derivative A
  obtain ⟨hb, _, hb'⟩ := hw id monotone_id
  have hu : ¬BddAbove (range (id : ℕ → ℕ)) := by
    rintro ⟨m, hm⟩
    exact Nat.not_succ_le_self m (hm (mem_range_self (m + 1)))
  exact ⟨A, q.replicate A, q.projection A.data, i, ⟨ha, hn⟩,
    ⟨hb, fun h' ↦ hu (hb'.mp h')⟩, q.continuous A.data, q.open_projection A.data,
    q.closed A.data, q.surjective A.data, q.finite_projection A.data, hi, hri, hd, hd'⟩

end TopologyByExample.Alpha.Labelled
