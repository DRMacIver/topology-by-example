/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Steps

/-!
# An arm of a new tile

Connect a sequence of old tiles and place a new centre at the end. The arm
is an injective route with the other end free. Its filter at the new centre
depends only on the tail of the sequence of old tiles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Ports

variable {X Y : Type} {L : Set X} {P : Ports Y L} {b : Bool}

/-- A set of centres with its chosen traversal. -/
structure Part (P : Ports Y L) (b : Bool) where
  /-- The centres in this piece. -/
  set : Set X
  /-- The associated tile. -/
  tile : P.Tile b set

/-- An infinite string of tiles ending at a new centre. -/
structure Arm (P : Ports Y L) (b : Bool) (z : X) where
  /-- Successive pieces. -/
  piece : ℕ → P.Part b
  /-- Every pair is disjoint. -/
  apart : ∀ {n m}, n ≠ m → Disjoint (piece n).set (piece m).set
  /-- All centre sets avoid the new point. -/
  avoid : ∀ n, z ∉ (piece n).set

namespace Arm

variable {z : X} (A : P.Arm b z) (c : P.Links)

/-- Successive routes, including one connector each. -/
def steps (n : ℕ) : Route Y :=
  (A.piece n).tile.step (A.piece (n + 1)).tile c (A.apart (by omega))

theorem steps_region (n : ℕ) :
    (A.steps c n).track ⊆ P.region (A.piece n).set ∪ P.region (A.piece (n + 1)).set :=
  Tile.step_region _ _ _ _

theorem initial (n : ℕ) {y : Y}
    (hy : y ∈ (A.steps c n).track) (hw : y ∈ P.port (A.piece n).tile.source b) :
    y = (A.steps c n).first := Tile.step_initial _ _ _ _ hy hw

theorem consecutive (n : ℕ) : (A.steps c n).Joins (A.steps c (n + 1)) where
  eq := by simp [steps]
  common y hy hk := by
    rcases ((A.piece n).tile.step_inside (A.piece (n + 1)).tile c
      (A.apart (by omega))) hy with hu | hu
    · rcases A.steps_region c _ hk with hv | hv
      · exact (disjoint_left.mp (P.disjoint (A.apart (by omega))) hu hv).elim
      exact (disjoint_left.mp (P.disjoint (A.apart (by omega))) hu hv).elim
    rw [A.initial c _ hk hu]
    simp [steps]

theorem chained : Route.Chain (A.steps c) (P.centre z) where
  joins := A.consecutive c
  far n m h := by
    rw [disjoint_left]
    intro y hy hk
    rcases A.steps_region c _ hy with hu | hu <;> rcases A.steps_region c _ hk with hv | hv <;>
      exact disjoint_left.mp (P.disjoint (A.apart (by omega))) hu hv
  avoid n h := by
    rcases A.steps_region c n h with hy | hy <;>
      exact A.avoid _ (P.cell_of_region (P.owns _) hy)

/-- An entire arm, from the exposed port to the new centre. -/
def path : Route Y := Route.series (A.chained c)

@[simp] theorem first : (A.path c).first = P.mark (A.piece 0).tile.source b := by
  simp [path, steps]

@[simp] theorem last : (A.path c).last = P.centre z := by simp [path]

@[simp] theorem starts : (A.path c).fromFirst = P.inner (A.piece 0).tile.source b := by
  simp [path, steps]

theorem visits {y : Y} : y ∈ (A.path c).track ↔ y = P.centre z ∨ ∃ n, y ∈ (A.steps c n).track :=
  Route.series_track _

theorem support {y : Y} (hy : y ∈ (A.path c).track) :
    y = P.centre z ∨ ∃ n, y ∈ P.region (A.piece n).set := by
  rcases (A.visits c).mp hy with h | ⟨n, h⟩
  · exact Or.inl h
  rcases A.steps_region c n h with hu | hu <;> exact Or.inr ⟨_, hu⟩

theorem covers (n : ℕ) {x : X} (hx : x ∈ (A.piece n).set) :
    P.centre x ∈ (A.path c).track := by
  apply Route.piece_subset (A.chained c) n
  rw [steps, Tile.step_track]
  exact Or.inl ((A.piece n).tile.covers x hx)

theorem free {y : Y} (hy : y ∈ (A.path c).track) (hw : y ∈ P.port (A.piece 0).tile.source b) :
    y = (A.path c).first := by
  have hu := P.port_subset (A.piece 0).tile.source_mem b hw
  rcases (A.visits c).mp hy with rfl | ⟨n, hn⟩
  · exact (A.avoid 0 (P.cell_of_region (P.owns _) hu)).elim
  cases n with
  | zero =>
    rw [path, Route.series_first]
    exact A.initial c _ hn hw
  | succ n =>
    rcases A.steps_region c _ hn with hv | hv <;>
      exact (disjoint_left.mp (P.disjoint (A.apart (by omega))) hu hv).elim

theorem follows {G : Y → Filter Y} (hc : Compatible c G)
    (hf : ∀ n, (A.piece n).tile.path.Follows G) : (A.path c).Follows G := by
  refine Route.series_follows _ (fun n ↦ Tile.step_follows _ _ _ _ hc (hf n)) ?_
  intro n
  rw [steps, steps, Tile.step_to, Tile.step_from, Tile.step_last, sup_comm, hc.mark]

theorem shift (B : P.Arm b z) (i j : ℕ) (he : ∀ n, A.piece (i + n) = B.piece (j + n)) :
    (A.path c).toLast = (B.path c).toLast := by
  refine Route.series_shift _ _ i j fun n ↦ ?_
  rw [steps, steps, Tile.step_track, Tile.step_track, Nat.add_assoc, Nat.add_assoc j, he, he]

end Arm

end Ports

end TopologyByExample.HalfLineBridges
