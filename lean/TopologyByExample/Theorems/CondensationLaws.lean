/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.HewittBaseCondensation
public import TopologyByExample.Theorems.HewittTPDCondensation

/-!
# Category, cellularity and cardinality of condensations and corkscrew trees

The condensations of a space `B` by copies of a corkscrew, and the corkscrew dispersion tree over
`B`, are meagre. If `B` does not satisfy the countable chain condition, then neither do they. If the
cardinality of `B` is at most the continuum, then theirs is as well.

The arguments follow those for the spaces over Rudin's Dowker space in
`TopologyByExample.Theorems.MediumCluster9MainClosures` and
`TopologyByExample.Theorems.MediumCluster10MainClosures`.

## Main statements

* `TopologyByExample.CondensationLaws.isMeagre_base`,
  `TopologyByExample.CondensationLaws.isMeagre_tpd`,
  `TopologyByExample.CondensationLaws.isMeagre_tree`: the spaces are meagre.
* `TopologyByExample.CondensationLaws.not_ccc_of_retraction`: the countable chain condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.CondensationLaws

/-- If an open subset of `X` maps continuously onto `B`, and `B` does not satisfy the countable
chain condition, then neither does `X`. -/
theorem not_ccc_of_retraction {X B : Type*} [TopologicalSpace X] [TopologicalSpace B] {W : Set X}
    (hW : IsOpen W) {π : W → B} (hπ : Continuous π) (hs : Function.Surjective π)
    (hB : ¬∀ S : Set (Set B), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  refine fun hX ↦ hB fun S hS hd ↦ ?_
  let f (s : Set B) : Set X := Subtype.val '' (π ⁻¹' s)
  have hf : Function.Injective f := fun s t h ↦
    hs.preimage_injective (Subtype.val_injective.image_injective h)
  refine countable_of_injective_of_countable_image hf.injOn (hX (f '' S) ?_ ?_)
  · rintro _ ⟨s, hsS, rfl⟩
    exact ⟨hW.isOpenMap_subtypeVal _ ((hS s hsS).1.preimage hπ),
      ((hS s hsS).2.preimage hs).image _⟩
  · rintro _ ⟨s, hsS, rfl⟩ _ ⟨t, htS, rfl⟩ hne
    have hst : s ≠ t := fun h ↦ hne (h ▸ rfl)
    exact (disjoint_image_iff Subtype.val_injective).2 ((hd hsS htS hst).preimage π)

private theorem isNowhereDense_of_closed_interior_empty {X : Type*} [TopologicalSpace X]
    {s : Set X} (hs : IsClosed s) (hi : interior s = ∅) : IsNowhereDense s := by
  rw [IsNowhereDense, hs.closure_eq, hi]

variable (B : Type) [TopologicalSpace B]

section Base

open HewittBaseCondensation

/-- A Hewitt condensation is meagre. -/
theorem isMeagre_base : IsMeagre (univ : Set (HewittBaseCondensation B)) := by
  let attach := pairs B
  have hcov : (univ : Set (HewittBaseCondensation B)) ⊆
      range (base attach) ∪ ⋃ n : ℤ, range (bandMap attach n) := by
    rw [range_base_union_iUnion_band]
  let S : Set (Set (HewittBaseCondensation B)) :=
    insert (range (base attach)) (range fun n : ℤ ↦ range (bandMap attach n))
  have hScount : S.Countable := (countable_range _).insert _
  have hpos_points : ∀ (U : Set BernsteinNiemytzkiCorkscrew.Space),
      IsOpen U → DoubleJones.Space.pos ∈ U → ∀ m : ℤ, ∃ k > m, ∃ y,
        DoubleJones.Space.point k y ∈ U := by
    intro U hU hpos m
    have hpre : IsOpen (BernsteinNiemytzkiCorkscrew.gluing.quotient ⁻¹' U) :=
      hU.preimage BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.continuous
    obtain ⟨M, hM⟩ := hpre.2.2 hpos
    let n : ℤ := max M (2 * max m 0 + 4)
    have hmem : BernsteinNiemytzkiCorkscrew.gluing.quotient
        (DoubleJones.Raw.layer n (Niemytzki.axisPt 0)) ∈ U := hM n (le_max_left _ _) _
    refine ⟨BernsteinNiemytzkiCorkscrew.gluing.slot n (Niemytzki.axisPt 0), ?_,
      Niemytzki.axisPt 0, hmem⟩
    have hn : 2 * max m 0 + 4 ≤ n := le_max_right _ _
    have hm : m ≤ max m 0 := le_max_left m 0
    have h0 : 0 ≤ max m 0 := le_max_right m 0
    unfold DoubleJones.Data.slot
    split_ifs <;> omega
  have hSnd : ∀ s ∈ S, IsNowhereDense s := by
    rintro s (rfl | ⟨n, rfl⟩)
    · rw [IsNowhereDense, isClosedEmbedding_base.isClosed_range.closure_eq,
        eq_empty_iff_forall_notMem]
      rintro x hx
      obtain ⟨b, hb⟩ := interior_subset hx
      let i := attach.symm (.base b, .base b)
      have hcopy_pos : copy attach i .pos = x := by
        change Condensed.mk (attach i).1 = x
        simp only [i, Equiv.apply_symm_apply]
        exact hb
      have hpre_open : IsOpen (copy attach i ⁻¹' interior (range (base attach))) :=
        isOpen_interior.preimage (continuous_copy i)
      obtain ⟨k, _, y, hky⟩ := hpos_points _ hpre_open (by rwa [mem_preimage, hcopy_pos]) 0
      obtain ⟨b', hb'⟩ := interior_subset hky
      cases hb'
    · rw [IsNowhereDense, (closedEmbedding_bandMap n).isClosed_range.closure_eq,
        eq_empty_iff_forall_notMem]
      rintro x hx
      let i := attach.symm (x.toRaw, x.toRaw)
      have hcopy_pos : copy attach i .pos = x := by
        change Condensed.mk (attach i).1 = x
        simp only [i, Equiv.apply_symm_apply]
      have hpre_open : IsOpen (copy attach i ⁻¹' interior (range (bandMap attach n))) :=
        isOpen_interior.preimage (continuous_copy i)
      obtain ⟨k, hk, y, hky⟩ := hpos_points _ hpre_open (by rwa [mem_preimage, hcopy_pos])
        (max n ((n + 1) / 2) + 2)
      obtain ⟨⟨j, z⟩, hz⟩ := interior_subset hky
      change Condensed.mk (.cork j (BernsteinNiemytzkiCorkscrew.gluing.slot n z) z) =
        Condensed.mk (.cork i k y) at hz
      have hslot := (RawPoint.cork.inj (Condensed.mk.inj hz)).2.1
      have hle : BernsteinNiemytzkiCorkscrew.gluing.slot n z ≤ max n ((n + 1) / 2) := by
        unfold DoubleJones.Data.slot
        split_ifs <;> omega
      omega
  refine isMeagre_iff_countable_union_isNowhereDense.mpr ⟨S, hSnd, hScount, ?_⟩
  intro x _
  rcases hcov (mem_univ x) with hx | hx
  · exact mem_sUnion.mpr ⟨range (base attach), mem_insert _ _, hx⟩
  · obtain ⟨n, hxn⟩ := mem_iUnion.mp hx
    exact mem_sUnion.mpr ⟨range (bandMap attach n), mem_insert_of_mem _ (mem_range_self n), hxn⟩

end Base

section TPD

open HewittTPDCondensation

/-- A totally path disconnected Hewitt condensation is meagre. -/
theorem isMeagre_tpd : IsMeagre (univ : Set (HewittTPDCondensation B)) := by
  let attach := pairs B
  have hcov : (univ : Set (HewittTPDCondensation B)) ⊆
      range (base attach) ∪ ⋃ n : ℤ, range (bandMap attach n) := by
    rw [range_base_union_iUnion_band]
  let S : Set (Set (HewittTPDCondensation B)) :=
    insert (range (base attach)) (range fun n : ℤ ↦ range (bandMap attach n))
  have hScount : S.Countable := (countable_range _).insert _
  have hpos_points : ∀ (U : Set BernsteinTPDCorkscrew.Space),
      IsOpen U → DoubleJones.Space.pos ∈ U → ∀ m : ℤ, ∃ k > m, ∃ y,
        DoubleJones.Space.point k y ∈ U := by
    intro U hU hpos m
    have hpre : IsOpen (BernsteinTPDCorkscrew.gluing.quotient ⁻¹' U) :=
      hU.preimage BernsteinTPDCorkscrew.gluing.isQuotientMap.continuous
    obtain ⟨M, hM⟩ := hpre.2.2 hpos
    let n : ℤ := max M (2 * max m 0 + 4)
    have hmem : BernsteinTPDCorkscrew.gluing.quotient
        (DoubleJones.Raw.layer n (BernsteinTPDCorkscrew.axis 0)) ∈ U := hM n (le_max_left _ _) _
    refine ⟨BernsteinTPDCorkscrew.gluing.slot n (BernsteinTPDCorkscrew.axis 0), ?_,
      BernsteinTPDCorkscrew.axis 0, hmem⟩
    have hn : 2 * max m 0 + 4 ≤ n := le_max_right _ _
    have hm : m ≤ max m 0 := le_max_left m 0
    have h0 : 0 ≤ max m 0 := le_max_right m 0
    unfold DoubleJones.Data.slot
    split_ifs <;> omega
  have hSnd : ∀ s ∈ S, IsNowhereDense s := by
    rintro s (rfl | ⟨n, rfl⟩)
    · rw [IsNowhereDense, isClosedEmbedding_base.isClosed_range.closure_eq,
        eq_empty_iff_forall_notMem]
      rintro x hx
      obtain ⟨b, hb⟩ := interior_subset hx
      let i := attach.symm (.base b, .base b)
      have hcopy_pos : copy attach i .pos = x := by
        change Condensed.mk (attach i).1 = x
        simp only [i, Equiv.apply_symm_apply]
        exact hb
      have hpre_open : IsOpen (copy attach i ⁻¹' interior (range (base attach))) :=
        isOpen_interior.preimage (continuous_copy i)
      obtain ⟨k, _, y, hky⟩ := hpos_points _ hpre_open (by rwa [mem_preimage, hcopy_pos]) 0
      obtain ⟨b', hb'⟩ := interior_subset hky
      cases hb'
    · rw [IsNowhereDense, (closedEmbedding_bandMap n).isClosed_range.closure_eq,
        eq_empty_iff_forall_notMem]
      rintro x hx
      let i := attach.symm (x.toRaw, x.toRaw)
      have hcopy_pos : copy attach i .pos = x := by
        change Condensed.mk (attach i).1 = x
        simp only [i, Equiv.apply_symm_apply]
      have hpre_open : IsOpen (copy attach i ⁻¹' interior (range (bandMap attach n))) :=
        isOpen_interior.preimage (continuous_copy i)
      obtain ⟨k, hk, y, hky⟩ := hpos_points _ hpre_open (by rwa [mem_preimage, hcopy_pos])
        (max n ((n + 1) / 2) + 2)
      obtain ⟨⟨j, z⟩, hz⟩ := interior_subset hky
      change Condensed.mk (.cork j (BernsteinTPDCorkscrew.gluing.slot n z) z) =
        Condensed.mk (.cork i k y) at hz
      have hslot := (RawPoint.cork.inj (Condensed.mk.inj hz)).2.1
      have hle : BernsteinTPDCorkscrew.gluing.slot n z ≤ max n ((n + 1) / 2) := by
        unfold DoubleJones.Data.slot
        split_ifs <;> omega
      omega
  refine isMeagre_iff_countable_union_isNowhereDense.mpr ⟨S, hSnd, hScount, ?_⟩
  intro x _
  rcases hcov (mem_univ x) with hx | hx
  · exact mem_sUnion.mpr ⟨range (base attach), mem_insert _ _, hx⟩
  · obtain ⟨n, hxn⟩ := mem_iUnion.mp hx
    exact mem_sUnion.mpr ⟨range (bandMap attach n), mem_insert_of_mem _ (mem_range_self n), hxn⟩

omit [TopologicalSpace B] in
/-- A totally path disconnected Hewitt condensation of a space of cardinality at most the continuum
has the cardinality of the continuum. -/
theorem mk_tpd (hB : #B ≤ 𝔠) : #(HewittTPDCondensation B) = 𝔠 := by
  let e : HewittTPDCondensation B ≃ RawPoint B :=
    ⟨fun x ↦ x.toRaw, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, cardinal_rawPoint B, Cardinal.mk_sum, Cardinal.mk_real]
  simp only [Cardinal.lift_uzero]
  exact Cardinal.add_eq_right Cardinal.aleph0_le_continuum hB

end TPD

section BaseCardinal

open HewittBaseCondensation

omit [TopologicalSpace B] in
/-- A Hewitt condensation of a space of cardinality at most the continuum has the cardinality of the
continuum. -/
theorem mk_base (hB : #B ≤ 𝔠) : #(HewittBaseCondensation B) = 𝔠 := by
  let e : HewittBaseCondensation B ≃ RawPoint B :=
    ⟨fun x ↦ x.toRaw, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, cardinal_rawPoint B, Cardinal.mk_sum, Cardinal.mk_real]
  simp only [Cardinal.lift_uzero]
  exact Cardinal.add_eq_right Cardinal.aleph0_le_continuum hB

end BaseCardinal

section Tree

open CorkscrewDispersionTree (Node base copy bandMap closedEmbedding_bandMap
  isClosedEmbedding_base)

/-- The corkscrew dispersion tree over a nonempty `T₁` space is meagre. -/
theorem isMeagre_tree [Nonempty B] [T1Space B] :
    IsMeagre (univ : Set (CorkscrewDispersionTree B)) := by
  have huniv : (univ : Set (CorkscrewDispersionTree B)) =
      {.apex} ∪ range (base (B := B)) ∪
        ⋃ n : ℤ, range (bandMap (B := B) n) := by
    ext z
    simp only [mem_univ, mem_union, mem_singleton_iff, mem_range, mem_iUnion, true_iff]
    cases z with
    | apex => exact Or.inl (Or.inl rfl)
    | node w =>
      cases w with
      | base u => exact Or.inl (Or.inr ⟨u, rfl⟩)
      | child p k y =>
        obtain ⟨m, hm⟩ : ∃ m : ℤ, TychonoffCorkscrew.gluing.slot m y = k := by
          by_cases hH : y ∈ TychonoffCorkscrew.gluing.H
          · exact ⟨2 * k, by simp [DoubleJones.Data.slot, hH]⟩
          · by_cases hK : y ∈ TychonoffCorkscrew.gluing.K
            · exact ⟨2 * k, by simp only [DoubleJones.Data.slot, hH, ↓reduceIte, hK]; omega⟩
            · exact ⟨k, by simp only [DoubleJones.Data.slot, hH, ↓reduceIte, hK]⟩
        exact Or.inr ⟨m, ⟨p, y⟩, by simp only [bandMap, copy, DoubleJones.Data.chart, hm]⟩
  rw [huniv]
  have hapex : IsMeagre ({.apex} : Set (CorkscrewDispersionTree B)) := by
    refine (isNowhereDense_of_closed_interior_empty isClosed_singleton ?_).isMeagre
    ext z; simp only [mem_empty_iff_false, iff_false]; intro hz
    have hxz : z = .apex := interior_subset hz
    subst hxz
    have hopen : IsOpen ({.apex} : Set (CorkscrewDispersionTree B)) := by
      have heq : interior ({.apex} : Set (CorkscrewDispersionTree B)) = {.apex} :=
        Subset.antisymm interior_subset (singleton_subset_iff.mpr hz)
      rw [← heq]; exact isOpen_interior
    have hclopen : IsClopen ({.apex} : Set (CorkscrewDispersionTree B)) :=
      ⟨isClosed_singleton, hopen⟩
    have hpre := (inferInstance : PreconnectedSpace (CorkscrewDispersionTree B))
    rcases isClopen_iff.mp hclopen with h0 | huniv'
    · exact (singleton_nonempty _).ne_empty h0
    · obtain ⟨w, hwz⟩ := exists_ne (CorkscrewDispersionTree.apex : (CorkscrewDispersionTree B))
      exact hwz (huniv'.symm ▸ trivial : w ∈ ({.apex} : Set (CorkscrewDispersionTree B)))
  let y₀ : DeletedTychonoffPlank :=
    ⟨(((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)), fun h ↦
      OnePoint.coe_ne_infty (0 : ℕ) (congrArg Prod.snd h)⟩
  have hbase : IsMeagre (range (base (B := B))) := by
    refine (isNowhereDense_of_closed_interior_empty
      (isClosedEmbedding_base (B := B)).isClosed_range ?_).isMeagre
    ext z; simp only [mem_empty_iff_false, iff_false]; intro hz
    obtain ⟨b, rfl⟩ := interior_subset hz
    have hopen_copy : IsOpen (copy (Node.base b) ⁻¹'
        interior (range (base (B := B)))) :=
      isOpen_interior.preimage (CorkscrewDispersionTree.continuous_copy (Node.base b))
    have hraw : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
        (copy (Node.base b) ⁻¹' interior (range (base (B := B))))) :=
      isOpen_coinduced.mp hopen_copy
    obtain ⟨M, hM⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.1 hz
    obtain ⟨b', hb'⟩ := interior_subset (hM M le_rfl y₀)
    cases hb'
  refine (hapex.union hbase).union (isMeagre_iUnion fun n ↦ ?_)
  refine (isNowhereDense_of_closed_interior_empty
    (closedEmbedding_bandMap (B := B) n).isClosed_range ?_).isMeagre
  ext z; simp only [mem_empty_iff_false, iff_false]; intro hz
  obtain ⟨⟨p, y⟩, hpy⟩ := interior_subset hz
  let w : Node B := Node.child p (TychonoffCorkscrew.gluing.slot n y) y
  have hzw : copy w DoubleJones.Space.neg = z := hpy
  have hopen_copy : IsOpen (copy w ⁻¹'
      interior (range (bandMap (B := B) n))) :=
    isOpen_interior.preimage (CorkscrewDispersionTree.continuous_copy w)
  have hneg_mem : DoubleJones.Space.neg ∈
      copy w ⁻¹' interior (range (bandMap (B := B) n)) := by
    change copy w DoubleJones.Space.neg ∈ interior (range (bandMap (B := B) n))
    exact hzw.symm ▸ hz
  have hraw : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
      (copy w ⁻¹' interior (range (bandMap (B := B) n)))) :=
    isOpen_coinduced.mp hopen_copy
  obtain ⟨M, hM⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.1 hneg_mem
  let m : ℤ := min (M - 1) (n - 2)
  have hmM : m ≤ M := (min_le_left _ _).trans (by omega)
  obtain ⟨⟨p', y'⟩, heq⟩ := interior_subset (hM m hmM y₀)
  have hslot_eq : TychonoffCorkscrew.gluing.slot n y' = TychonoffCorkscrew.gluing.slot m y₀ ∧
      y' = y₀ := by
    have hnode : Node.child p' (TychonoffCorkscrew.gluing.slot n y') y' =
        Node.child w (TychonoffCorkscrew.gluing.slot m y₀) y₀ := by
      simpa only [Node.child.injEq, bandMap, copy, DoubleJones.Data.chart,
          DoubleJones.Data.quotient, CorkscrewDispersionTree.node.injEq] using heq
    exact ⟨(Node.child.inj hnode).2.1, (Node.child.inj hnode).2.2⟩
  have hnotH : y₀ ∉ TychonoffCorkscrew.gluing.H := fun hH ↦ OnePoint.coe_ne_infty (0 : ℕ) hH
  have hnotK : y₀ ∉ TychonoffCorkscrew.gluing.K := fun hK ↦
    OnePoint.coe_ne_infty (⊥ : OmegaOne) hK
  have hsm : TychonoffCorkscrew.gluing.slot m y₀ = m := by
    simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
  have hsn : TychonoffCorkscrew.gluing.slot n y₀ = n := by
    simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
  have hmn : m ≤ n - 2 := min_le_right _ _
  rw [hslot_eq.2, hsn, hsm] at hslot_eq
  omega

/-- The nodes whose root lies in an open set form an open set. -/
theorem isOpen_baseHull {A : Set B} (hA : IsOpen A) :
    IsOpen (CorkscrewDispersionTree.baseHull A) := by
  refine CorkscrewDispersionTree.isOpen_iff.mpr
    ⟨by simpa [base, CorkscrewDispersionTree.baseHull, Node.root] using hA, fun w ↦ ?_⟩
  by_cases hw : w.root ∈ A
  · have hpre : copy w ⁻¹' CorkscrewDispersionTree.baseHull A = {DoubleJones.Space.pos}ᶜ := by
      ext t
      cases t <;> simp [copy, CorkscrewDispersionTree.baseHull, Node.root, hw]
    rw [hpre]
    exact isOpen_compl_singleton
  · have hpre : copy w ⁻¹' CorkscrewDispersionTree.baseHull A = ∅ := by
      ext t
      cases t <;> simp [copy, CorkscrewDispersionTree.baseHull, Node.root, hw]
    rw [hpre]
    exact isOpen_empty

variable {B} in
/-- If `B` does not satisfy the countable chain condition, then neither does the corkscrew
dispersion tree over `B`. -/
theorem not_ccc_tree
    (hB : ¬∀ S : Set (Set B), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ¬∀ S : Set (Set (CorkscrewDispersionTree B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  refine fun hX ↦ hB fun S hS hd ↦ ?_
  have hf : Function.Injective (CorkscrewDispersionTree.baseHull (B := B)) := fun s t h ↦ by
    simpa [base, CorkscrewDispersionTree.baseHull, Node.root, preimage] using
      congrArg (fun U ↦ base ⁻¹' U) h
  refine countable_of_injective_of_countable_image hf.injOn
    (hX (CorkscrewDispersionTree.baseHull '' S) ?_ ?_)
  · rintro _ ⟨s, hsS, rfl⟩
    obtain ⟨b, hb⟩ := (hS s hsS).2
    exact ⟨isOpen_baseHull B (hS s hsS).1, base b, hb⟩
  · rintro _ ⟨s, hsS, rfl⟩ _ ⟨t, htS, rfl⟩ hne
    have hst : s ≠ t := fun h ↦ hne (h ▸ rfl)
    refine disjoint_left.2 fun x hx hy ↦ ?_
    cases x with
    | apex => exact hx
    | node w => exact disjoint_left.1 (hd hsS htS hst) hx hy

omit [TopologicalSpace B] in
/-- The corkscrew dispersion tree over a space of cardinality at most the continuum has cardinality
at most the continuum. -/
theorem mk_tree_le (hB : #B ≤ 𝔠) : #(CorkscrewDispersionTree B) ≤ 𝔠 := by
  have hO : #(OnePoint OmegaOne) ≤ 𝔠 := by
    rw [show #(OnePoint OmegaOne) = #(Option OmegaOne) from rfl, Cardinal.mk_option]
    refine Cardinal.add_le_of_le Cardinal.aleph0_le_continuum ?_
      (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
    have h : #OmegaOne = Cardinal.aleph 1 := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact h.trans_le Cardinal.aleph_one_le_continuum
  have hN : #(OnePoint ℕ) ≤ 𝔠 :=
    (Cardinal.mk_le_aleph0 (α := Option ℕ)).trans Cardinal.aleph0_le_continuum
  have hP : #(ℤ × DeletedTychonoffPlank) ≤ 𝔠 := by
    rw [← Cardinal.mul_def]
    refine (mul_le_mul' (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum)
      ((Cardinal.mk_subtype_le _).trans ?_)).trans Cardinal.continuum_mul_self.le
    rw [← Cardinal.mul_def]
    exact (mul_le_mul' hO hN).trans Cardinal.continuum_mul_self.le
  have hL : #(List (ℤ × DeletedTychonoffPlank)) ≤ 𝔠 :=
    (Cardinal.mk_list_le_max _).trans (max_le Cardinal.aleph0_le_continuum hP)
  -- Every node is coded by its root and the list of its steps.
  let code (q : B × List (ℤ × DeletedTychonoffPlank)) : Node B :=
    q.2.foldr (fun z w ↦ .child w z.1 z.2) (.base q.1)
  have hcode : Function.Surjective code := fun w ↦ by
    induction w with
    | base b => exact ⟨(b, []), rfl⟩
    | child w k y ih =>
      obtain ⟨⟨b, l⟩, hl⟩ := ih
      exact ⟨(b, (k, y) :: l), congrArg (fun v ↦ Node.child v k y) hl⟩
  have hNode : #(Node B) ≤ 𝔠 := by
    refine (Cardinal.mk_le_of_surjective hcode).trans ?_
    rw [← Cardinal.mul_def]
    exact (mul_le_mul' hB hL).trans Cardinal.continuum_mul_self.le
  let e (x : Option (Node B)) : CorkscrewDispersionTree B := x.elim .apex .node
  have he : Function.Surjective e := fun
    | .apex => ⟨none, rfl⟩
    | .node w => ⟨some w, rfl⟩
  refine (Cardinal.mk_le_of_surjective he).trans ?_
  rw [Cardinal.mk_option]
  exact Cardinal.add_le_of_le Cardinal.aleph0_le_continuum hNode
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)

end Tree

end TopologyByExample.CondensationLaws
