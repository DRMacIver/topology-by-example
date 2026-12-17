/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedStage
public import TopologyByExample.Spaces.OmegaOne

/-!
# A transfinite sequence of compact resolutions

Realise each stage as the closure of the range of a parametrisation, padded
with zeroes in all later coordinates. This makes projections at limits
surjective by compactness, even though the parametrisations need not be continuous.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.Gated.Iteration

/-- Parameters for one stage. -/
abbrev Block := ℝ → I
/-- Initial coordinates and one block at each countable ordinal. -/
abbrev A := Block × (OmegaOne → Block)
/-- A rule prescribing the new coordinates at each stage. -/
abbrev Rule := OmegaOne → A → Block

variable {P Q R : Set OmegaOne} (f : Rule)

/-- Forget the blocks outside a given index set. -/
def cut (P : Set OmegaOne) (x : A) : A := by
  classical
  exact (x.1, fun i ↦ if i ∈ P then x.2 i else 0)

theorem cont (P : Set OmegaOne) : Continuous (cut P) := by
  classical
  refine continuous_fst.prodMk (continuous_pi fun i ↦ ?_)
  by_cases hi : i ∈ P
  · simpa [hi, Function.comp_def] using (continuous_apply i (A := fun _ : OmegaOne ↦ Block)).comp
      (continuous_snd (X := Block))
  simp [hi, continuous_const]

theorem cut_cut (h : Q ⊆ P) (x : A) : cut Q (cut P x) = cut Q x := by
  refine Prod.ext rfl (funext fun i ↦ ?_)
  by_cases hi : i ∈ Q
  · simp [cut, hi, h hi]
  simp [cut, hi]

/-- The compact prefix determined by the rule. -/
def K (f : Rule) (P : Set OmegaOne) : Set A :=
  closure (range fun x ↦ cut P (x.1, fun i ↦ f i x))

instance compact (P) : CompactSpace (K f P) :=
  isCompact_iff_compactSpace.mp isClosed_closure.isCompact

/-- Parametrisation of the prefix. -/
def param (P) (x : A) : K f P :=
  ⟨cut P (x.1, fun i ↦ f i x), subset_closure (mem_range_self x)⟩

theorem cut_image (h : Q ⊆ P) : cut Q '' K f P = K f Q := by
  apply Subset.antisymm
  · exact (image_closure_subset_closure_image (cont Q)).trans
      (closure_mono (by
        rw [← range_comp]
        simp only [Function.comp_def, cut_cut h]
        exact Subset.rfl))
  refine closure_minimal ?_ ((cont Q).isClosedMap _ isClosed_closure)
  rintro _ ⟨x,rfl⟩
  exact ⟨_, (param f P x).property, cut_cut h _⟩

theorem fixed (p : K f P) : cut P p.val = p.val := by
  refine closure_minimal ?_ (isClosed_eq (cont P) continuous_id) p.property
  rintro _ ⟨x,rfl⟩
  exact cut_cut Subset.rfl _

/-- Restriction to an earlier stage. -/
def restrict (h : Q ⊆ P) : C(K f P, K f Q) :=
  ⟨fun p ↦ ⟨cut Q p.val, cut_image f h ▸ (mem_image_of_mem (cut Q) p.property)⟩,
    ((cont Q).comp continuous_subtypeVal).subtype_mk _⟩

theorem onto (h : Q ⊆ P) : Function.Surjective (restrict f h) := by
  intro q
  obtain ⟨p,hp,he⟩ := (show q.val ∈ cut Q '' K f P by rw [cut_image f h]; exact q.property)
  exact ⟨⟨p,hp⟩, Subtype.ext he⟩

theorem restrict_comp (h : Q ⊆ P) (g : R ⊆ Q) (p : K f P) :
    restrict f g (restrict f h p) = restrict f (g.trans h) p := Subtype.ext (cut_cut g _)

theorem restrict_param (h : Q ⊆ P) (x : A) :
    restrict f h (param f P x) = param f Q x := Subtype.ext (cut_cut h _)

/-- The three inductive properties of each stage. -/
structure Good (f : Rule) (P : Set OmegaOne) : Prop where
  /-- Connectedness. -/
  conn : ConnectedSpace (K f P)
  /-- Local connectedness. -/
  loc : LocallyConnectedSpace (K f P)
  /-- Every completed earlier stage has connected fibers. -/
  mono : ∀ i, ∀ h : Iic i ⊆ P, HasConnectedFibers (restrict f h)
  /-- The projection to the initial block stage has connected fibers. -/
  mono_empty : HasConnectedFibers (restrict f (empty_subset P))
  /-- Preimages of locally connected subsets of the initial block remain locally connected. -/
  loc_preimage : ∀ M : Set Block, LocallyConnectedSpace M →
    LocallyConnectedSpace ↥((fun p : K f P ↦ p.val.1) ⁻¹' M)
  /-- Open sets can be reached with an open set of parameters. -/
  dense : ∀ U : Set (K f P), IsOpen U → U.Nonempty → (interior (param f P ⁻¹' U)).Nonempty

variable [Nonempty P] (lo : IsLowerSet P)
include lo

private theorem separate (p q : K f P)
    (e : ∀ i : P, restrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) p =
      restrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) q) : p = q := by
  apply Subtype.ext
  refine Prod.ext (congrArg (fun p : K f (Iic (Classical.arbitrary P).val) ↦ p.val.1)
    (e (Classical.arbitrary P))) ?_
  funext i
  by_cases hi : i ∈ P
  · have he := congrArg (fun p : K f (Iic i) ↦ p.val.2 i) (e ⟨i,hi⟩)
    simpa [restrict, cut] using he
  rw [← fixed f p, ← fixed f q]
  simp [cut, hi]

private theorem distinguish {U V : Set (K f P)} (hu : IsCompact U) (hv : IsCompact V)
    (hd : Disjoint U V) :
    ∃ i : P, ∀ x ∈ U, ∀ y ∈ V, restrict f
      (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) x ≠
      restrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) y := by
  let r (i : P) := restrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property)
  let W (i : P) := {p : K f P × K f P | r i p.1 ≠ r i p.2}
  have hw (i) : IsOpen (W i) := isOpen_ne_fun ((r i).continuous.comp continuous_fst)
    ((r i).continuous.comp continuous_snd)
  have cov : U ×ˢ V ⊆ ⋃ i, W i := by
    rintro ⟨x,y⟩ ⟨hx,hy⟩
    by_contra hn
    have he : x = y := separate f lo x y fun i ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨i,h⟩)
    exact disjoint_left.mp hd hx (he.symm ▸ hy)
  have hm : Monotone W := by
    intro i j hij p hp e
    exact hp ((restrict_comp f _ (Iic_subset_Iic.mpr (show i.val ≤ j.val from hij)) p.1).symm.trans
      ((congrArg (restrict f (Iic_subset_Iic.mpr (show i.val ≤ j.val from hij))) e).trans
        (restrict_comp f _ _ p.2)))
  obtain ⟨i,hi⟩ := (hu.prod hv).elim_directed_cover W hw cov hm.directed_le
  exact ⟨i,fun x hx y hy ↦ hi (show (x,y) ∈ U ×ˢ V from ⟨hx,hy⟩)⟩

private theorem connected_image {F : Set (K f P)} (hc : IsClosed F)
    (H : ∀ i : P, IsPreconnected
      (restrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) '' F)) :
    IsPreconnected F := by
  apply isPreconnected_closed_iff.mpr
  intro U V hu hv h hn hm
  by_contra he
  have hd : Disjoint (F ∩ U) (F ∩ V) :=
    disjoint_left.mpr fun x hx hy ↦ he ⟨x,hx.1,hx.2,hy.2⟩
  obtain ⟨i,hi⟩ := distinguish f lo (hc.inter hu).isCompact (hc.inter hv).isCompact hd
  let r := restrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property)
  have cov : r '' F ⊆ r '' (F ∩ U) ∪ r '' (F ∩ V) := by
    rw [← image_union, ← inter_union_distrib_left, inter_eq_self_of_subset_left h]
  obtain ⟨_,_,⟨x,hx,rfl⟩,y,hy,e⟩ := isPreconnected_closed_iff.mp (H i)
    _ _ (r.continuous.isClosedMap _ (hc.inter hu)) (r.continuous.isClosedMap _ (hc.inter hv))
    cov ((hn.image r).mono (subset_inter (image_mono inter_subset_left) Subset.rfl))
    ((hm.image r).mono (subset_inter (image_mono inter_subset_left) Subset.rfl))
  exact hi x hx y hy e.symm

/-- Earlier stages control connectedness, local connectedness and the
parametrisation at a nonempty limit. -/
theorem limitGood (H : ∀ i ∈ P, Good f (Iic i)) : Good f P := by
  let h (i : P) : Iic i.val ⊆ P := fun _ h ↦ lo h i.property
  let r (i : P) := restrict f (h i)
  have mono (i : P) : HasConnectedFibers (r i) := by
    intro x
    apply connected_image f lo (isClosed_singleton.preimage (r i).continuous)
    intro j
    rcases le_total i j with e | e
    · let u := Iic_subset_Iic.mpr (show i.val ≤ j.val from e)
      have he : r j '' (r i ⁻¹' {x}) = restrict f u ⁻¹' {x} := by
        ext z
        constructor
        · rintro ⟨p,hp,rfl⟩
          exact (restrict_comp f (h j) u p).trans hp
        intro hz
        obtain ⟨p,rfl⟩ := onto f (h j) z
        exact ⟨p,(restrict_comp f (h j) u p).symm.trans hz,rfl⟩
      rw [he]
      exact (H j j.property).mono i u _
    · let u := Iic_subset_Iic.mpr (show j.val ≤ i.val from e)
      apply Set.Subsingleton.isPreconnected
      rintro _ ⟨p,hp,rfl⟩ _ ⟨q,hq,rfl⟩
      exact (restrict_comp f (h i) u p).symm.trans
        ((congrArg (restrict f u) ((show r i p = x from hp).trans
          (show r i q = x from hq).symm)).trans (restrict_comp f (h i) u q))
  have basis (x : K f P) (U : Set (K f P)) (hu : U ∈ 𝓝 x) :
      ∃ (i : P) (V : Set (K f (Iic i.val))), IsOpen V ∧ r i x ∈ V ∧ r i ⁻¹' V ⊆ U := by
    obtain ⟨i,hi⟩ := distinguish f lo (isCompact_singleton (x := x))
      (isOpen_interior (s := U)).isClosed_compl.isCompact
      (disjoint_singleton_left.mpr (not_not.mpr (mem_interior_iff_mem_nhds.mpr hu)))
    exact ⟨i,_, ((r i).continuous.isClosedMap _ isOpen_interior.isClosed_compl).isOpen_compl,
      fun ⟨y,hy,he⟩ ↦ hi x rfl y hy he.symm, fun y hy ↦ interior_subset
        (by_contra fun hn ↦ hy (mem_image_of_mem _ hn))⟩
  refine ⟨?_, ?_, fun i hi ↦ mono ⟨i,hi (mem_Iic.mpr le_rfl)⟩, ?_, ?_, ?_⟩
  · have : Nonempty (K f P) := ⟨param f P 0⟩
    have : PreconnectedSpace (K f P) := by
      constructor
      apply connected_image f lo isClosed_univ
      intro i
      let := (H i i.property).conn
      rw [image_univ, range_eq_univ.mpr (onto f _)]
      exact isPreconnected_univ
    exact { toPreconnectedSpace := inferInstance, toNonempty := inferInstance }
  · apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
    intro x U hu
    obtain ⟨i,V,hv,hx,hvu⟩ := basis x U hu
    obtain ⟨W,hwv,hw,hxw,hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (H i i.property).loc _ V (hv.mem_nhds hx)
    exact ⟨_, (preimage_mono hwv).trans hvu, hw.preimage (r i).continuous, hxw, ⟨⟨x,hxw⟩,
      isPreconnected_preimage_of_connectedFibers (r i).continuous.isClosedMap (mono i)
        hc.isPreconnected (by rw [range_eq_univ.mpr (onto f (h i))]; exact subset_univ _)⟩⟩
  · intro x
    apply connected_image f lo
      (isClosed_singleton.preimage (restrict f (empty_subset P)).continuous)
    intro j
    have he : r j '' (restrict f (empty_subset P) ⁻¹' {x}) =
        restrict f (empty_subset (Iic j.val)) ⁻¹' {x} := by
      ext z
      constructor
      · rintro ⟨p, hp, rfl⟩
        exact (restrict_comp f (h j) (empty_subset _) p).trans hp
      · intro hz
        obtain ⟨p, rfl⟩ := onto f (h j) z
        exact ⟨p, (restrict_comp f (h j) (empty_subset _) p).symm.trans hz, rfl⟩
    rw [he]
    exact (H j j.property).mono_empty x
  · intro M hM
    let SP : Set (K f P) := (fun p : K f P ↦ p.val.1) ⁻¹' M
    apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
    intro x U hu
    rw [nhds_subtype, mem_comap] at hu
    obtain ⟨U', hU', hU'sub⟩ := hu
    obtain ⟨i, V, hv, hxV, hvu⟩ := basis x.val U' hU'
    let Si : Set (K f (Iic i.val)) := (fun q : K f (Iic i.val) ↦ q.val.1) ⁻¹' M
    have hloc_i : LocallyConnectedSpace Si := (H i i.property).loc_preimage M hM
    have hri_mem : r i x.val ∈ Si := x.property
    obtain ⟨W, hWV, hWopen, hxW, hWconn⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hloc_i ⟨r i x.val, hri_mem⟩
        (Subtype.val ⁻¹' V) (continuous_subtypeVal.continuousAt.preimage_mem_nhds (hv.mem_nhds hxV))
    let W' : Set (K f (Iic i.val)) := Subtype.val '' W
    obtain ⟨O, hOopen, hOW⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp hWopen
    have hW'_sub_Si : W' ⊆ Si := by rintro _ ⟨q, _, rfl⟩; exact q.property
    have hW'_sub_V : W' ⊆ V := by rintro _ ⟨q, hq, rfl⟩; exact hWV hq
    have hW'_conn : IsPreconnected W' :=
      hWconn.isPreconnected.image Subtype.val continuous_subtypeVal.continuousOn
    have hpre_sub : r i ⁻¹' W' ⊆ SP := fun p hp ↦ hW'_sub_Si hp
    have hpre_eq : (Subtype.val ⁻¹' (r i ⁻¹' W') : Set SP) =
        Subtype.val ⁻¹' (r i ⁻¹' O) := by
      ext ⟨p, hp⟩
      change r i p ∈ W' ↔ r i p ∈ O
      have hmem : (⟨r i p, hp⟩ : Si) ∈ W ↔ r i p ∈ O := by
        rw [← hOW]; rfl
      constructor
      · rintro ⟨q, hq, hqp⟩
        have : q = ⟨r i p, hp⟩ := Subtype.ext hqp
        exact hmem.mp (this ▸ hq)
      · intro hO'
        exact ⟨⟨r i p, hp⟩, hmem.mpr hO', rfl⟩
    refine ⟨Subtype.val ⁻¹' (r i ⁻¹' W'), fun p hp ↦ hU'sub (hvu (hW'_sub_V hp)), ?_,
      ⟨⟨r i x.val, hri_mem⟩, hxW, rfl⟩, ?_⟩
    · rw [hpre_eq]
      exact (hOopen.preimage (r i).continuous).preimage continuous_subtypeVal
    · refine ⟨⟨x, ⟨⟨r i x.val, hri_mem⟩, hxW, rfl⟩⟩, ?_⟩
      refine Topology.IsInducing.subtypeVal.isPreconnected_image.mp ?_
      rw [Subtype.image_preimage_coe, inter_eq_right.mpr hpre_sub]
      exact isPreconnected_preimage_of_connectedFibers (r i).continuous.isClosedMap (mono i)
        hW'_conn (by rw [range_eq_univ.mpr (onto f (h i))]; exact subset_univ _)
  · rintro U hu ⟨x,hx⟩
    obtain ⟨i,V,hv,hx,hvu⟩ := basis x U (hu.mem_nhds hx)
    apply ((H i i.property).dense V hv ⟨_,hx⟩).mono
    exact interior_mono fun p hp ↦ hvu (show r i (param f P p) ∈ V by
      unfold r; rw [restrict_param]; exact hp)

end TopologyByExample.Gated.Iteration
