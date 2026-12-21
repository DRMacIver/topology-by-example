/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BeadChain
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Covers of a chain of finite spaces

Intersect a cover member at each point with the block of its index. A point
of index `i` can lie only in the sets picked at indices `i` and `i + 1`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.BeadChain

variable {X : Type*} {p : X}

private def index : BeadChain p → ℤ
  | link i | bead i _ => i

private theorem own_block (x : BeadChain p) : x ∈ block p (index x) := by
  cases x <;> simp [index]

variable [Finite X]

private theorem possible (y : BeadChain p) :
    {x : BeadChain p | y ∈ block p (index x)}.Finite ∧
      {x : BeadChain p | y ∈ block p (index x)}.ncard ≤ 2 * Nat.card X + 2 := by
  let S (i : ℤ) : Set (BeadChain p) := insert (link i) (range (bead i))
  have hf (i) : (S i).Finite := (finite_range _).insert _
  have hc (i) : (S i).ncard ≤ Nat.card X + 1 := by
    have hi : Function.Injective (bead (p := p) i) := by
      intro x y h
      exact (bead.inj h).2
    exact (ncard_insert_le _ _).trans_eq (by rw [ncard_range_of_injective hi])
  have hs : {x : BeadChain p | y ∈ block p (index x)} ⊆ S (index y) ∪ S (index y + 1) := by
    intro x hx
    have h : index x = index y ∨ index x = index y + 1 := by
      change y ∈ block p (index x) at hx
      cases y <;> simp only [index, link_mem_block, bead_mem_block] at hx ⊢ <;> omega
    have hx' : x ∈ S (index x) := by cases x <;> simp [S, index]
    rcases h with h | h
    · exact .inl (h ▸ hx')
    · exact .inr (h ▸ hx')
  have hu := (hf (index y)).union (hf (index y + 1))
  refine ⟨hu.subset hs, (ncard_le_ncard hs hu).trans ((ncard_union_le _ _).trans ?_)⟩
  exact (Nat.add_le_add (hc _) (hc _)).trans_eq (by omega)

variable (p) [TopologicalSpace X]

/-- Every open cover of a chain of finite spaces has a point-finite open refinement. -/
theorem metacompact : MetacompactSpace (BeadChain p) := by
  constructor
  intro U hu hc
  have hit (x : BeadChain p) : ∃ u ∈ U, x ∈ u :=
    mem_sUnion.mp (by rw [hc]; trivial)
  choose f hf hx using hit
  let V (x : BeadChain p) := f x ∩ block p (index x)
  refine ⟨range V, forall_mem_range.mpr fun x ↦ (hu _ (hf x)).inter (open_block _ _),
    ?_, ?_, ?_⟩
  · rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hx x, own_block x⟩
  · intro y
    refine (((possible y).1.image V).preimage
      (f := (Subtype.val : range V → Set (BeadChain p))) Subtype.val_injective.injOn).subset ?_
    rintro ⟨_, x, rfl⟩ hy
    exact ⟨x, hy.2, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨f x, hf x, inter_subset_left⟩

/-- Grouping the refinement by the original cover gives a bounded-multiplicity shrinking. -/
theorem finiteDimensional : FiniteDimensionalSpace (BeadChain p) := by
  refine ⟨2 * Nat.card X + 1, ?_⟩
  intro m U hu hc
  have hit (x : BeadChain p) : ∃ i, x ∈ U i := mem_iUnion.mp (by rw [hc]; trivial)
  choose f hf using hit
  let V (i : Fin m) := U i ∩ ⋃ x, ⋃ _ : f x = i, block p (index x)
  refine ⟨V, fun i ↦ (hu i).inter (isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ open_block _ _),
    fun _ ↦ inter_subset_left, eq_univ_of_forall ?_, ?_⟩
  · exact fun x ↦ mem_iUnion.mpr ⟨f x, hf x, mem_iUnion₂.mpr ⟨x, rfl, own_block x⟩⟩
  · intro y
    obtain ⟨hy, hn⟩ := possible y
    refine (ncard_le_ncard ?_ (hy.image f)).trans ((ncard_image_le hy).trans hn)
    intro i hi
    obtain ⟨x, he, hx⟩ := mem_iUnion₂.mp hi.2
    exact ⟨x, hx, he⟩

end TopologyByExample.BeadChain
