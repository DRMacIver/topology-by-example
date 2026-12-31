/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Arms

/-!
# Two arms meeting at a centre

Reverse the right arm and concatenate. A choice of outer ports remains free,
so the result is again a tile.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Ports

variable {X Y : Type} {L : Set X} {P : Ports Y L} {b : Bool}

variable {z : X} {S : Set X}

/-- Two arms accounting for every centre of the new tile except the new one. -/
structure Pair (P : Ports Y L) (z : X) (S : Set X) where
  /-- Left arm, directed inwards. -/
  left : P.Arm false z
  /-- Right arm, directed inwards. -/
  right : P.Arm true z
  /-- Old pieces on different sides are disjoint. -/
  apart : ∀ n m, Disjoint (left.piece n).set (right.piece m).set
  /-- These are exactly the centres to include. -/
  all : ∀ x, x ∈ S ↔ x = z ∨ (∃ n, x ∈ (left.piece n).set) ∨ (∃ n, x ∈ (right.piece n).set)

namespace Pair

variable (A : P.Pair z S) (c : P.Links)

theorem meet {y : Y} (hy : y ∈ (A.left.path c).track) (hv : y ∈ (A.right.path c).track) :
    y = P.centre z := by
  rcases A.left.support c hy with rfl | ⟨n, hu⟩
  · rfl
  rcases A.right.support c hv with rfl | ⟨m, hw⟩
  · rfl
  exact (disjoint_left.mp (P.disjoint (A.apart n m)) hu hw).elim

theorem joins : (A.left.path c).Joins (A.right.path c).back where
  eq := by simp
  common y hy hv := by
    rw [Route.back_track] at hv
    rw [Arm.last]
    exact A.meet c hy hv

theorem support :
    (Route.cat (A.joins c)).track ⊆ P.region S := by
  rw [Route.cat_track, Route.back_track]
  have hc : P.centre z ∈ P.region S :=
    P.cell_subset ((A.all z).mpr (.inl rfl)) (P.owns z)
  rintro y (hy | hy)
  · rcases A.left.support c hy with rfl | ⟨n, hu⟩
    · exact hc
    exact P.monotone (fun x hx ↦ (A.all x).mpr (.inr (.inl ⟨n, hx⟩))) hu
  rcases A.right.support c hy with rfl | ⟨n, hu⟩
  · exact hc
  exact P.monotone (fun x hx ↦ (A.all x).mpr (.inr (.inr ⟨n, hx⟩))) hu

theorem covers {x : X} (hx : x ∈ S) :
    P.centre x ∈ (Route.cat (A.joins c)).track := by
  rw [Route.cat_track, Route.back_track]
  rcases (A.all x).mp hx with rfl | ⟨n, h⟩ | ⟨n, h⟩
  · exact Or.inl ((A.left.visits c).mpr (.inl rfl))
  · exact Or.inl (A.left.covers c n h)
  exact Or.inr (A.right.covers c n h)

theorem initial {y : Y} (hy : y ∈ (Route.cat (A.joins c)).track)
    (hw : y ∈ P.port (A.left.piece 0).tile.source false) :
    y = (Route.cat (A.joins c)).first := by
  rw [Route.cat_track, Route.back_track] at hy
  rw [Route.cat_first]
  rcases hy with hv | hv
  · exact A.left.free c hv hw
  have hu := P.port_subset (A.left.piece 0).tile.source_mem false hw
  rcases A.right.support c hv with rfl | ⟨n, h⟩
  · exact (A.left.avoid 0 (P.cell_of_region (P.owns _) hu)).elim
  exact (disjoint_left.mp (P.disjoint (A.apart 0 n)) hu h).elim

theorem final {y : Y} (hy : y ∈ (Route.cat (A.joins c)).track)
    (hw : y ∈ P.port (A.right.piece 0).tile.source true) :
    y = (Route.cat (A.joins c)).last := by
  rw [Route.cat_track, Route.back_track] at hy
  rw [Route.cat_last, Route.back_last]
  rcases hy with hv | hv
  · have hu := P.port_subset (A.right.piece 0).tile.source_mem true hw
    rcases A.left.support c hv with rfl | ⟨n, h⟩
    · exact (A.right.avoid 0 (P.cell_of_region (P.owns _) hu)).elim
    exact (disjoint_left.mp (P.disjoint (A.apart n 0)) h hu).elim
  exact A.right.free c hv hw

/-- Assemble a complete tile by traversing the second arm backwards. -/
def tile : P.Tile false S where
  path := Route.cat (A.joins c)
  source := (A.left.piece 0).tile.source
  target := (A.right.piece 0).tile.source
  source_mem := (A.all _).mpr (.inr (.inl ⟨_, (A.left.piece 0).tile.source_mem⟩))
  target_mem := (A.all _).mpr (.inr (.inr ⟨_, (A.right.piece 0).tile.source_mem⟩))
  support := A.support c
  covers _ h := A.covers c h
  first := by simp
  last := by simp
  initial _ := A.initial c
  final _ := A.final c
  starts := by simp
  ends := by simp

theorem middle : (A.tile c).path.run (1 / 2) = P.centre z :=
  (Route.cat_middle (A.joins c)).trans (A.left.last c)

theorem middle_filter :
    map (A.tile c).path.run (𝓝 (1 / 2)) =
      (A.left.path c).toLast ⊔ (A.right.path c).toLast := by
  unfold tile
  simp only [Route.cat_filter, Route.back_fromFirst]

theorem follows {G : Y → Filter Y} (hc : Compatible c G)
    (hl : ∀ n, (A.left.piece n).tile.path.Follows G)
    (hr : ∀ n, (A.right.piece n).tile.path.Follows G)
    (hm : map (A.tile c).path.run (𝓝 (1 / 2)) = G (P.centre z)) : (A.tile c).path.Follows G := by
  refine Route.cat_follows (A.joins c) (A.left.follows c hc hl)
    (A.right.follows c hc hr).back ?_
  rwa [Route.back_fromFirst, Arm.last, ← A.middle_filter c]

end Pair

end Ports

end TopologyByExample.HalfLineBridges
