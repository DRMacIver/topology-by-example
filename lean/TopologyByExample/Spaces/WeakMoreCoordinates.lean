/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductSwitch
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Copies of a prescribed set of coordinates with equal activity

At least one of the two activity classes has the size of the whole
infinite index set. Permutations of a copy inside that class preserve
the centre and extend by the identity elsewhere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open Cardinal

variable {I D G : Type} {L : Set I}

/-- A set of indices on which the centre is constant, with labels in `D`. -/
structure Coordinates (L : Set I) (D : Type) where
  /-- The positions bearing labels. -/
  index : D ↪ I
  /-- The common activity test. -/
  same : ∀ p q, baseBit L (index p) = baseBit L (index q)

theorem coordinates [Infinite I] (h : #D ≤ #I) : Nonempty (Coordinates L D) := by
  rcases lt_or_ge #L #I with hl | hl
  · obtain ⟨f⟩ := (h.trans_eq (mk_compl_of_infinite L hl).symm)
    refine ⟨⟨⟨fun d ↦ (f d).val, Subtype.val_injective.comp f.injective⟩, ?_⟩⟩
    intro p q
    rw [Bool.eq_iff_iff, baseBit_true, baseBit_true]
    exact iff_of_false (f p).property (f q).property
  obtain ⟨f⟩ := h.trans hl
  refine ⟨⟨⟨fun d ↦ (f d).val, Subtype.val_injective.comp f.injective⟩, ?_⟩⟩
  intro p q
  rw [Bool.eq_iff_iff, baseBit_true, baseBit_true]
  exact iff_of_true (f p).property (f q).property

theorem countable_coordinates [Infinite I] [Countable D] : Nonempty (Coordinates L D) :=
  coordinates (mk_le_aleph0.trans (aleph0_le_mk I))

namespace Coordinates

variable (c : Coordinates L D)

open Classical in
/-- Extend a permutation of the labels to the whole index set. -/
def extend (e : Equiv.Perm D) : Equiv.Perm I :=
  e.extendDomain (Equiv.ofInjective c.index c.index.injective)

theorem on_index (e : Equiv.Perm D) (i : D) :
    c.extend e (c.index i) = c.index (e i) := by
  classical
  exact e.extendDomain_apply_image (Equiv.ofInjective c.index c.index.injective) i

theorem off_range (e : Equiv.Perm D) {i : I} (h : i ∉ range c.index) :
    c.extend e i = i := by
  classical
  exact e.extendDomain_apply_not_subtype (Equiv.ofInjective c.index c.index.injective) h

theorem same_bit (e : Equiv.Perm D) (i : I) : baseBit L (c.extend e i) = baseBit L i := by
  by_cases hi : i ∈ range c.index
  · obtain ⟨p, rfl⟩ := hi
    rw [on_index]
    exact c.same _ _
  rw [off_range _ _ hi]

theorem same_base [One G] (e : Equiv.Perm D) (i : I) :
    base G L (c.extend e i) = base G L i := by simp only [base, same_bit]

end Coordinates

end TopologyByExample.WeakProduct.Switch
