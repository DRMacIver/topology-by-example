/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaSectors

/-!
# Replacing a countable block of coordinates

The block can be read and continuously replaced, keeping the rest
of the tuple unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} {b : A → X} {C : Set A}

open Classical in
/-- Replace exactly the coordinates in C by the prescribed values. -/
def patch (hc : C.Countable) (x : sigmaSet b) (y : C → X) : sigmaSet b :=
  ⟨fun i ↦ if hi : i ∈ C then y ⟨i, hi⟩ else x.val i, modify x hc
    fun _ hi ↦ dite_eq_right hi⟩

theorem patch_outside (hc : C.Countable) (x : sigmaSet b) (y : C → X) {i : A} (hi : i ∉ C) :
    (patch hc x y).val i = x.val i := dite_eq_right hi

theorem patch_inside (hc : C.Countable) (x : sigmaSet b) (y : C → X) {i : A} (hi : i ∈ C) :
    (patch hc x y).val i = y ⟨i, hi⟩ := dite_eq_left hi

theorem read_patch (hc : C.Countable) (x : sigmaSet b) (y : C → X) :
    read C (patch hc x y) = y := funext fun i ↦ patch_inside _ _ _ i.property

theorem restore_patch (hc : C.Countable) (x : sigmaSet b) (y : C → X) :
    patch hc (patch hc x y) (read C x) = x := by
  refine Subtype.ext (funext fun i ↦ ?_)
  by_cases hi : i ∈ C
  · exact patch_inside hc _ _ hi
  exact (patch_outside hc _ _ hi).trans (patch_outside hc _ _ hi)

theorem continuous_patch [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
    (hc : C.Countable) {x : Y → sigmaSet b} {y : Y → C → X}
    (hx : Continuous x) (hy : Continuous y) :
    Continuous (fun p ↦ patch hc (x p) (y p)) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i ∈ C
  · exact ((continuous_apply (A := fun _ : C ↦ X) ⟨i, hi⟩).comp hy).congr
      fun p ↦ (patch_inside hc (x p) (y p) hi).symm
  exact ((continuous_project i).comp hx).congr fun p ↦
    (patch_outside hc (x p) (y p) hi).symm

end TopologyByExample.HomogeneousSigma
