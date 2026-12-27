/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsBlocks
public import TopologyByExample.Spaces.DiamondRowsCodes

/-!
# Rules for adjoining blocks at guessed stages

At a stage guessing tuples we add their limits and impose the new
test if compatible with all previous ones. At a support request we
seek a single admissible row containing the prescribed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DiamondRows

open Tsaban

/-- A sample from the guessed family, together with limits in the proposed block.
The test consists of exactly the tuples in the sequence. -/
def Sample (D : Schedule) (S : Slots) (d : Ω → Block) (a : Ω) (u : ℕ → Cantor)
    (T : Test) : Prop :=
  (D.guess a).1 = T.m ∧ T.family ⊆ D.tuples a T.m ∧
  ∃ v : ℕ → Fin T.m → Ω, Function.Injective v ∧ range v = T.family ∧
    ∀ i, Tendsto (fun n ↦ S.x d (v n i)) atTop (𝓝 (u i))

/-- An admissible sample takes priority. For tag zero there are no such samples.
Then the row in position zero must contain the guessed support whenever possible. -/
structure Legal (D : Schedule) (S : Slots) (d : Ω → Block) (a : Ω) (z : Block) : Prop where
  /-- All old tests are preserved. -/
  ok : Admits D d a z.row
  /-- Any new test comes from a convergent sample. -/
  valid : ∀ T, z.test = some T → Sample D S d a z.row T
  /-- Take a sample whenever possible. -/
  active : ∀ u T, Admits D d a u → Sample D S d a u T → ∃ P, z.test = some P
  /-- Carry out possible requests for prescribed supports. -/
  prescribe : (D.guess a).1 = 0 →
    (∃ u, Admits D d a u ∧ (D.guess a).2 ⊆ support (u 0)) →
    (D.guess a).2 ⊆ support (z.row 0)

variable {D : Schedule} {S : Slots} {d : Ω → Block} {a : Ω}

/-- A sample uses only earlier labels. -/
theorem Sample.below {T : Test} {u : ℕ → Cantor} (h : Sample D S d a u T) :
    T.Below a := fun _ ht ↦ (h.2.1 ht).1

/-- A legal next stage exists as soon as the old tests are satisfied. -/
theorem exists_legal (D : Schedule) (S : Slots)
    (hp : ∀ b < a, ∀ T, (d b).test = some T → T.Below b ∧ T.Full (window d b a \ D.exempt b)) :
    ∃ z, Legal D S d a z := by
  by_cases h : ∃ u T, Admits D d a u ∧ Sample D S d a u T
  · obtain ⟨u, T, hu, ht⟩ := h
    refine ⟨⟨u, some T⟩, hu, ?_, fun _ _ _ _ ↦ ⟨T, rfl⟩, ?_⟩
    · rintro P he
      rw [← Option.some.inj he]
      exact ht
    intro he
    exact (T.pos.ne (he.symm.trans ht.1)).elim
  have hn (u T) (hu : Admits D d a u) (ht : Sample D S d a u T) : False :=
    h ⟨u, T, hu, ht⟩
  by_cases hs : ∃ u, Admits D d a u ∧ (D.guess a).2 ⊆ support (u 0)
  · obtain ⟨u, hu, hv⟩ := hs
    exact ⟨⟨u, none⟩, hu, fun _ he ↦ (by cases he), fun _ _ h₁ h₂ ↦ (hn _ _ h₁ h₂).elim,
      fun _ _ ↦ hv⟩
  obtain ⟨u, hu, -⟩ := admits_of_avoids hp (empty_subset _) (fun _ _ _ _ ↦ Test.avoids_empty _)
  exact ⟨⟨u, none⟩, hu, fun _ he ↦ (by cases he), fun _ _ h₁ h₂ ↦ (hn _ _ h₁ h₂).elim,
    fun _ h ↦ (hs h).elim⟩

end TopologyByExample.DiamondRows
