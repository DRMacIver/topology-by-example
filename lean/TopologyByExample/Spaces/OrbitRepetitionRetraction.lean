/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionProjections

/-!
# A countable product as a retract

Taking an arbitrary sequence on the even indices and a prescribed
repeating sequence on the odd indices exhibits the entire power as a retract.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X]

/-- Keep x on the odd coordinates and put y on the even coordinates. -/
def interleave (x : Space X) (y : ℕ → X) : Space X :=
  ⟨fun i ↦ if i % 2 = 0 then y (i / 2) else x.val (i / 2), by
    intro q
    have hi : Function.Injective fun n : ℕ ↦ 2 * n + 1 := by
      intro _ _ h
      dsimp at h
      omega
    apply ((x.property q).image hi.injOn).mono
    rintro _ ⟨n, hn, rfl⟩
    simp only [mem_ofPred_eq, show (2 * n + 1) % 2 ≠ 0 by omega, ite_false,
      show (2 * n + 1) / 2 = n by omega]
    exact hn⟩

/-- Project to the even coordinates. -/
def even (x : Space X) : ℕ → X := fun i ↦ x.val (2 * i)

theorem continuous_even : Continuous (even (X := X)) :=
  continuous_pi fun i ↦ continuous_project (2 * i)

theorem continuous_interleave (x : Space X) : Continuous (interleave x) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i % 2 = 0
  · simp only [ite_eq_left hi]
    exact continuous_apply _
  simp only [ite_eq_right hi]
  exact continuous_const

theorem even_interleave (x : Space X) (y : ℕ → X) : even (interleave x y) = y := by
  funext i
  simp [even, interleave]

/-- A split continuous injection of the entire countable power. -/
theorem embedding_interleave (x : Space X) : IsEmbedding (interleave x) :=
  Function.LeftInverse.isEmbedding (even_interleave x) continuous_even (continuous_interleave x)

/-- The repetition space contains a retract homeomorphic to the full power. -/
theorem retract [Nonempty (Space X)] :
    ∃ f : (ℕ → X) → Space X, ∃ g : Space X → ℕ → X,
      IsEmbedding f ∧ Continuous g ∧ Function.LeftInverse g f := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact ⟨interleave x, even, embedding_interleave x, continuous_even, even_interleave x⟩

end TopologyByExample.OrbitRepetition
