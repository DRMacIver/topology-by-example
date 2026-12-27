/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Ordinal.Basic

/-!
# Recursion of length continuum

The initial ordinal of the continuum indexes the successive requirements.
Only the range of previous choices enters each step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Canjar

open Cardinal

/-- The initial ordinal of the continuum. -/
abbrev Index := (continuum.{0}).ord.ToType

/-- The recursion has exactly continuum many stages. -/
theorem mk_index : #Index = 𝔠 := mk_ord_toType _

/-- There are fewer than continuum many predecessors of any stage. -/
theorem mk_initial (i : Index) : #(Iio i) < 𝔠 := by
  refine (mk_Iio_lt i ?_).trans_eq mk_index
  rw [mk_index]
  exact (Ordinal.type_toType _).symm

/-- A nonempty type of cardinality at most continuum admits a listing along the index. -/
theorem enumerate {A : Type} [Nonempty A] (h : #A ≤ 𝔠) : ∃ f : Index → A, Surjective f := by
  obtain ⟨e⟩ := (le_def _ _).mp (h.trans_eq mk_index.symm)
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

/-- Make one choice at each stage satisfying a condition on the range of the earlier choices. -/
theorem by_steps {A : Type} (P : Index → Set A → A → Prop)
    (h : ∀ i (C : Set A), #C < 𝔠 → ∃ x, P i C x) :
    ∃ f : Index → A, ∀ i, P i (f '' Iio i) (f i) := by
  have hex (i : Index) (g : ∀ j : Index, j < i → A) :
      ∃ x, P i (range fun j : Iio i ↦ g j.val j.property) x :=
    h _ _ (mk_range_le.trans_lt (mk_initial i))
  choose step hs using hex
  let f : Index → A := wellFounded_lt.fix (C := fun _ ↦ A) step
  refine ⟨f, fun i ↦ ?_⟩
  have he : f i = step i (fun j _ ↦ f j) :=
    WellFounded.fix_eq wellFounded_lt (C := fun _ ↦ A) step i
  rw [he]
  have hr : f '' Iio i = range (fun j : Iio i ↦ f j.val) := by
    ext x
    exact ⟨fun ⟨j, hj, hx⟩ ↦ ⟨⟨j, hj⟩, hx⟩, fun ⟨j, hx⟩ ↦ ⟨j.val, j.property, hx⟩⟩
  rw [hr]
  exact hs i (fun j _ ↦ f j)

end TopologyByExample.Canjar
