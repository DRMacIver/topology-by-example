/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.RadialInterval

/-!
# A CW structure on the radial interval topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

open CWManifolds RadialInterval Metric

private theorem vertex (cw : CWComplex (univ : Set ℝ)) : Nonempty (cw.cell 0) := by
  obtain ⟨n,i,_⟩ := mem_iUnion₂.mp (cw.union'.symm.subset (mem_univ 0))
  suffices ∀ n, cw.cell n → Nonempty (cw.cell 0) from this n i
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro j
    by_cases hm : m = 0
    · subst m; exact ⟨j⟩
    obtain ⟨_,x,hx,rfl⟩ := CWComplex.nonempty_cellFrontier (C := (univ : Set ℝ)) hm j
    obtain ⟨J,hJ⟩ := cw.mapsTo' m j
    have he := hJ hx
    simp only [mem_iUnion,exists_prop] at he
    obtain ⟨k,hk,a,_⟩ := he
    exact ih k hk a

private noncomputable def line (b : ℝ) (d : Slope) : ℝ → Wedge :=
  fun x ↦ Collapse.mk zeroSet (x - b,d)

private theorem cont_line (b : ℝ) (d : Slope) : Continuous (line b d) :=
  Collapse.continuous_mk.comp ((continuous_id.sub continuous_const).prodMk continuous_const)

private noncomputable def coord (b : ℝ) : Wedge → ℝ :=
  Quotient.lift (fun p : ℝ × Slope ↦ p.1 + b) fun p q h ↦ by
    rcases h with rfl | ⟨hp,hq⟩
    · rfl
    · rw [mem_zeroSet] at hp hq
      rw [hp,hq]

private theorem cont_coord (b : ℝ) : Continuous (coord b) :=
  Collapse.isQuotientMap_mk.continuous_iff.2 (continuous_fst.add continuous_const)

private theorem coord_line (b : ℝ) (d : Slope) (x : ℝ) : coord b (line b d x) = x :=
  sub_add_cancel x b

private theorem closed_lines {S : Set Wedge} (b : ℝ)
    (h : ∀ d, IsClosed (line b d ⁻¹' S)) : IsClosed S := by
  rw [← Collapse.isQuotientMap_mk.isClosed_preimage, ← isOpen_compl_iff]
  have he : (Collapse.mk zeroSet ⁻¹' S)ᶜ =
      ⋃ d, ((fun t : ℝ ↦ t + b) ⁻¹' (line b d ⁻¹' S)ᶜ) ×ˢ {d} := by
    ext ⟨t,d⟩
    simp [line]
  rw [he]
  exact isOpen_iUnion fun d ↦ ((h d).isOpen_compl.preimage
    (continuous_id.add continuous_const)).prod (isOpen_discrete _)

private theorem wedge_cw : CWComplexSpace Wedge := by
  classical
  have := wedge_props.1
  have := wedge_props.2.1
  obtain ⟨cw⟩ := realLine_cwComplexSpace.cw
  obtain ⟨a⟩ := vertex cw
  let b := cw.map 0 a 0
  have hzero (n) (i : cw.cell n) (h : b ∈ cw.map n i '' ball 0 1) : n = 0 := by
    by_contra hn
    exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ ⟨n,i⟩) (mem_univ ⟨0,a⟩)
      (fun he ↦ hn (congrArg Sigma.fst he))) h ⟨0,mem_ball_self one_pos,rfl⟩
  let I (n) := {p : Slope × cw.cell n // b ∈ cw.map n p.2 '' ball 0 1 → p.1 = .vertical}
  let idx (n) (d : Slope) (i : cw.cell n) : I n :=
    ⟨(if b ∈ cw.map n i '' ball 0 1 then .vertical else d,i), fun h ↦ ite_eq_left h⟩
  let F (n) (p : I n) : PartialEquiv (Fin n → ℝ) Wedge := {
    toFun := line b p.val.1 ∘ cw.map n p.val.2
    invFun := (cw.map n p.val.2).symm ∘ coord b
    source := (cw.map n p.val.2).source
    target := line b p.val.1 '' (cw.map n p.val.2).target
    map_source' := fun x hx ↦ ⟨_,(cw.map n p.val.2).map_source hx,rfl⟩
    map_target' := by
      rintro _ ⟨x,hx,rfl⟩
      rw [Function.comp_apply, coord_line]
      exact (cw.map n p.val.2).map_target hx
    left_inv' := by
      intro x hx
      simp only [Function.comp_apply, coord_line,(cw.map n p.val.2).left_inv hx]
    right_inv' := by
      rintro _ ⟨x,hx,rfl⟩
      simp only [Function.comp_apply,coord_line,(cw.map n p.val.2).right_inv hx]
  }
  have hF (n) (d : Slope) (i : cw.cell n) (x) :
      F n (idx n d i) x = line b d (cw.map n i x) := by
    change line b (if b ∈ cw.map n i '' ball 0 1 then Slope.vertical else d)
      (cw.map n i x) = _
    split_ifs with h
    · obtain rfl := hzero n i h
      obtain ⟨y,_,hy⟩ := h
      rw [Subsingleton.elim x y,hy]
      exact Collapse.mk_eq_mk_of_mem (sub_self b) (sub_self b)
    · rfl
  refine ⟨inferInstance,⟨⟨I,F,fun n p ↦ cw.source_eq n p.val.2,
    fun n p ↦ (cont_line b p.val.1).comp_continuousOn (cw.continuousOn n p.val.2),
    ?_,?_,?_,?_,?_⟩⟩⟩
  · intro n p
    refine (cw.continuousOn_symm n p.val.2).comp (cont_coord b).continuousOn ?_
    rintro _ ⟨x,hx,rfl⟩
    rwa [coord_line]
  · rintro ⟨n,⟨⟨d,i⟩,hi⟩⟩ _ ⟨m,⟨⟨e,j⟩,hj⟩⟩ _ hn
    apply disjoint_left.mpr
    rintro _ ⟨x,hx,rfl⟩ ⟨y,hy,he⟩
    change line b e (cw.map m j y) = line b d (cw.map n i x) at he
    have eq := congrArg (coord b) he
    rw [coord_line,coord_line] at eq
    have hij : (⟨n,i⟩ : Σ k, cw.cell k) = ⟨m,j⟩ := by
      by_contra hh
      exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ ⟨n,i⟩) (mem_univ ⟨m,j⟩)
        hh) ⟨x,hx,rfl⟩ ⟨y,hy,eq⟩
    cases hij
    have hed : e = d := by
      rcases Collapse.mk_eq_mk_iff.mp he with h|⟨_,h⟩
      · exact congrArg Prod.snd h
      have hv : b ∈ cw.map n i '' ball 0 1 := ⟨x,hx,sub_eq_zero.mp h⟩
      exact (hj hv).trans (hi hv).symm
    subst e
    exact hn rfl
  · intro n p
    obtain ⟨J,hJ⟩ := cw.mapsTo' n p.val.2
    refine ⟨fun m ↦ (J m).image (idx m p.val.1), fun x hx ↦ ?_⟩
    have he := hJ hx
    simp only [mem_iUnion,exists_prop] at he ⊢
    obtain ⟨m,hm,j,hj,y,hy,he⟩ := he
    exact ⟨m,hm,idx m p.val.1 j,Finset.mem_image.mpr ⟨j,hj,rfl⟩,y,hy,
      (hF m p.val.1 j y).trans (congrArg (line b p.val.1) he)⟩
  · intro S _ hs
    refine closed_lines b fun d ↦ cw.closed' _ (subset_univ _) fun n i ↦ ?_
    have hh : F n (idx n d i) '' closedBall 0 1 =
        line b d '' (cw.map n i '' closedBall 0 1) := by
      rw [image_image,show (F n (idx n d i) : _ → _) =
        (fun x ↦ line b d (cw.map n i x)) from funext (hF n d i)]
    have ht := (hs n (idx n d i)).preimage (cont_line b d)
    rwa [preimage_inter,hh,preimage_image_eq _ (Function.LeftInverse.injective
      (show Function.LeftInverse (coord b) (line b d) from coord_line b d))] at ht
  · apply eq_univ_of_forall
    intro p
    obtain ⟨⟨x,d⟩,rfl⟩ := Collapse.surjective_mk p
    obtain ⟨n,i,y,hy,he⟩ := mem_iUnion₂.mp (cw.union'.symm.subset (mem_univ (x + b)))
    refine mem_iUnion₂.mpr ⟨n,idx n d i,y,hy,?_⟩
    rw [hF,he,line,add_sub_cancel_right]

/-- The radial interval topology is a CW-complex with the common origin as a vertex. -/
theorem radialInterval_cw : CWComplexSpace RadialInterval :=
  (Homeomorph.cwComplexSpace_iff homeomorphWedge).mpr wedge_cw

end TopologyByExample.CWComplexes
