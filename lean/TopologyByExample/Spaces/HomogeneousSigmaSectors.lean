/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigma
public import Mathlib.Topology.Bases

/-!
# Countable subproducts of Σ-products

Varying a countable set of coordinates defines a copy of a power of
the factor, with a continuous retraction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} {b : A → X}

/-- Tuples supported on C. -/
def sector (b : A → X) (C : Set A) : Set (sigmaSet b) :=
  {x | ∀ i ∉ C, x.val i = b i}

theorem sector_mono {C D : Set A} (h : C ⊆ D) :
    sector b C ⊆ sector b D :=
  fun _ hx i hi ↦ hx i (fun h' ↦ hi (h h'))

/-- Projection onto any selection of coordinates. -/
def read (C : Set A) (x : sigmaSet b) (i : C) := x.val i

variable {C : Set A}

open Classical in
/-- Fill coordinates outside C with their base values. -/
def fill (b : A → X) (hc : C.Countable) (y : C → X) : sigmaSet b :=
  ⟨fun i ↦ if hi : i ∈ C then y ⟨i, hi⟩ else b i, modify (base b) hc
    fun _ hi ↦ dite_eq_right hi⟩

theorem fill_outside (hc : C.Countable) (y : C → X) {i : A} (hi : i ∉ C) :
    (fill b hc y).val i = b i := dite_eq_right hi

theorem fill_inside (hc : C.Countable) (y : C → X) {i : A} (hi : i ∈ C) :
    (fill b hc y).val i = y ⟨i, hi⟩ := dite_eq_left hi

theorem fill_mem (hc : C.Countable) (y : C → X) : fill b hc y ∈ sector b C :=
  fun _ hi ↦ fill_outside hc y hi

theorem read_fill (hc : C.Countable) (y : C → X) : read C (fill b hc y) = y :=
  funext fun i ↦ fill_inside hc y i.property

theorem fill_read (hc : C.Countable) {x : sigmaSet b} (hx : x ∈ sector b C) :
    fill b hc (read C x) = x := by
  refine Subtype.ext (funext fun i ↦ ?_)
  by_cases hi : i ∈ C
  · exact fill_inside hc _ hi
  exact (fill_outside hc _ hi).trans (hx i hi).symm

variable [TopologicalSpace X]

theorem continuous_read (C : Set A) : Continuous (read (b := b) C) :=
  continuous_pi fun i ↦ continuous_project i.val

theorem continuous_fill (b : A → X) (hc : C.Countable) : Continuous (fill b hc) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i ∈ C
  · exact (continuous_apply ⟨i, hi⟩).congr fun y ↦ (fill_inside hc y hi).symm
  exact continuous_const.congr fun y ↦ (fill_outside hc y hi).symm

theorem closed_sector [T1Space X] (b : A → X) (C : Set A) : IsClosed (sector b C) := by
  have he : sector b C = ⋂ i ∉ C, project i ⁻¹' {b i} := by
    ext x
    simp [sector, project]
  rw [he]
  exact isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_singleton.preimage (continuous_project _)

end TopologyByExample.HomogeneousSigma
