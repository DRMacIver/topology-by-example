/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CountableSpread

/-!
# Collectionwise normality at countable spread

Represent a discrete family by one point per nonempty member. Countability
lets us expand each closed set while avoiding only finitely many earlier
neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CountableSpread X]

private theorem countable_family {S : Set (Set X)}
    (h : IsDiscreteFamily (fun s : S ↦ s.val)) : Countable S := by
  let T := {s : S | s.val.Nonempty}
  choose f hf using (fun i : T ↦ (show i.val.val.Nonempty from i.property))
  have hd : IsDiscrete (range f) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    obtain ⟨U, hu, hx, hm⟩ := h (f i)
    refine ⟨U, hu, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hx, mem_range_self i⟩)⟩
    rintro _ ⟨hy, j, rfl⟩
    exact congrArg f (Subtype.ext (hm j.val i.val ⟨_, hy, hf j⟩ ⟨_, hx, hf i⟩))
  have hi : Injective f := by
    intro i j he
    apply Subtype.ext
    by_contra hn
    exact disjoint_left.mp (h.pairwiseDisjoint hn) (hf i) (he.symm ▸ hf j)
  have : Countable (range f) := (CountableSpread.out _ hd).to_subtype
  have : Countable T := (hi.codRestrict fun i ↦ mem_range_self i).countable
  suffices S.Countable from this.to_subtype
  apply ((countable_range (fun i : T ↦ i.val.val)).insert ∅).mono
  intro s hs
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact Or.inl rfl
  · exact Or.inr ⟨⟨⟨s, hs⟩, hne⟩, rfl⟩

/-- In a normal space of countable spread every discrete closed family can be expanded. -/
theorem collectionwiseNormal_of_spread [NormalSpace X] : CollectionwiseNormalSpace X := by
  constructor
  intro S hc hd
  have := countable_family hd
  obtain ⟨f, hi⟩ := Countable.exists_injective_nat S
  have sep (i : S) : SeparatedNhds i.val (⋃ j ∈ ({i}ᶜ : Set S), j.val) := by
    apply normal_separation (hc _ i.property)
      (hd.isClosed_biUnion (fun j ↦ hc _ j.property) _)
    apply disjoint_left.mpr
    intro x hx hu
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hu
    exact disjoint_left.mp (hd.pairwiseDisjoint (show j ≠ i from hj)) hy hx
  choose U V hu hv hx hy hdis using sep
  let W (i : S) := U i ∩ ⋂ j ∈ f ⁻¹' Iio (f i), V j
  have dis (i j : S) (hij : f i < f j) : Disjoint (W i) (W j) :=
    (hdis i).mono inter_subset_left (inter_subset_right.trans (iInter₂_subset i hij))
  refine ⟨W, fun i ↦ (hu i).inter (((finite_Iio (f i)).preimage hi.injOn).isOpen_biInter
    fun j _ ↦ hv j), fun i x h ↦ ⟨hx i h, mem_iInter₂.mpr fun j hj ↦ ?_⟩, ?_⟩
  · exact hy j (mem_iUnion₂.mpr ⟨i, fun he ↦ (show f j < f i from hj).ne
      (congrArg f (show i = j from he)).symm, h⟩)
  · intro i j hij
    exact (lt_or_gt_of_ne (hi.ne hij)).elim (dis i j) fun h ↦ (dis j i h).symm

/-- Both hypotheses pass to all subspaces. -/
theorem hereditaryCollectionwiseNormal_of_spread [CompletelyNormalSpace X] :
    HereditarilyCollectionwiseNormalSpace X := by
  constructor
  intro S
  have : CountableSpread S := countableSpread_of_embedding IsEmbedding.subtypeVal
  exact collectionwiseNormal_of_spread

end TopologyByExample
