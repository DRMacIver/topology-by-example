/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalNull.Cutoff
public import TopologyByExample.Forcing.Cichon.Diagram.Clopens

/-!
# Paying for all tree complements with one sequence of clopens

The first hit in the sequence of approximations is always a hit in the
corresponding increment. The budget at slot (k,j+1) is guaranteed by
the cutoff at slot (k,j).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open Preparation Preparation.Random MeasureTheory Cichon Point

/-- The increasing open union sampled at the chosen level. -/
def sample (z : ℕ → ℕ) (k j : ℕ) : ClopenPiece := window z (rankAt k) (cutoff z k j)

/-- The first approximation, followed by the successive gains. -/
def increment (z : ℕ → ℕ) (k : ℕ) : ℕ → Set Bits
  | 0 => (region (sample z k 0))ᶜ
  | j + 1 => (region (sample z k (j + 1)))ᶜ \ (region (sample z k j))ᶜ

/-- The first available code for C at slot n. -/
def findPiece (n : ℕ) (C : Set Bits) : ℕ := first fun i => region (piece n i).val = C

/-- The clopen limsup code of the tested tree sequence. -/
def backward (z : ℕ → ℕ) (n : ℕ) : ℕ :=
  findPiece n (increment z n.unpair.1 n.unpair.2)

variable {z : ℕ → ℕ} {x : Bits}

theorem Valid.piece_eq (h : Valid z) (k j : ℕ) :
    region (piece (Nat.pair k j) (backward z (Nat.pair k j))).val = increment z k j := by
  simp only [backward, Nat.unpair_pair, findPiece]
  apply first_spec (p := fun i => region (piece (Nat.pair k j) i).val = increment z k j)
  apply exists_piece
  · cases j with
    | zero => exact (region_clopen _).compl
    | succ j => exact (region_clopen _).compl.diff (region_clopen _).compl
  · cases j with
    | zero => exact (h k).2 _
    | succ j => exact h.difference _ _ _

theorem Valid.hit (h : Valid z) (k : ℕ) (hx : ∃ n, x ∈ uncovered z k n) :
    ∃ j, x ∈ increment z k j := by
  classical
  obtain ⟨n, hn⟩ := hx
  have he : ∃ j, x ∈ (region (sample z k j))ᶜ :=
    ⟨n, (h k).1 (h.close k n).1 hn⟩
  refine ⟨Nat.find he, ?_⟩
  have hj := Nat.find_spec he
  generalize hm : Nat.find he = j at hj ⊢
  cases j with
  | zero => exact hj
  | succ j => exact ⟨hj, Nat.find_min he (show j < Nat.find he by omega)⟩

theorem Valid.visits (h : Valid z) (hx : ∀ k, ∃ n, x ∈ uncovered z k n) :
    Visits (backward z) x := by
  intro k
  obtain ⟨j, hj⟩ := h.hit k (hx k)
  exact ⟨_, Nat.left_le_pair k j, by rw [h.piece_eq]; exact hj⟩

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem readable_sample (z : RealName B) (k j : ℕ) :
    Readable fun w => sample (real w z) k j :=
  (readable_cutoff z k j).bind (fun m w => window (real w z) (rankAt k) m)
    (readable_window z (rankAt k))

theorem readable_backward (z : RealName B) (n : ℕ) :
    Readable fun w => backward (real w z) n := by
  let k := n.unpair.1
  unfold backward
  cases n.unpair.2 with
  | zero => exact (readable_sample z k 0).map fun C => findPiece n (region C)ᶜ
  | succ j =>
    refine (readable_sample z k (j + 1)).bind
      (fun C w => findPiece n ((region C)ᶜ \ (region (sample (real w z) k j))ᶜ)) ?_
    intro C
    exact (readable_sample z k j).map fun D => findPiece n ((region C)ᶜ \ (region D)ᶜ)

end TopologyByExample.Forcing.Reflection.NullTrees
