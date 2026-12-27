/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceBasic
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Order.WellFounded
public import Mathlib.Order.Interval.Finset.Nat

/-!
# First parents in well-ordered covers

Order the base once. At each stage trim a trace into the traces
of the first parents containing its set in all earlier covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set

variable {X : Type} [TopologicalSpace X] {M : Data X}

/-- Among the members of D containing i, j is first in a fixed well order. -/
def Parent (D : Set M.base) (i j : M.base) : Prop :=
  j ∈ D ∧ i.val ⊆ j.val ∧ ∀ l ∈ D, i.val ⊆ l.val →
    embeddingToCardinal j ≤ embeddingToCardinal l

theorem least {D : Set M.base} (hd : D.Nonempty) :
    ∃ j ∈ D, ∀ l ∈ D, embeddingToCardinal j ≤ embeddingToCardinal l := by
  obtain ⟨_, ⟨j, hj, rfl⟩, hl⟩ :=
    wellFounded_lt.has_min (embeddingToCardinal '' D) (hd.image _)
  exact ⟨j, hj, fun l h ↦ le_of_not_gt (hl _ (mem_image_of_mem _ h))⟩

theorem Parent.unique {D : Set M.base} {i j l : M.base}
    (h : Parent D i j) (h' : Parent D i l) : j = l :=
  embeddingToCardinal.injective
    ((h.2.2 _ h'.1 h'.2.1).antisymm (h'.2.2 _ h.1 h.2.1))

theorem parent_bound (D : Set M.base) (i : M.base) :
    ∃ k, ∀ j, Parent D i j → M.patch i k ⊆ M.patch j 0 := by
  by_cases h : ∃ j, Parent D i j
  · obtain ⟨j, hj⟩ := h
    obtain ⟨k, hk⟩ := patch_inside (i := i) (j := j) hj.2.1 0
    exact ⟨k, fun l hl ↦ hj.unique hl ▸ hk⟩
  exact ⟨0, fun j hj ↦ (h ⟨j, hj⟩).elim⟩

theorem cutoff (D : ℕ → Set M.base) (n : ℕ) (i : M.base) :
    ∃ k ≥ n, ∀ m < n, ∀ j, Parent (D m) i j → M.patch i k ⊆ M.patch j 0 := by
  choose f hf using fun m ↦ parent_bound (D m) i
  obtain ⟨b, hb⟩ := ((finite_Iio n).image f).bddAbove
  refine ⟨max n b, le_max_left _ _, fun m hm j hj ↦ ?_⟩
  have h : f m ≤ b := hb (mem_image_of_mem _ hm)
  exact (patch_mono (h.trans (le_max_right _ _))).trans (hf m j hj)

end TopologyByExample.MooreTraces.Data
