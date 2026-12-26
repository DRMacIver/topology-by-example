/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RowIncidenceCovers

/-!
# Countable metacompactness from columns of colours

Index columns by all colourings of the labels by natural numbers. For a
countable cover, the indices of chosen members define such a colouring.
Requiring its column and grouping neighbourhoods by these indices gives
a point-finite open refinement if each column sees only finitely many colours.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.RowIncidence

open Point

variable {I : Type}

/-- The values of a colouring at the labels marked in its column. -/
def values (t : Set (I × (I → ℕ))) (c : I → ℕ) : Set ℕ := c '' {i | (i, c) ∈ t}

/-- If each colouring takes only finitely many values among the marks
in its own column, countable open covers have point-finite refinements. -/
theorem Family.countablyMetacompact (P : Family I (I → ℕ))
    (h : ∀ t, P.valid t → ∀ c, (values t c).Finite) :
    CountablyMetacompactSpace (Point P) := by
  constructor
  intro U hu ho hc
  obtain ⟨V, hv, he⟩ := Refinements.member hc (test ⟨∅, P.empty⟩)
  obtain ⟨u, hsur⟩ := hu.exists_surjective ⟨V, hv⟩
  have hm (i : I) : ∃ n, foot i ∈ (u n).val := by
    obtain ⟨W, hw, hi⟩ := Refinements.member hc (foot i)
    obtain ⟨n, hn⟩ := hsur ⟨W, hw⟩
    exact ⟨n, hn.symm ▸ hi⟩
  choose c hi using hm
  choose f hf hs using fun i ↦ (ho _ (u (c i)).property).1 i (hi i)
  let W (n : ℕ) := ⋃ i, ⋃ (_ : c i = n), P.branch i (insert c (f i))
  let A := insert (P.cone ∅) (range W)
  refine ⟨A, ?_, ?_, ?_, ?_⟩
  · rintro _ (rfl | ⟨n, rfl⟩)
    · exact P.open_cone finite_empty
    · exact isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ P.open_branch i ((hf i).insert _)
  · apply eq_univ_of_forall
    rintro (i | t)
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (c i)),
        mem_iUnion₂.mpr ⟨i, rfl, Or.inl rfl⟩⟩
    · exact mem_sUnion.mpr ⟨_, Or.inl rfl, empty_subset _⟩
  · intro x
    have hx : {n | x ∈ W n}.Finite := by
      cases x with
      | foot i =>
        apply (finite_singleton (c i)).subset
        intro n hn
        obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp hn
        obtain rfl := P.foot_mem_branch.mp h
        exact hj.symm
      | test t =>
        apply (h _ t.property c).subset
        intro n hn
        obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hn
        exact ⟨i, P.test_mem_branch.mp h ⟨c, mem_insert _ _, rfl⟩, hi⟩
    apply (((hx.image W).insert (P.cone ∅)).preimage Subtype.val_injective.injOn).subset
    rintro ⟨_, rfl | ⟨n, rfl⟩⟩ h
    · exact Or.inl rfl
    · exact Or.inr ⟨n, h, rfl⟩
  · rintro _ (rfl | ⟨n, rfl⟩)
    · exact ⟨V, hv, P.core_subset (ho _ hv) he⟩
    refine ⟨_, (u n).property, ?_⟩
    intro x hx
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp hx
    exact hs i (P.branch_antitone i (subset_insert _ _) hi)

end TopologyByExample.RowIncidence
