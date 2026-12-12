/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import Mathlib.Topology.CWComplex.Classical.Subcomplex

/-!
# CW structures on disjoint sums

A clopen part of a CW-complex is a subcomplex, since every closed cell
is connected. Conversely two disjoint closed complexes can be combined.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Metric

universe u

namespace TopologyByExample.CWComplexes

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem carry {A : Set X} {B : Set Y} [T2Space X] [cw : CWComplex A] (hB : IsClosed B)
    (f : C(X, Y)) (g : C(Y, X)) (hf : MapsTo f A B) (hg : MapsTo g B A)
    (hl : LeftInvOn g f A) (hr : LeftInvOn f g B) : Nonempty (CWComplex B) := by
  have hs (n) (i : cw.cell n) : (cw.map n i).target ⊆ A := by
    rw [← (cw.map n i).image_source_eq_target, cw.source_eq]
    exact CWComplex.openCell_subset_complex (C := A) n i
  let F (n) (i : cw.cell n) : PartialEquiv (Fin n → ℝ) Y := {
    toFun := f ∘ cw.map n i
    invFun := (cw.map n i).symm ∘ g
    source := (cw.map n i).source
    target := f '' (cw.map n i).target
    map_source' := fun x hx ↦ ⟨_,(cw.map n i).map_source hx,rfl⟩
    map_target' := by
      rintro _ ⟨x,hx,rfl⟩
      rw [Function.comp_apply, hl (hs n i hx)]
      exact (cw.map n i).map_target hx
    left_inv' := by
      intro x hx
      simp only [Function.comp_apply, hl (hs n i ((cw.map n i).map_source hx)),
        (cw.map n i).left_inv hx]
    right_inv' := by
      rintro _ ⟨x,hx,rfl⟩
      simp only [Function.comp_apply, hl (hs n i hx), (cw.map n i).right_inv hx]
  }
  have img (n) (i : cw.cell n) (s) : F n i '' s = f '' (cw.map n i '' s) :=
    (image_image f (cw.map n i) s).symm
  refine ⟨⟨cw.cell,F,cw.source_eq, fun n i ↦ f.continuous.comp_continuousOn
    (cw.continuousOn n i), ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro n i
    refine (cw.continuousOn_symm n i).comp g.continuous.continuousOn ?_
    rintro _ ⟨x,hx,rfl⟩
    rwa [hl (hs n i hx)]
  · intro a ha b hb hne
    change Disjoint (F a.1 a.2 '' _) (F b.1 b.2 '' _)
    rw [img,img,disjoint_left]
    rintro _ ⟨x,hx,rfl⟩ ⟨y,hy,he⟩
    have hyx : y = x := hl.injOn
      (CWComplex.openCell_subset_complex (C := A) b.1 b.2 hy)
      (CWComplex.openCell_subset_complex (C := A) a.1 a.2 hx) he
    exact disjoint_left.mp (cw.pairwiseDisjoint' ha hb hne) hx (hyx ▸ hy)
  · intro n i
    obtain ⟨J,hJ⟩ := cw.mapsTo' n i
    refine ⟨J, fun x hx ↦ ?_⟩
    have hm := hJ hx
    simp only [mem_iUnion,exists_prop] at hm ⊢
    obtain ⟨m,hmi,j,hj,y,hy,he⟩ := hm
    exact ⟨m,hmi,j,hj,y,hy,congrArg f he⟩
  · intro S hS h
    have hc : IsClosed (A ∩ f ⁻¹' S) := by
      refine cw.closed' _ inter_subset_left fun n i ↦ ?_
      simp_rw [img] at h
      have he : (A ∩ f ⁻¹' S) ∩ (cw.map n i '' closedBall 0 1) =
          A ∩ f ⁻¹' (S ∩ f '' (cw.map n i '' closedBall 0 1)) := by
        ext x
        refine ⟨fun hx ↦ ⟨hx.1.1,hx.1.2,_,hx.2,rfl⟩, ?_⟩
        rintro ⟨hx,hs',y,hy,he⟩
        have hyx := hl.injOn (CWComplex.closedCell_subset_complex (C := A) n i hy) hx he
        exact ⟨⟨hx,hs'⟩,hyx ▸ hy⟩
      rw [he]
      exact (CWComplex.isClosed (C := A)).inter ((h n i).preimage f.continuous)
    have he : S = B ∩ g ⁻¹' (A ∩ f ⁻¹' S) := by
      ext y
      constructor
      · intro hy
        exact ⟨hS hy, hg (hS hy), show f (g y) ∈ S by rwa [hr (hS hy)]⟩
      · rintro ⟨hy,_,hs'⟩
        change f (g y) ∈ S at hs'
        rwa [hr hy] at hs'
    rw [he]
    exact hB.inter (hc.preimage g.continuous)
  · simp_rw [img]
    rw [← image_iUnion₂, cw.union']
    exact Subset.antisymm hf.image_subset (fun y hy ↦ ⟨g y,hg hy,hr hy⟩)


private theorem restrict_clopen [T2Space X] [cw : CWComplex (univ : Set X)]
    {A : Set X} (ha : IsClopen A) : Nonempty (CWComplex A) := by
  let I (n) := {j : cw.cell n | cw.map n j '' closedBall 0 1 ⊆ A}
  have hcov : (⋃ n, ⋃ j : I n, CWComplex.openCell (C := (univ : Set X)) n j.val) = A := by
    apply Subset.antisymm
    · exact iUnion₂_subset fun n j ↦
        (CWComplex.openCell_subset_closedCell (C := (univ : Set X)) n j.val).trans j.property
    · intro x hx
      have hu := CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
      obtain ⟨n,i,hi⟩ := mem_iUnion₂.mp (hu.symm.subset (mem_univ x))
      have hp := (convex_closedBall (0 : Fin n → ℝ) 1).isPreconnected.image
        _ (cw.continuousOn n i)
      have hj : i ∈ I n := hp.subset_isClopen ha
        ⟨x,CWComplex.openCell_subset_closedCell (C := (univ : Set X)) n i hi,hx⟩
      exact mem_iUnion₂.mpr ⟨n,⟨i,hj⟩,hi⟩
  let E := CWComplex.Subcomplex.mk' univ A I (fun _ j ↦ j.property) hcov
  exact ⟨inferInstanceAs (CWComplex (E : Set X))⟩

private theorem merge {A B : Set X} [cw : CWComplex A] [dw : CWComplex B]
    (hd : Disjoint A B) : Nonempty (CWComplex (A ∪ B)) := by
  classical
  let F (n) := Sum.elim (cw.map n) (dw.map n)
  refine ⟨⟨fun n ↦ cw.cell n ⊕ dw.cell n,F,?_,?_,?_,?_,?_,?_,?_⟩⟩
  · rintro n (i|i)
    · exact cw.source_eq n i
    · exact dw.source_eq n i
  · rintro n (i|i)
    · exact cw.continuousOn n i
    · exact dw.continuousOn n i
  · rintro n (i|i)
    · exact cw.continuousOn_symm n i
    · exact dw.continuousOn_symm n i
  · rintro ⟨n,i|i⟩ _ ⟨m,j|j⟩ _ hne
    · exact cw.pairwiseDisjoint' (mem_univ ⟨n,i⟩) (mem_univ ⟨m,j⟩)
        (fun h ↦ hne (congrArg (fun p : Σ k, cw.cell k ↦
          (⟨p.1,.inl p.2⟩ : Σ k, cw.cell k ⊕ dw.cell k)) h))
    · exact hd.mono (CWComplex.openCell_subset_complex (C := A) n i)
        (CWComplex.openCell_subset_complex (C := B) m j)
    · exact hd.symm.mono (CWComplex.openCell_subset_complex (C := B) n i)
        (CWComplex.openCell_subset_complex (C := A) m j)
    · exact dw.pairwiseDisjoint' (mem_univ ⟨n,i⟩) (mem_univ ⟨m,j⟩)
        (fun h ↦ hne (congrArg (fun p : Σ k, dw.cell k ↦
          (⟨p.1,.inr p.2⟩ : Σ k, cw.cell k ⊕ dw.cell k)) h))
  · rintro n (i|i)
    · obtain ⟨J,hJ⟩ := cw.mapsTo' n i
      refine ⟨fun m ↦ (J m).image Sum.inl, fun x hx ↦ ?_⟩
      have he := hJ hx
      simp only [mem_iUnion,exists_prop] at he ⊢
      obtain ⟨m,hm,j,hj,h⟩ := he
      exact ⟨m,hm,.inl j,Finset.mem_image.mpr ⟨j,hj,rfl⟩,h⟩
    · obtain ⟨J,hJ⟩ := dw.mapsTo' n i
      refine ⟨fun m ↦ (J m).image Sum.inr, fun x hx ↦ ?_⟩
      have he := hJ hx
      simp only [mem_iUnion,exists_prop] at he ⊢
      obtain ⟨m,hm,j,hj,h⟩ := he
      exact ⟨m,hm,.inr j,Finset.mem_image.mpr ⟨j,hj,rfl⟩,h⟩
  · intro S hS h
    have hA : IsClosed (S ∩ A) := by
      refine cw.closed' _ inter_subset_right fun n i ↦ ?_
      erw [inter_assoc, inter_eq_self_of_subset_right
        (CWComplex.closedCell_subset_complex (C := A) n i)]
      exact h n (.inl i)
    have hB : IsClosed (S ∩ B) := by
      refine dw.closed' _ inter_subset_right fun n i ↦ ?_
      erw [inter_assoc, inter_eq_self_of_subset_right
        (CWComplex.closedCell_subset_complex (C := B) n i)]
      exact h n (.inr i)
    simpa only [← inter_union_distrib_left, inter_eq_self_of_subset_left hS] using hA.union hB
  · simp only [iUnion_sum, iUnion_union_distrib, F, Sum.elim_inl, Sum.elim_inr,
      cw.union', dw.union']


/-- Every discrete space is a CW-complex concentrated in dimension zero. -/
theorem discrete_cwComplexSpace [DiscreteTopology X] : CWComplexSpace X :=
  ⟨inferInstance,⟨CWComplex.OfDiscreteClosed DiscreteTopology.isDiscrete isClosed_univ⟩⟩

private theorem summand_iff (i : C(X, Y)) (r : C(Y, X)) (hi : IsClopen (range i))
    (hl : Function.LeftInverse r i) [T2Space X] [T2Space Y] :
    CWComplexSpace X ↔ Nonempty (CWComplex (range i)) := by
  have hr : LeftInvOn i r (range i) := by
    rintro _ ⟨x,rfl⟩
    rw [hl x]
  have h : MapsTo i univ (range i) := fun x _ ↦ ⟨x,rfl⟩
  constructor
  · intro hx
    obtain ⟨cw⟩ := hx.cw
    exact carry hi.1 i r h (mapsTo_univ _ _) (fun x _ ↦ hl x) hr
  · rintro ⟨cw⟩
    exact ⟨inferInstance,carry isClosed_univ r i (mapsTo_univ _ _) h hr (fun x _ ↦ hl x)⟩

/-- A disjoint sum is a CW-complex exactly when each summand is. -/
theorem sum_cwComplexSpace_iff :
    CWComplexSpace (X ⊕ Y) ↔ CWComplexSpace X ∧ CWComplexSpace Y := by
  rcases isEmpty_or_nonempty X with hx | hx
  · rw [Homeomorph.cwComplexSpace_iff (Homeomorph.emptySum Y X)]
    exact ⟨fun h ↦ ⟨discrete_cwComplexSpace,h⟩,And.right⟩
  rcases isEmpty_or_nonempty Y with hy | hy
  · rw [Homeomorph.cwComplexSpace_iff (Homeomorph.sumEmpty X Y)]
    exact ⟨fun h ↦ ⟨h,discrete_cwComplexSpace⟩,And.left⟩
  obtain ⟨x⟩ := hx
  obtain ⟨y⟩ := hy
  let A := range (Sum.inl : X → X ⊕ Y)
  let B := range (Sum.inr : Y → X ⊕ Y)
  have hA [T2Space X] [T2Space (X ⊕ Y)] : CWComplexSpace X ↔ Nonempty (CWComplex A) :=
    summand_iff ⟨Sum.inl,continuous_inl⟩
      ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
      isClopen_range_inl (fun _ ↦ rfl)
  have hB [T2Space Y] [T2Space (X ⊕ Y)] : CWComplexSpace Y ↔ Nonempty (CWComplex B) :=
    summand_iff ⟨Sum.inr,continuous_inr⟩
      ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
      isClopen_range_inr (fun _ ↦ rfl)
  constructor
  · intro h
    have := h.t2
    have : T2Space X :=
      (IsClosedEmbedding.inl (X := X) (Y := Y)).isEmbedding.t2Space
    have : T2Space Y :=
      (IsClosedEmbedding.inr (X := X) (Y := Y)).isEmbedding.t2Space
    obtain ⟨cw⟩ := h.cw
    exact ⟨hA.mpr (restrict_clopen isClopen_range_inl),
      hB.mpr (restrict_clopen isClopen_range_inr)⟩
  · rintro ⟨hx,hy⟩
    have := hx.t2
    have := hy.t2
    obtain ⟨cw⟩ := hA.mp hx
    obtain ⟨dw⟩ := hB.mp hy
    have hd : Disjoint A B := by
      rw [disjoint_left]
      rintro _ ⟨a,rfl⟩ ⟨b,he⟩
      cases he
    have hu : A ∪ B = univ := eq_univ_of_forall (Sum.rec
      (fun a ↦ Or.inl ⟨a,rfl⟩) (fun b ↦ Or.inr ⟨b,rfl⟩))
    exact ⟨inferInstance,hu ▸ merge hd⟩

end TopologyByExample.CWComplexes
