/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Cylinders and delayed histories in a product game

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.WideDiscrete

namespace Turns

variable {I : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- An input to the response strategy. -/
abbrev Move (X : Type*) := X × Set X

/-- Fix a cylinder inside every legal move. -/
structure Boxes (Y : I → Type*) [∀ i, TopologicalSpace (Y i)] where
  /-- The finite set of coordinates used by a move. -/
  used : Move (∀ i, Y i) → Finset I
  /-- The rectangle is defined by neighbourhoods at each coordinate. -/
  side : Move (∀ i, Y i) → ∀ i, Set (Y i)
  mem : ∀ p, p.2 ∈ 𝓝 p.1 → ∀ i, side p i ∈ 𝓝 (p.1 i)
  free : ∀ p i, i ∉ used p → side p i = univ
  fits : ∀ p, p.2 ∈ 𝓝 p.1 → ∀ y : ∀ i, Y i, (∀ i, y i ∈ side p i) → y ∈ p.2

theorem boxes (Y : I → Type*) [∀ i, TopologicalSpace (Y i)] : Nonempty (Boxes Y) := by
  classical
  have h (p : Move (∀ i, Y i)) : ∃ (F : Finset I) (U : ∀ i, Set (Y i)),
      (∀ i, i ∉ F → U i = univ) ∧ (p.2 ∈ 𝓝 p.1 → (∀ i, U i ∈ 𝓝 (p.1 i)) ∧
        ∀ y : ∀ i, Y i, (∀ i, y i ∈ U i) → y ∈ p.2) := by
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨F, A, ha, hs⟩ := isOpen_pi_iff.mp isOpen_interior p.1
        (mem_interior_iff_mem_nhds.mpr hp)
      refine ⟨F, fun i ↦ if i ∈ F then A i else univ, fun i hi ↦ ite_eq_right hi,
        fun _ ↦ ⟨?_, fun y hy ↦ interior_subset (hs ?_)⟩⟩
      · intro i
        dsimp only
        split_ifs with hi
        · exact (ha i hi).1.mem_nhds (ha i hi).2
        exact univ_mem
      · intro i hi
        change i ∈ F at hi
        simpa only [ite_eq_left hi] using hy i
    exact ⟨∅, fun _ ↦ univ, fun _ _ ↦ rfl, fun h ↦ (hp h).elim⟩
  choose F U hU hf using h
  exact ⟨F, U, fun p hp ↦ (hf p hp).1, hU, fun p hp ↦ (hf p hp).2⟩

/-- Extend a finite history by continuing with the current move. -/
def read {A : Type*} {n : ℕ} (t : Fin n → A) (p : A) (m : ℕ) :=
  if hm : m < n then t ⟨m, hm⟩ else p

@[simp] theorem read_now {A : Type*} {n : ℕ} (t : Fin n → A) (p : A) :
    read t p n = p := by simp [read]

theorem read_play {A : Type*} (p : ℕ → A) {n j : ℕ} (h : j ≤ n) :
    read (past p n) (p n) j = p j := by
  rcases h.eq_or_lt with he | hl
  · subst j
    exact read_now _ _
  simp only [read, dite_eq_left hl, past]

/-- The coordinate move, including the unrestricted side when inactive. -/
def Boxes.turn (B : Boxes Y) (i : I) (p : Move (∀ j, Y j)) : Move (Y i) :=
  (p.1 i, B.side p i)

end Turns

end TopologyByExample.WideDiscrete
