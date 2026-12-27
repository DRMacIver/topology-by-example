/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsHFC

/-!
# Closures of countable sets of rows

An uncountable set has a point with a one in any prescribed column
apart from a countable exceptional set. Countable sets and their closures
are supported on countably many columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.DiamondRows

open Tsaban

namespace Construction

variable (C : Construction)

/-- Each point of the row space has countable support. -/
theorem small_row (x : C.Space) : (support x.val).Countable := by
  obtain ⟨i, hi⟩ := x.property
  rw [← hi]
  exact C.toRun.small i

/-- All but countably many columns take both values on each uncountable
set of rows. -/
theorem missing {A : Set C.Space} (ha : ¬ A.Countable) (b : Bool) :
    {i : Ω | ∀ y ∈ A, y.val i ≠ b}.Countable := by
  have hu : ¬ (Subtype.val '' A).Countable :=
    fun h ↦ ha ((h.preimage Subtype.val_injective).mono (subset_preimage_image _ _))
  refine (C.simultaneous.missing (A := Subtype.val '' A)
    (image_subset_iff.mpr fun x _ ↦ x.property) hu b).mono ?_
  rintro i hi _ ⟨y, hy, rfl⟩
  exact hi y hy

/-- The closure of a countable subset of the row space is countable. -/
theorem countable_closure {A : Set C.Space} (ha : A.Countable) :
    (closure A).Countable := by
  by_contra hn
  have hc := ha.biUnion fun x _ ↦ C.small_row x
  have h := hc.union (C.missing hn true)
  refine not_countable_univ (h.mono fun i _ ↦ ?_)
  refine or_iff_not_imp_left.mpr fun hi y hy he ↦ ?_
  have hc : Continuous (fun x : C.Space ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  have ho : IsOpen {x : C.Space | x.val i = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage hc
  obtain ⟨x, hx, ha⟩ := mem_closure_iff.mp hy _ ho he
  exact hi (mem_biUnion ha hx)

/-- Finite powers retain countable closures of countable subsets. -/
theorem finite_closure {J : Type} [Finite J] {A : Set (J → C.Space)} (ha : A.Countable) :
    (closure A).Countable := by
  let D := fun j : J ↦ closure ((fun x : J → C.Space ↦ x j) '' A)
  have hd (j : J) : (D j).Countable := C.countable_closure (ha.image _)
  have (j : J) : Countable (D j) := (hd j).to_subtype
  let f (x : ∀ j, D j) (j) := (x j).val
  refine (countable_range f).mono ?_
  intro x hx
  have hm (j) : x j ∈ D j := image_closure_subset_closure_image
    (continuous_apply j) (mem_image_of_mem _ hx)
  exact ⟨fun j ↦ ⟨x j, hm j⟩, rfl⟩

end Construction

end TopologyByExample.DiamondRows
