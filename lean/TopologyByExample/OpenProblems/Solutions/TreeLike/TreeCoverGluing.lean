/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCoverMerge
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Separation.Basic

/-!
# One-point gluing of spaces with tree covers

`hasTreeCovers_union`: in a `T1` space, if two closed sets `A` and `B` meet in exactly one point
`p` and each has tree covers, then so does `A ∪ B`. This is an elementary fact, not
claimed as new.

Given a finite open cover of `A ∪ B`, fix a member containing `p` and remove `p` from all the
other members (possible because points are closed). Refine the traces of this cover on `A` and on
`B` by tree covers, and use the merge lemma so that `p` lies in exactly one member of each
(`exists_treeCover_trace_unique_mem`); those members lie in the chosen member of the cover. A
member of one side not containing `p` meets no member of the other side, so the family of all
members has as nerve the two trees joined by an edge between the two members containing `p`;
merging those two members gives a tree cover of `A ∪ B`. Openness in `A ∪ B` is checked through
the closedness of `A` and `B` (`isOpen_image_inclusion`, `isOpen_union_image_inclusion`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike

variable {K : Type*} [TopologicalSpace K]

/-- One side of the gluing: a finite open cover of `S ⊇ A` in which only the member `i₀` contains
`p ∈ A` has its trace on `A` refined by a tree cover in which `p` lies in exactly one member,
and that member lies in the trace of `W i₀`. -/
theorem exists_treeCover_trace_unique_mem {A S : Set K} (hAS : A ⊆ S) (hTA : HasTreeCovers A)
    {n : ℕ} {W : Fin n → Set S} (hWo : ∀ i, IsOpen (W i)) (hWc : ⋃ i, W i = univ) {p : K}
    (hpA : p ∈ A) {i₀ : Fin n} (hWp : ∀ i, (⟨p, hAS hpA⟩ : S) ∈ W i → i = i₀) :
    ∃ (κ : Type) (_ : Fintype κ) (U : κ → Set A) (a : κ), IsTreeCover (nerveGraph U) U ∧
      (∀ j, ∃ i, U j ⊆ inclusion hAS ⁻¹' W i) ∧ U a ⊆ inclusion hAS ⁻¹' W i₀ ∧
      (⟨p, hpA⟩ : A) ∈ U a ∧ ∀ j, (⟨p, hpA⟩ : A) ∈ U j → j = a := by
  obtain ⟨ι, hι, G, U, hT, hR⟩ := hTA n (fun i ↦ inclusion hAS ⁻¹' W i)
    (fun i ↦ (hWo i).preimage (continuous_inclusion hAS))
    (by rw [← preimage_iUnion, hWc, preimage_univ])
  obtain ⟨κ, hκ, G', U', hT', hR', a, ha, hau⟩ := exists_treeCover_unique_mem hT ⟨p, hpA⟩
  have hG' := eq_nerveGraph_of_isTreeCover hT'
  subst hG'
  have hR2 : ∀ j, ∃ i, U' j ⊆ inclusion hAS ⁻¹' W i := by
    intro j
    obtain ⟨i, hi | hi⟩ := hR' j
    · obtain ⟨i', hi'⟩ := hR i
      exact ⟨i', hi.trans hi'⟩
    · refine ⟨i₀, hi.trans (iUnion₂_subset fun i' hi' ↦ ?_)⟩
      obtain ⟨i'', hi''⟩ := hR i'
      have h := hWp i'' (hi'' hi')
      subst h
      exact hi''
  refine ⟨κ, hκ, U', a, hT', hR2, ?_, ha, hau⟩
  obtain ⟨i, hi⟩ := hR2 a
  have h := hWp i (hi ha)
  subst h
  exact hi

/-- A relatively open subset of `A` that avoids the closed set `B` is open in any `S` with
`A ⊆ S ⊆ A ∪ B`. -/
theorem isOpen_image_inclusion {A B S : Set K} (hAS : A ⊆ S) (hS : S ⊆ A ∪ B)
    (hB : IsClosed B) {U : Set A} (hU : IsOpen U) (hUB : ∀ y ∈ U, (y : K) ∉ B) :
    IsOpen (inclusion hAS '' U) := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  convert (hO.inter hB.isOpen_compl).preimage continuous_subtypeVal using 1
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨hy, hUB y hy⟩
  · rintro ⟨hxO, hxB⟩
    have hxA : (x : K) ∈ A := (hS x.property).resolve_right hxB
    exact ⟨⟨x, hxA⟩, hxO, rfl⟩

/-- If closed sets `A` and `B` meet only in `p`, the union of a relatively open subset of `A`
and a relatively open subset of `B`, both containing `p`, is open in `A ∪ B`. -/
theorem isOpen_union_image_inclusion {A B S : Set K} (hAS : A ⊆ S) (hBS : B ⊆ S)
    (hS : S ⊆ A ∪ B) (hA : IsClosed A) (hB : IsClosed B) {p : K}
    (hAB : ∀ x ∈ A, x ∈ B → x = p) (hpA : p ∈ A) (hpB : p ∈ B) {U : Set A} {V : Set B}
    (hU : IsOpen U) (hV : IsOpen V) (hpU : (⟨p, hpA⟩ : A) ∈ U) (hpV : (⟨p, hpB⟩ : B) ∈ V) :
    IsOpen (inclusion hAS '' U ∪ inclusion hBS '' V) := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨P, hP, rfl⟩ := isOpen_induced_iff.mp hV
  convert ((hO.union hA.isOpen_compl).inter (hP.union hB.isOpen_compl)).preimage
    continuous_subtypeVal using 1
  ext x
  constructor
  · rintro (⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩)
    · refine ⟨Or.inl hy, ?_⟩
      by_cases hyB : (y : K) ∈ B
      · left
        change (y : K) ∈ P
        rw [hAB y y.property hyB]
        exact hpV
      · exact Or.inr hyB
    · refine ⟨?_, Or.inl hy⟩
      by_cases hyA : (y : K) ∈ A
      · left
        change (y : K) ∈ O
        rw [hAB y hyA y.property]
        exact hpU
      · exact Or.inr hyA
  · rintro ⟨h1, h2⟩
    rcases hS x.property with hxA | hxB
    · exact Or.inl ⟨⟨x, hxA⟩, h1.resolve_right (not_not.mpr hxA), rfl⟩
    · exact Or.inr ⟨⟨x, hxB⟩, h2.resolve_right (not_not.mpr hxB), rfl⟩

/-- One-point gluing: in a `T1` space, the union of two closed sets meeting in exactly one point
has tree covers if each of the two sets has tree covers. -/
theorem hasTreeCovers_union [T1Space K] {A B : Set K} (hA : IsClosed A) (hB : IsClosed B)
    {p : K} (hAB : A ∩ B = {p}) (hTA : HasTreeCovers A) (hTB : HasTreeCovers B) :
    HasTreeCovers ↥(A ∪ B) := by
  classical
  have hpAB : p ∈ A ∩ B := hAB ▸ mem_singleton p
  obtain ⟨hpA, hpB⟩ := hpAB
  have hAB' : ∀ x ∈ A, x ∈ B → x = p := fun x hxA hxB ↦ by
    have hx : x ∈ A ∩ B := ⟨hxA, hxB⟩
    rwa [hAB] at hx
  have hAS : A ⊆ A ∪ B := subset_union_left
  have hBS : B ⊆ A ∪ B := subset_union_right
  intro n W hWo hWc
  let pS : ↥(A ∪ B) := ⟨p, hAS hpA⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hWc ▸ mem_univ pS : pS ∈ ⋃ i, W i)
  let W' : Fin n → Set ↥(A ∪ B) := fun i ↦ if i = i₀ then W i else W i \ {pS}
  have hW'0 : W' i₀ = W i₀ := by simp [W']
  have hW'1 : ∀ i, i ≠ i₀ → W' i = W i \ {pS} := fun i h ↦ by simp [W', h]
  have hW'o : ∀ i, IsOpen (W' i) := by
    intro i
    by_cases h : i = i₀
    · rw [h, hW'0]
      exact hWo i₀
    · rw [hW'1 i h]
      exact (hWo i).sdiff isClosed_singleton
  have hW'c : ⋃ i, W' i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x = pS
    · subst hx
      exact mem_iUnion.mpr ⟨i₀, by rw [hW'0]; exact hi₀⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hWc ▸ mem_univ x : x ∈ ⋃ i, W i)
      refine mem_iUnion.mpr ⟨i, ?_⟩
      by_cases h : i = i₀
      · rw [h, hW'0]
        exact h ▸ hi
      · rw [hW'1 i h]
        exact ⟨hi, hx⟩
  have hW'p : ∀ i, pS ∈ W' i → i = i₀ := by
    intro i hi
    by_contra h
    rw [hW'1 i h] at hi
    exact hi.2 rfl
  have hW'W : ∀ i, W' i ⊆ W i := by
    intro i
    by_cases h : i = i₀
    · rw [h, hW'0]
    · rw [hW'1 i h]
      exact sdiff_subset
  obtain ⟨κA, _, UA, a, hTA', hRA, hRAa, ha, hau⟩ :=
    exists_treeCover_trace_unique_mem hAS hTA hW'o hW'c hpA hW'p
  obtain ⟨κB, _, UB, b, hTB', hRB, hRBb, hb, hbu⟩ :=
    exists_treeCover_trace_unique_mem hBS hTB hW'o hW'c hpB hW'p
  have hpUA : ∀ j, ∀ y ∈ UA j, (y : K) ∈ B → j = a := by
    intro j y hy hyB
    have : y = ⟨p, hpA⟩ := Subtype.ext (hAB' y y.property hyB)
    rw [this] at hy
    exact hau j hy
  have hpUB : ∀ j, ∀ y ∈ UB j, (y : K) ∈ A → j = b := by
    intro j y hy hyA
    have : y = ⟨p, hpB⟩ := Subtype.ext (hAB' y hyA y.property)
    rw [this] at hy
    exact hbu j hy
  let F : κA ⊕ κB → Set ↥(A ∪ B) :=
    Sum.elim (fun j ↦ inclusion hAS '' UA j) (fun j ↦ inclusion hBS '' UB j)
  have hcross : ∀ i j, (inclusion hAS '' UA i ∩ inclusion hBS '' UB j).Nonempty →
      i = a ∧ j = b := by
    rintro i j ⟨x, ⟨y, hy, rfl⟩, ⟨z, hz, hzy⟩⟩
    have hyz : (z : K) = y := congrArg Subtype.val hzy
    have hyB : (y : K) ∈ B := by
      rw [← hyz]
      exact z.property
    have hzA : (z : K) ∈ A := by
      rw [hyz]
      exact y.property
    exact ⟨hpUA i y hy hyB, hpUB j z hz hzA⟩
  have hpF : (inclusion hAS '' UA a ∩ inclusion hBS '' UB b).Nonempty :=
    ⟨pS, ⟨⟨p, hpA⟩, ha, rfl⟩, ⟨⟨p, hpB⟩, hb, rfl⟩⟩
  have hFT : (nerveGraph F).IsTree := isTree_nerveGraph_sumElim
    (by rw [nerveGraph_image (inclusion_injective hAS)]; exact hTA'.isTree)
    (by rw [nerveGraph_image (inclusion_injective hBS)]; exact hTB'.isTree) hpF hcross
  have hF3 : NoTripleMeets F := noTripleMeets_sumElim
    (noTripleMeets_image (inclusion_injective hAS) hTA'.inter_inter_eq_empty)
    (noTripleMeets_image (inclusion_injective hBS) hTB'.inter_inter_eq_empty) hcross
  have hab : (Sum.inl a : κA ⊕ κB) ≠ .inr b := Sum.inl_ne_inr
  refine ⟨{k // k ≠ Sum.inr b}, inferInstance, nerveGraph (mergeFam F hab), mergeFam F hab,
    isTreeCover_nerveGraph (isTree_nerveGraph_mergeFam hFT hab hpF) (fun k ↦ ?_)
      (mergeFam_nonempty hab ?_) ?_ (noTripleMeets_mergeFam hab hF3), fun k ↦ ?_⟩
  · rw [mergeFam_eq]
    split_ifs with hk
    · exact isOpen_union_image_inclusion hAS hBS subset_rfl hA hB hAB' hpA hpB
        (hTA'.isOpen a) (hTB'.isOpen b) ha hb
    · obtain ⟨i | j, hk'⟩ := k
      · exact isOpen_image_inclusion hAS subset_rfl hB (hTA'.isOpen i)
          fun y hy hyB ↦ hk (congrArg Sum.inl (hpUA i y hy hyB))
      · exact isOpen_image_inclusion hBS (fun x hx ↦ Or.symm hx) hA (hTB'.isOpen j)
          fun y hy hyA ↦ hk' (congrArg Sum.inr (hpUB j y hy hyA))
  · rintro (i | j)
    · exact (hTA'.nonempty i).image _
    · exact (hTB'.nonempty j).image _
  · rw [iUnion_mergeFam]
    refine eq_univ_of_forall fun x ↦ ?_
    rcases x.property with hxA | hxB
    · obtain ⟨j, hj⟩ := mem_iUnion.mp
        (hTA'.iUnion_eq ▸ mem_univ (⟨x, hxA⟩ : A) : (⟨x, hxA⟩ : A) ∈ ⋃ j, UA j)
      exact mem_iUnion.mpr ⟨.inl j, ⟨x, hxA⟩, hj, rfl⟩
    · obtain ⟨j, hj⟩ := mem_iUnion.mp
        (hTB'.iUnion_eq ▸ mem_univ (⟨x, hxB⟩ : B) : (⟨x, hxB⟩ : B) ∈ ⋃ j, UB j)
      exact mem_iUnion.mpr ⟨.inr j, ⟨x, hxB⟩, hj, rfl⟩
  · rw [mergeFam_eq]
    split_ifs with hk
    · exact ⟨i₀, union_subset (image_subset_iff.mpr (hRAa.trans (preimage_mono (hW'W i₀))))
        (image_subset_iff.mpr (hRBb.trans (preimage_mono (hW'W i₀))))⟩
    · obtain ⟨i | j, hk'⟩ := k
      · obtain ⟨r, hr⟩ := hRA i
        exact ⟨r, image_subset_iff.mpr (hr.trans (preimage_mono (hW'W r)))⟩
      · obtain ⟨r, hr⟩ := hRB j
        exact ⟨r, image_subset_iff.mpr (hr.trans (preimage_mono (hW'W r)))⟩

end TopologyByExample.TreeLike
