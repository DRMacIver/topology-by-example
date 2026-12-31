/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Corner

/-!
# The octagonal link

Crossing one seam changes the type of the right page while keeping
the left one fixed. Crossing the next changes the type of the left page
while keeping the right one fixed. Each of the eight sectors occurs once
before the cycle closes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Octagon

open Bridge Pages

/-- Sweep from the left face to the right face when the types agree. -/
def direction (l : Label) : Bool := l.1.1 != l.2

/-- Alternate the two kinds of adjacency. -/
def advance (l : Label) : Label :=
  if direction l then (fromRight (neighbour l) (!l.1.1), l.2) else (l.1, !l.2)

/-- Position around the octagonal link. -/
def ordinal : Label → Fin 8
  | ((false, false), false) => 0
  | ((false, false), true) => 1
  | ((true, true), true) => 2
  | ((true, true), false) => 3
  | ((false, true), false) => 4
  | ((false, true), true) => 5
  | ((true, false), true) => 6
  | ((true, false), false) => 7

/-- Cyclic numbering of the sectors. -/
def cycle : Numbering Label where
  count := 8
  pos := by decide
  index := Equiv.ofBijective ordinal (by unfold Bijective Injective Surjective; decide)
  next := advance
  step := by decide

theorem advance_left (l : Label) (hd : direction l = false) : l.1 = (advance l).1 := by
  revert l
  decide

theorem advance_right (l : Label) (hd : direction l = true) :
    neighbour l = neighbour (advance l) := by
  revert l
  decide

theorem unique_left (l m : Label) (hl : direction l = false) (hm : direction m = false)
    (h : neighbour l = neighbour m) : l = m := by
  revert l m
  decide

theorem unique_right (l m : Label) (hl : direction l = true) (hm : direction m = true)
    (h : l.1 = m.1) : l = m := by
  revert l m
  decide

theorem sectors : Square cycle direction point := by
  refine ⟨point_cont, point_onto, ?_, by decide, ?_, ?_, point_coords, ?_, ?_⟩
  · intro l m y
    rw [point_zero, point_zero, collar_zero, collar_zero]
  · intro l t y hd
    rw [point, point, collar_zero, collar_zero]
    exact congrArg (fun i ↦ Hub.leg inner outer i (t, y.1, face id y.2)) (advance_left l hd)
  · intro l u y hd
    rw [point_zero, point_zero]
    exact congrArg (fun j ↦ left (y.1, collar Prod.fst j (u, y.2))) (advance_right l hd)
  · intro l m t u y z ht hu he
    exact Prod.ext (point_left ht he).1 (point_right hu he).1
  intro l m t u y ht hu hl hm hl' hm' he
  by_cases hz : t = 0
  · have hn : u ≠ 0 := fun e ↦ Bool.false_ne_true ((hl hz).symm.trans (hl' e))
    exact unique_left _ _ (hl hz) (hm hz) ((point_right hu he).2 hn)
  have hi := (point_left ht he).2 hz
  by_cases hn : u = 0
  · exact unique_right _ _ (hl' hn) (hm' hn) hi
  exact Prod.ext hi (congrArg Prod.fst ((point_right hu he).2 hn))

theorem corner_chart (x y : Surface) : Chart 6 (Hub.base inner outer (x, face Prod.fst y)) := by
  let l : Label := ((false, false), false)
  have hc := sectors.chart l 0 0 (x, y) (by norm_num)
    (Chart.product (Surface.chart _) (Surface.chart _))
  rw [point_zero, collar_zero] at hc
  exact hc

end TopologyByExample.CWOctagon.Octagon
