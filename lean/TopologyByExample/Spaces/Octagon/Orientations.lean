/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.PageRelations
import TopologyByExample.Spaces.Octagon.HubNaturality

/-!
# Oriented doubles

Give the two pages opposite boundary orientations. Their difference
lifts uniquely to a generator of the double in degree three. Its image
in the book has exactly the corresponding two nonzero boundary
coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Prod.instModule

open Bridge Pages

namespace Double

theorem exists_orientation :
    ∃ z, connecting (id : Bool → Bool) 2 z =
      twoH (fun _ ↦ Surface) 2 (Surface.orientation, -Surface.orientation) := by
  rw [connecting, exact_source]
  have : Subsingleton (H (Σ i : Bool, Core (id i)) 2) := cores_vanish 0
  refine ⟨?_, Subsingleton.elim _ _⟩
  rw [enter, two_collect, walls, walls, hmap_id, hmap_id, add_neg_cancel]

/-- The orientation determined by the first page. -/
def orientation : H Double 3 := Classical.choose exists_orientation

theorem connecting_orientation :
    connecting (id : Bool → Bool) 2 orientation =
      twoH (fun _ ↦ Surface) 2 (Surface.orientation, -Surface.orientation) :=
  Classical.choose_spec exists_orientation

theorem connecting_multiple (m : ℤ) :
    connecting (id : Bool → Bool) 2 (m • orientation) =
      twoH (fun _ ↦ Surface) 2 (m • Surface.orientation, -(m • Surface.orientation)) := by
  rw [map_zsmul, connecting_orientation, ← map_zsmul]
  exact congrArg (twoH (fun _ ↦ Surface) 2) (Prod.ext rfl (zsmul_neg _ _))

theorem orientation_generator : Generator orientation := by
  constructor
  · intro m n he
    have h := congrArg (connecting (id : Bool → Bool) 2) he
    rw [connecting_multiple, connecting_multiple] at h
    exact Surface.orientation_generator.1
      (congrArg Prod.fst ((twoH (fun _ ↦ Surface) 2).injective h))
  intro z
  obtain ⟨⟨x, y⟩, he⟩ := (twoH (fun _ ↦ Surface) 2).surjective (connecting id 2 z)
  have hl := (delta_zero (enter Bool) (exitMap id) 2 z).1
  rw [← he, enter, two_collect, walls, walls, hmap_id, hmap_id] at hl
  obtain rfl : y = -x := eq_neg_of_add_eq_zero_right hl
  obtain ⟨m, rfl⟩ := Surface.orientation_generator.2 x
  exact ⟨m, connecting_injective 1 ((connecting_multiple m).trans he)⟩

theorem free (n : ℕ) : Module.Free ℤ (H Double n) := by
  match n with
  | 0 => exact free_zero _
  | 1 => have := vanish_one; infer_instance
  | 2 => have := vanish_two; infer_instance
  | 3 => exact orientation_generator.free
  | n + 4 => have := vanish n; infer_instance

end Double

namespace Book

/-- The generator of each adjacent pair of pages viewed inside the book. -/
def cycle (i : Side) : H Book 3 := hmap (side i) 3 Double.orientation

/-- Boundary class on one chosen page. -/
def mark (i : Side) : H (Σ _ : Side, Surface) 2 :=
  hmap (summand (fun _ ↦ Surface) i) 2 Surface.orientation

theorem connecting_cycle (i : Side) :
    connecting Prod.fst 2 (cycle i) = mark (adjacent i false) - mark (adjacent i true) := by
  let k := collect fun b ↦ summand (fun _ : Side ↦ Surface) (adjacent i b)
  have he : hmap k 2 (connecting (id : Bool → Bool) 2 Double.orientation) =
      connecting Prod.fst 2 (cycle i) :=
    Hub.delta_reindex (walls Side) (fun j ↦ attaching j.1) (adjacent i) 2 Double.orientation
  rw [← he, Double.connecting_orientation]
  unfold k
  rw [two_collect, map_neg, ← sub_eq_add_neg]
  rfl

theorem cycle_relation :
    cycle (true, true) = cycle (false, false) + cycle (false, true) - cycle (true, false) := by
  apply connecting_injective 1
  rw [map_sub, map_add, connecting_cycle, connecting_cycle, connecting_cycle, connecting_cycle]
  change mark (false, true) - mark (true, false) =
    (mark (false, false) - mark (true, false)) + (mark (false, true) - mark (true, true)) -
      (mark (false, false) - mark (true, true))
  abel

end Book

end TopologyByExample.CWOctagon
