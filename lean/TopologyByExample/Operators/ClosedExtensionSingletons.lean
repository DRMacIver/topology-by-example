/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
import Mathlib.Tactic.TypeStar

/-!
# Two embeddings of a singleton in a closed extension

The new point is dense and open. An old closed point is closed and
nowhere dense. The two witnesses have different ranges, even though
they have the same source and target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.ClosedExtension

variable {X : Type*} [TopologicalSpace X]

/-- The added point gives a proper dense open embedding of a singleton. -/
theorem newPointEmbedding (x : X) :
    ∃ f : Unit → ClosedExtension X, IsOpenEmbedding f ∧ DenseRange f ∧ ¬ Surjective f := by
  refine ⟨fun _ ↦ point, ⟨.of_subsingleton _, ?_⟩, ?_,
    fun h ↦ point_ne_some x (h (some x)).choose_spec⟩
  · rw [range_const]
    exact isOpen_singleton_point
  · rw [DenseRange, range_const]
    exact dense_singleton_point

/-- An original point of a T₁ space gives a proper nowhere dense closed embedding. -/
theorem oldPointEmbedding [T1Space X] (x : X) :
    ∃ f : Unit → ClosedExtension X, IsClosedEmbedding f ∧ IsNowhereDense (range f) ∧
      ¬ Surjective f := by
  refine ⟨fun _ ↦ some x, ⟨.of_subsingleton _, ?_⟩, ?_,
    fun h ↦ some_ne_point x (h point).choose_spec⟩
  · rw [range_const, ← image_singleton]
    exact isClosedEmbedding_some.isClosedMap _ isClosed_singleton
  · rw [range_const]
    have h : IsNowhereDense ({point} : Set (ClosedExtension X))ᶜ :=
      (isClosed_compl_and_isNowhereDense_compl.mpr
        ⟨isOpen_singleton_point, dense_singleton_point⟩).2
    exact IsNowhereDense.mono (singleton_subset_iff.mpr (some_ne_point x)) h

end TopologyByExample.ClosedExtension
