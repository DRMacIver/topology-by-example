/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Finset.Basic
public import Mathlib.Order.Basic

/-!
# Beat points of finite posets

A point `x` of a partial order is a *down beat point* if the points strictly below `x` have a
greatest element, and an *up beat point* if the points strictly above `x` have a least element.
Removing a beat point from a finite space does not change its homotopy type, and a finite space
without beat points is a *minimal finite space* (or *core*), in the terminology of Stong.

Besides the absolute notions on a partial order, this file defines the same notions relative to
a finset `s` of an ambient partial order, which is the form used by dismantling certificates:
`IsBeatPointIn s x` says that `x ∈ s` is a beat point of the subposet `s`.

## Main definitions

* `TopologyByExample.FinitePoset.IsDownBeatPoint`, `IsUpBeatPoint`, `IsBeatPoint`.
* `TopologyByExample.FinitePoset.IsDownBeatPointIn`, `IsUpBeatPointIn`, `IsBeatPointIn`: the
  relative notions for a finset of an ambient partial order.
* `TopologyByExample.FinitePoset.HasNoBeatPointIn`: the finset is beat-point free.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

variable {α : Type*} [PartialOrder α]

/-- `x` is a down beat point: the points strictly below `x` have a greatest element `y`. -/
def IsDownBeatPoint (x : α) : Prop :=
  ∃ y, y < x ∧ ∀ z, z < x → z ≤ y

/-- `x` is an up beat point: the points strictly above `x` have a least element `y`. -/
def IsUpBeatPoint (x : α) : Prop :=
  ∃ y, x < y ∧ ∀ z, x < z → y ≤ z

/-- `x` is a beat point: a down beat point or an up beat point. -/
def IsBeatPoint (x : α) : Prop :=
  IsDownBeatPoint x ∨ IsUpBeatPoint x

/-- `x ∈ s` is a down beat point of the subposet `s`. -/
def IsDownBeatPointIn (s : Finset α) (x : α) : Prop :=
  x ∈ s ∧ ∃ y ∈ s, y < x ∧ ∀ z ∈ s, z < x → z ≤ y

/-- `x ∈ s` is an up beat point of the subposet `s`. -/
def IsUpBeatPointIn (s : Finset α) (x : α) : Prop :=
  x ∈ s ∧ ∃ y ∈ s, x < y ∧ ∀ z ∈ s, x < z → y ≤ z

/-- `x ∈ s` is a beat point of the subposet `s`. -/
def IsBeatPointIn (s : Finset α) (x : α) : Prop :=
  IsDownBeatPointIn s x ∨ IsUpBeatPointIn s x

/-- The subposet `s` has no beat points. -/
def HasNoBeatPointIn (s : Finset α) : Prop :=
  ∀ x ∈ s, ¬ IsBeatPointIn s x

section Decidable

variable [DecidableEq α] [DecidableLE α] [DecidableLT α]

instance (s : Finset α) (x : α) : Decidable (IsDownBeatPointIn s x) := by
  unfold IsDownBeatPointIn
  infer_instance

instance (s : Finset α) (x : α) : Decidable (IsUpBeatPointIn s x) := by
  unfold IsUpBeatPointIn
  infer_instance

instance (s : Finset α) (x : α) : Decidable (IsBeatPointIn s x) := by
  unfold IsBeatPointIn
  infer_instance

instance (s : Finset α) : Decidable (HasNoBeatPointIn s) := by
  unfold HasNoBeatPointIn
  infer_instance

variable [Fintype α]

instance (x : α) : Decidable (IsDownBeatPoint x) := by
  unfold IsDownBeatPoint
  infer_instance

instance (x : α) : Decidable (IsUpBeatPoint x) := by
  unfold IsUpBeatPoint
  infer_instance

instance (x : α) : Decidable (IsBeatPoint x) := by
  unfold IsBeatPoint
  infer_instance

end Decidable

/-- On the whole type, the relative and absolute notions of down beat point agree. -/
theorem isDownBeatPointIn_univ_iff [Fintype α] (x : α) :
    IsDownBeatPointIn Finset.univ x ↔ IsDownBeatPoint x := by
  simp [IsDownBeatPointIn, IsDownBeatPoint]

/-- On the whole type, the relative and absolute notions of up beat point agree. -/
theorem isUpBeatPointIn_univ_iff [Fintype α] (x : α) :
    IsUpBeatPointIn Finset.univ x ↔ IsUpBeatPoint x := by
  simp [IsUpBeatPointIn, IsUpBeatPoint]

/-- On the whole type, the relative and absolute notions of beat point agree. -/
theorem isBeatPointIn_univ_iff [Fintype α] (x : α) :
    IsBeatPointIn Finset.univ x ↔ IsBeatPoint x := by
  rw [IsBeatPointIn, IsBeatPoint, isDownBeatPointIn_univ_iff, isUpBeatPointIn_univ_iff]

end TopologyByExample.FinitePoset
