/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAxes
public import TopologyByExample.Spaces.JonesGraphFibers
public import TopologyByExample.Spaces.JonesGraphCycleIndex

/-!
# The common horizontal and vertical calculus of itineraries

A cycle can be read in first coordinates or along the prescribed
vertical affine maps. For the bookkeeping in both cases only the
action, composition and inverse operations are needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.JonesGraph

noncomputable section

/-- Real transformations used along the edges and connectors of a cycle. -/
class Arrows (F : Type) where
  /-- Action on the line. -/
  run : F → ℝ → ℝ
  /-- Identity transformation. -/
  unit : F
  /-- Apply the first and then the second transformation. -/
  seq : F → F → F
  /-- The reversed transformation. -/
  rev : F → F
  unit_run : ∀ x, run unit x = x
  seq_run : ∀ f g x, run (seq f g) x = run g (run f x)
  left : ∀ f x, run (rev f) (run f x) = x
  right : ∀ f x, run f (run (rev f) x) = x

instance : Arrows AxisMap where
  run f := f
  unit := AxisMap.refl
  seq := AxisMap.trans
  rev := AxisMap.symm
  unit_run := AxisMap.refl_apply
  seq_run := AxisMap.trans_apply
  left := AxisMap.symm_apply_apply
  right := AxisMap.apply_symm_apply

instance : Arrows Rise where
  run f := f
  unit := Rise.refl
  seq := Rise.trans
  rev := Rise.symm
  unit_run := Rise.refl_apply
  seq_run := Rise.trans_apply
  left := Rise.symm_apply_apply
  right := Rise.apply_symm_apply

/-- First endpoint in the given orientation. -/
def entry {X : Type} (b : Bool) (x y : X) : X := if b then x else y

/-- Second endpoint in the given orientation. -/
def exit {X : Type} (b : Bool) (x y : X) : X := if b then y else x

theorem entry_exit {X : Type} (b : Bool) (x y : X) :
    entry b (entry b x y) (exit b x y) = x := by cases b <;> rfl

theorem exit_entry {X : Type} (b : Bool) (x y : X) :
    exit b (entry b x y) (exit b x y) = y := by cases b <;> rfl

namespace Arrows

variable {F : Type} [Arrows F]

theorem injective (f : F) : Injective (run f) := LeftInverse.injective (left f)

/-- Use a transformation in the prescribed direction. -/
def travel (b : Bool) (f : F) := if b then f else rev f

theorem travel_iff (b : Bool) (f : F) (x y : ℝ) :
    run (travel b f) x = y ↔ run f (entry b x y) = exit b x y := by
  cases b
  · change run (rev f) x = y ↔ run f y = x
    rw [← (injective f).eq_iff, right, eq_comm]
  rfl

end Arrows

end

end TopologyByExample.JonesGraph
