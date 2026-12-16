/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.HasClosedPoint

/-!
# Disjoint expansions of discrete sets and families

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A closed discrete pair admits disjoint open neighbourhoods. -/
theorem CollectionwiseHausdorffSpace.t2Space [CollectionwiseHausdorffSpace X] [T1Space X] :
    T2Space X where
  t2 x y hxy := by
    have hf : ({x, y} : Set X).Finite := (finite_singleton y).insert x
    obtain ⟨U, ho, hu, hd⟩ := CollectionwiseHausdorffSpace.expand _ hf.isClosed hf.isDiscrete
    let a : ↥({x, y} : Set X) := ⟨x, by simp⟩
    let b : ↥({x, y} : Set X) := ⟨y, by simp⟩
    exact ⟨U a, U b, ho a, ho b, hu a, hu b, hd (fun h : a = b ↦ hxy (congrArg Subtype.val h))⟩

/-- Countable compactness reduces disjoint expansion to finite sets. -/
theorem collectionwiseHausdorff_of_countablyCompact [CountablyCompactSpace X] [T2Space X] :
    CollectionwiseHausdorffSpace X where
  expand D hc hd := by
    have hf : D.Finite := by
      by_contra hi
      obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
        (subset_univ D) hi
      exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x hx
    obtain ⟨U, ho, hp⟩ := hf.t2_separation
    exact ⟨fun i ↦ U i.val, fun i ↦ (ho i.val).2, fun i ↦ (ho i.val).1,
      fun i j hij ↦ hp i.property j.property (Subtype.val_injective.ne hij)⟩

/-- Without closed points every closed discrete subset is empty. -/
theorem collectionwiseHausdorff_of_no_closed_point (h : ¬ HasClosedPoint X) :
    CollectionwiseHausdorffSpace X where
  expand D hc hd := by
    have he (i : D) : False := h ⟨i.val,
      isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr i.property) hd hc⟩
    exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun i ↦ (he i).elim, fun i ↦ (he i).elim⟩

private theorem expand_countable [NormalSpace X] {ι : Type*} [Countable ι]
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i)) (hd : IsDiscreteFamily F) :
    ∃ U : ι → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, F i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat ι
  have hs (i : ι) : F i ⊆ (⋃ j ∈ ({i} : Set ι)ᶜ, F j)ᶜ := by
    intro x hx h
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    exact disjoint_left.mp (hd.pairwiseDisjoint (show j ≠ i from hj)) hxj hx
  choose U ho hu hv using fun i ↦ normal_exists_closure_subset (hc i)
    (hd.isClosed_biUnion hc _).isOpen_compl (hs i)
  let L (i : ι) := e ⁻¹' Iio (e i)
  let V (i : ι) := U i \ ⋃ j ∈ L i, closure (U j)
  refine ⟨V, fun i ↦ (ho i).sdiff (((finite_Iio (e i)).preimage he.injOn).isClosed_biUnion
    fun _ _ ↦ isClosed_closure), ?_, ?_⟩
  · intro i x hx
    refine ⟨hu i hx, ?_⟩
    intro h
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    exact hv j hxj (mem_iUnion₂.mpr ⟨i, (show e j < e i from hj).ne.symm ∘ congrArg e, hx⟩)
  · have aux {i j : ι} (h : e i < e j) : Disjoint (V i) (V j) :=
      disjoint_left.mpr fun _ hi hj ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, subset_closure hi.1⟩)
    intro i j hij
    exact (lt_or_gt_of_ne (he.ne hij)).elim aux fun h ↦ (aux h).symm

private theorem collectionwise_of_selectors [NormalSpace X]
    (h : ∀ D : Set X, IsDiscrete D → (T1Space X → IsClosed D) → D.Countable) :
    CollectionwiseNormalSpace X where
  expand S hc hd := by
    let I := S \ {∅}
    choose x hx using fun i : I ↦ ne_empty_iff_nonempty.mp (show i.val ≠ ∅ from i.property.2)
    let f (i : I) : S := ⟨i.val, i.property.1⟩
    have hf : Function.Injective f := fun _ _ he ↦ Subtype.ext (congrArg (fun s : S ↦ s.val) he)
    have hi : Function.Injective x := by
      intro i j he
      by_contra hn
      exact disjoint_left.mp (hd.pairwiseDisjoint (hf.ne hn)) (hx i) (he.symm ▸ hx j)
    have hd' : IsDiscreteFamily (fun i : I ↦ ({x i} : Set X)) := by
      intro y
      obtain ⟨U, ho, hy, hu⟩ := hd y
      refine ⟨U, ho, hy, ?_⟩
      rintro i j ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
      exact hf (hu (f i) (f j) ⟨_, ha, hx i⟩ ⟨_, hb, hx j⟩)
    have hr : IsDiscrete (range x) := by
      rw [isDiscrete_iff_forall_mem_exists_isOpen]
      rintro _ ⟨i, rfl⟩
      obtain ⟨U, ho, hu, hp⟩ := hd' (x i)
      refine ⟨U, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hu, mem_range_self i⟩)⟩
      rintro _ ⟨hj, j, rfl⟩
      exact congrArg x (hp j i ⟨_, hj, rfl⟩ ⟨_, hu, rfl⟩)
    have hcl : T1Space X → IsClosed (range x) := by
      intro ht
      simpa using hd'.locallyFinite.isClosed_iUnion (fun _ ↦ isClosed_singleton)
    have := (h _ hr hcl).to_subtype
    have hI : I.Countable := countable_coe_iff.mp (Equiv.ofInjective x hi).injective.countable
    have := ((hI.insert ∅).mono (show S ⊆ insert ∅ I by
      intro s hs
      by_cases he : s = ∅
      · exact Or.inl he
      · exact Or.inr ⟨hs, he⟩)).to_subtype
    exact expand_countable (fun s : S ↦ s.val) (fun s ↦ hc _ s.property) hd

/-- Countable spread bounds the size of discrete families of nonempty sets. -/
theorem collectionwiseNormal_of_countableSpread [CountableSpread X] [NormalSpace X] :
    CollectionwiseNormalSpace X :=
  collectionwise_of_selectors fun D hd _ ↦ CountableSpread.out D hd

/-- Under the T₁ axiom a discrete family of points has closed union. -/
theorem collectionwiseNormal_of_countableExtent
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (hn : NormalSpace X ∧ T2Space X) :
    CollectionwiseNormalSpace X := by
  have := hn.1
  have := hn.2
  exact collectionwise_of_selectors fun D hd hc ↦ countableExtent_iff.mp he D (hc inferInstance) hd

/-- Countable spread and complete normality both pass to arbitrary subspaces. -/
theorem hereditaryCollectionwiseNormal_of_countableSpread [CountableSpread X]
    [CompletelyNormalSpace X] : HereditarilyCollectionwiseNormalSpace X where
  subspace D := by
    have := countableSpread_of_embedding (X := D) IsEmbedding.subtypeVal
    exact collectionwiseNormal_of_countableSpread

end TopologyByExample
