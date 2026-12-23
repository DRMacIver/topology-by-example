/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAlphaGapExample
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Separation in the Menger space of filter members

If a filter has a member with infinite complement, each finite set lies in uncountably many
members. In the countable-deletion space of filter members any two
nonempty open sets then meet, while points are closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.GapFilter

open CountableDeletion

variable {F : Filter ℕ}

/-- Countably many filter members cannot include all those containing a given finite set. -/
private theorem exists_notMem (hg : Gaps F) (t : Finset ℕ)
    {D : Set (Point F)} (hD : D.Countable) :
    ∃ x : Point F, (t : Set ℕ) ⊆ x.support ∧ x ∉ D := by
  obtain ⟨A, hA, h⟩ := hg id
  have hi : (Aᶜ \ t).Infinite := by
    refine Infinite.sdiff (infinite_of_not_bddAbove fun ⟨b, hb⟩ ↦ ?_) t.finite_toSet
    obtain ⟨n, hn, hd⟩ := h (b + 1)
    have : n ≤ b := hb fun hnA ↦ disjoint_left.mp hd hnA ⟨le_rfl, le_rfl⟩
    omega
  let e := hi.natEmbedding
  let f (S : Set ℕ) : Point F :=
    ⟨A ∪ t ∪ (fun n ↦ (e n).val) '' S,
      mem_of_superset hA (subset_union_left.trans subset_union_left)⟩
  have hf : Function.Injective f := by
    intro S T hST
    have hs : A ∪ t ∪ (fun n ↦ (e n).val) '' S = A ∪ t ∪ (fun n ↦ (e n).val) '' T :=
      congrArg Point.support hST
    have key {S T : Set ℕ} (hs : A ∪ t ∪ (fun n ↦ (e n).val) '' S =
        A ∪ t ∪ (fun n ↦ (e n).val) '' T) : S ⊆ T := by
      intro n hn
      have hm : (e n).val ∈ A ∪ t ∪ (fun n ↦ (e n).val) '' T := hs ▸ Or.inr ⟨n, hn, rfl⟩
      rcases hm with (hm | hm) | ⟨k, hk, he⟩
      · exact absurd hm (e n).property.1
      · exact absurd hm (e n).property.2
      · exact e.injective (Subtype.ext he) ▸ hk
    exact (key hs).antisymm (key hs.symm)
  by_contra! hall
  have : (range f).Countable := hD.mono <| range_subset_iff.mpr fun S ↦
    hall _ (subset_union_right.trans subset_union_left)
  have := this.to_subtype
  have : Countable (Set ℕ) := (Equiv.ofInjective f hf).injective.countable
  obtain ⟨g, hg⟩ := exists_surjective_nat (Set ℕ)
  exact Function.cantor_surjective g hg

/-- Any two nonempty open sets meet. -/
theorem preirreducible (hg : Gaps F) : PreirreducibleSpace (Space F) := by
  classical
  refine ⟨fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
  obtain ⟨W, hW, hxW, C, hC, hWC⟩ := isOpenIff.mp hU x hx
  obtain ⟨W', hW', hyW, C', hC', hWC'⟩ := isOpenIff.mp hV y hy
  obtain ⟨s, -, hs⟩ := hW _ hxW
  obtain ⟨t, -, ht⟩ := hW' _ hyW
  obtain ⟨z, hz, hzC⟩ := exists_notMem hg (s ∪ t) (hC.union hC')
  rw [Finset.coe_union] at hz
  exact ⟨mk z, trivial, hWC z (hs z (subset_union_left.trans hz)) fun h ↦ hzC (Or.inl h),
    hWC' z (ht z (subset_union_right.trans hz)) fun h ↦ hzC (Or.inr h)⟩

/-- There are uncountably many points. -/
theorem uncountable (hg : Gaps F) : Uncountable (Space F) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := exists_notMem hg ∅ ((to_countable (univ : Set (Space F))).preimage
    (f := mk) fun _ _ h ↦ h)
  exact hx trivial

/-- Nonempty open sets are infinite and compact sets are finite. -/
theorem nowhereLocallyCompact (hg : Gaps F) : NowhereLocallyCompactSpace (Space F) := by
  refine ⟨fun K hK ↦ not_nonempty_iff_eq_empty.mp fun ⟨x, hx⟩ ↦ ?_⟩
  have hf : K.Finite := (anticompact F).finite_of_isCompact K hK
  have ho : IsOpen (interior K) := isOpen_interior
  obtain ⟨W, hW, hxW, C, hC, hWC⟩ := isOpenIff.mp ho x hx
  obtain ⟨s, -, hs⟩ := hW _ hxW
  obtain ⟨z, hz, hzC⟩ := exists_notMem hg s
    (hC.union (hf.countable.preimage (f := mk) fun _ _ h ↦ h))
  have hi : interior K ⊆ K := interior_subset
  exact hzC (Or.inr (hi (hWC z (hs z hz) fun h ↦ hzC (Or.inl h))))

namespace FiniteChoice

/-- The space of members of a Menger filter with gaps is nowhere locally compact. -/
theorem nowhereLocallyCompactSpace : NowhereLocallyCompactSpace Example :=
  nowhereLocallyCompact exists_menger_filter_zfc.choose_spec.2.1

/-- The space of members of a Menger filter with gaps is hyperconnected. -/
theorem preirreducibleSpace : PreirreducibleSpace Example :=
  preirreducible exists_menger_filter_zfc.choose_spec.2.1

/-- It is uncountable. -/
theorem uncountableSpace : Uncountable Example :=
  uncountable exists_menger_filter_zfc.choose_spec.2.1

/-- It is not countable. -/
theorem not_countable_example : ¬Countable Example :=
  not_countable_iff.mpr uncountableSpace

/-- Its points are closed. -/
theorem t1Space : T1Space Example :=
  ⟨fun x ↦ isClosedOfCountable (countable_singleton x)⟩

end FiniteChoice

end TopologyByExample.GapFilter
