/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiagonalSequenceLine

/-!
# The diagonal sequence line is neither normal nor of countable cellularity

The labels of level one and the labels of higher level are disjoint closed sets. An open set
containing the higher levels contains all but countably many ground points, while an open set
containing level one contains uncountably many, so the two closed sets cannot be separated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DiagonalSequenceLine

/-- The labels of level one are closed. -/
private theorem isClosed_one : IsClosed {x : DiagonalSequenceLine | ∃ i : Request,
    i.1 = 1 ∧ label i = x.coord} := by
  refine isOpen_compl_iff.mp fun x hx ↦ Eventually.of_forall fun k hk ↦ ?_
  rcases terms_mem x k with he | ⟨j, hj, he⟩
  · exact hx (he ▸ hk)
  · obtain ⟨i, hi, hi'⟩ := hk
    have h : i.1 = 0 := (congrArg Prod.fst (label_injective (hi'.trans he.symm))).trans hj
    exact one_ne_zero (hi.symm.trans h)

/-- An open set containing level one misses at most countably many ground points. -/
private theorem countable_sdiff_one {U : Set DiagonalSequenceLine} (ho : IsOpen U)
    (hu : {x : DiagonalSequenceLine | ∃ i : Request, i.1 = 1 ∧ label i = x.coord} ⊆ U) :
    (ground \ mk ⁻¹' U).Countable := by
  by_contra h
  obtain ⟨Q, hc, hs, hd⟩ := exists_countable_dense_subset (ground \ mk ⁻¹' U)
  have hne : Q.Nonempty := by
    by_contra! he
    rw [he, closure_empty] at hd
    exact h (countable_empty.mono hd)
  obtain ⟨f, rfl⟩ := hc.exists_eq_range hne
  let i : Request := (1, f)
  have hi : Active i := ⟨Nat.one_pos, hs.trans sdiff_subset, fun hc' ↦ h (hc'.mono hd)⟩
  have hx : mk (label i) ∈ U := hu ⟨i, rfl, rfl⟩
  obtain ⟨k, hk⟩ := (ho _ hx).exists
  exact (hs ((exists_sequence (label i)).choose_spec.2.2.2 i hi rfl k)).2 hk

/-- The diagonal sequence line is not normal. -/
theorem not_normalSpace : ¬ NormalSpace DiagonalSequenceLine := fun _ ↦ by
  have hd : Disjoint {x : DiagonalSequenceLine | ∃ i : Request, i.1 = 1 ∧ label i = x.coord}
      (high 1) := by
    refine disjoint_left.2 ?_
    rintro x ⟨i, hi, hx⟩ ⟨j, hj, hx'⟩
    have h := congrArg Prod.fst (label_injective (hx.trans hx'.symm))
    exact hj.ne (hi.symm.trans h)
  obtain ⟨U, V, hU, hV, hsU, hsV, hUV⟩ := normal_separation
    isClosed_one (high_closed 1) hd
  refine ground_uncountable (((countable_sdiff_one hU hsU).union
    (ground_sdiff_countable 1 hV hsV)).mono fun r hr ↦ ?_)
  by_cases h : mk r ∈ U
  · exact Or.inr ⟨hr, fun h' ↦ disjoint_left.1 hUV h h'⟩
  · exact Or.inl ⟨hr, h⟩

/-- The ground points are uncountably many isolated points. -/
theorem not_ccc : ¬ ∀ S : Set (Set DiagonalSequenceLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := fun h ↦ by
  refine ground_uncountable ?_
  have hc := h ((fun r : ℝ ↦ {mk r}) '' ground) ?_ ?_
  · exact (countable_of_injective_of_countable_image
      (fun x _ y _ hxy ↦ congrArg coord (singleton_injective hxy)) hc)
  · rintro _ ⟨r, hr, rfl⟩
    refine ⟨fun x hx ↦ ?_, singleton_nonempty _⟩
    obtain rfl := mem_singleton_iff.1 hx
    exact Eventually.of_forall fun k ↦ terms_ground (x := mk r) hr k
  · rintro _ ⟨r, -, rfl⟩ _ ⟨s, -, rfl⟩ hne
    exact disjoint_singleton.2 fun h' ↦ hne (congrArg _ h')

end TopologyByExample.DiagonalSequenceLine
