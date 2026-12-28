/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsPoint
public import TopologyByExample.Spaces.FiniteLevelsEdges

/-!
# Convergent edges in every nontrivial punctured band

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} {k n : ℕ}

/-- A closed discrete set on the bottom level, with no restriction on its size. -/
theorem bottom_closed {S : Set (Point D k n)} (hs : ∀ x ∈ S, x.val.card = k) :
    IsClosed S := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  refine ⟨star x.val, ?_, (clopen _).isOpen, Finset.Subset.refl _⟩
  intro y hy h
  have he : x.val = y.val := Finset.eq_of_subset_of_card_le hy ((hs y h).le.trans x.lower)
  exact hx (Point.ext he ▸ h)

/-- Deleting a fixed finite set from an uncountable set leaves
uncountably many free coordinates. -/
theorem uncountable_outside [Uncountable D] (s : Finset D) :
    Uncountable {i // i ∉ s} := by
  by_contra! h
  have hc : ((↑s : Set D)ᶜ).Countable := Set.countable_coe_iff.mp h
  exact not_countable_univ ((s.countable_toSet.union hc).mono (by simp))

variable (s : Finset D) (hs : s.card + 1 = k) (h : k < n)

open Classical in
/-- The vertices and edges above a fixed root one below the bottom layer. -/
def cone : Edges {i // i ∉ s} (Point D k n) where
  v i := ⟨insert i.val s, by rw [Finset.card_insert_of_notMem i.property, hs],
    by rw [Finset.card_insert_of_notMem i.property, hs]; exact h.le⟩
  inj := by
    intro i j he
    have hi : i.val ∈ insert j.val s := by
      rw [← show insert i.val s = insert j.val s from congrArg Point.val he]
      exact Finset.mem_insert_self _ _
    exact Subtype.ext ((Finset.mem_insert.mp hi).resolve_right i.property)
  closed T := by
    apply bottom_closed
    rintro _ ⟨i, _, rfl⟩
    exact (Finset.card_insert_of_notMem i.property).trans hs
  pair i j := ⟨insert j.val (insert i.val s),
    le_trans (by rw [Finset.card_insert_of_notMem i.property, hs])
      (Finset.card_le_card (Finset.subset_insert _ _)),
    (Finset.card_insert_le _ _).trans (by
      rw [Finset.card_insert_of_notMem i.property, hs]
      exact h)⟩
  symm _ _ := Point.ext (Finset.insert_comm _ _ _)
  near i U hu hi := by
    obtain ⟨F, hf⟩ := control (hu.mem_nhds hi)
    refine (F.finite_toSet.preimage Subtype.val_injective.injOn).subset ?_
    intro j hj
    by_contra he
    apply hj
    apply hf
    intro d hd
    exact Finset.mem_insert.trans (or_iff_right (ne_of_mem_of_not_mem hd he))

end Point

end TopologyByExample.FiniteLevels
