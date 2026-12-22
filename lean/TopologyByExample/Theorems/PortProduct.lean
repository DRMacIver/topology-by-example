/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinRim
public import TopologyByExample.Theorems.LiphamBouquet

/-!
# Products with shared ports

Collapse each fibre over a prescribed closed discrete set to a separate
point. The quotient map is closed even for noncompact fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function TopologicalSpace Cardinal

namespace TopologyByExample.PortProduct

variable {Y : Type} (P : Set Y) (X : Type*)

/-- One point per port, and a copy of the label space elsewhere. -/
def Space := P ⊕ (↥Pᶜ × X)

open Classical in
/-- Identify labels only at ports. -/
def raw (z : Y × X) : P ⊕ (↥Pᶜ × X) :=
  if h : z.1 ∈ P then Sum.inl ⟨z.1,h⟩ else Sum.inr (⟨z.1,h⟩,z.2)

/-- The quotient map. -/
def glue : Y × X → Space P X := raw P X

/-- Projection onto the model. -/
def proj : Space P X → Y := Sum.elim Subtype.val (fun z ↦ z.1.val)

/-- A copy of the model with a constant label. -/
def copy (x : X) (y : Y) := glue P X (y,x)

@[simp] theorem proj_glue (z : Y × X) : proj P X (glue P X z) = z.1 := by
  unfold glue raw
  split <;> rfl

@[simp] theorem proj_copy (x : X) (y : Y) : proj P X (copy P X x y) = y :=
  proj_glue P X _

/-- Every point has a representative when the label space is inhabited. -/
theorem surj [Nonempty X] : Surjective (glue P X) := by
  rintro (y|⟨y,x⟩)
  · exact ⟨(y.val,Classical.arbitrary X),by simp [glue,raw,y.property]; rfl⟩
  · exact ⟨(y.val,x),by simp [glue,raw,show y.val ∉ P from y.property]; rfl⟩

/-- All copies agree at ports. -/
theorem shared {y : Y} (hy : y ∈ P) (x : X) :
    copy P X x y = Sum.inl (⟨y,hy⟩ : P) := by
  simp [copy,glue,raw,hy]; rfl

/-- No identifications are made outside the ports. -/
theorem inj {a b : Y × X} (ha : a.1 ∉ P) (e : glue P X a = glue P X b) : a = b := by
  have h : a.1 = b.1 := by simpa using congrArg (proj P X) e
  have hb : b.1 ∉ P := h ▸ ha
  simp only [glue,raw,dite_eq_right ha,dite_eq_right hb] at e
  exact Prod.ext h (congrArg (@Prod.snd (↥Pᶜ) X) (Sum.inr.inj e))

variable [TopologicalSpace Y] [TopologicalSpace X]

instance : TopologicalSpace (Space P X) := .coinduced (glue P X) inferInstance

/-- Continuity of the quotient map. -/
theorem cont : Continuous (glue P X) := continuous_coinduced_rng

/-- Each copy depends continuously on the model point. -/
theorem cont_copy (x : X) : Continuous (copy P X x) :=
  (cont P X).comp (continuous_id.prodMk continuous_const)

/-- The projection is continuous. -/
theorem cont_proj : Continuous (proj P X) := by
  apply continuous_coinduced_dom.mpr
  simpa [Function.comp_def] using (continuous_fst : Continuous (@Prod.fst Y X))

/-- The projection is open since it has sections through every point. -/
theorem open_proj [Nonempty X] : IsOpenMap (proj P X) := by
  intro s hs
  have he : proj P X '' s = ⋃ x, copy P X x ⁻¹' s := by
    ext y
    constructor
    · rintro ⟨z,hz,rfl⟩
      obtain ⟨⟨w,x⟩,rfl⟩ := surj P X z
      rw [proj_glue]
      exact mem_iUnion.mpr ⟨x,hz⟩
    · intro h
      obtain ⟨x,hx⟩ := mem_iUnion.mp h
      exact ⟨_,hx,proj_copy P X x y⟩
  rw [he]
  exact isOpen_iUnion fun x ↦ hs.preimage (cont_copy P X x)

/-- Saturation adds only the full fibres over a closed subset of the ports. -/
theorem closed (hP : ∀ s ⊆ P, IsClosed s) : IsClosedMap (glue P X) := by
  intro s hs
  rw [isClosed_coinduced]
  have he : glue P X ⁻¹' (glue P X '' s) = s ∪ Prod.fst ⁻¹' (P ∩ Prod.fst '' s) := by
    ext z
    constructor
    · rintro ⟨w,hw,e⟩
      by_cases h : z.1 ∈ P
      · exact Or.inr ⟨h,w,hw,by simpa using congrArg (proj P X) e⟩
      · exact Or.inl (inj P X h e.symm ▸ hw)
    · rintro (hz|⟨hz,w,hw,he⟩)
      · exact mem_image_of_mem _ hz
      refine ⟨w,hw,?_⟩
      change w.1 = z.1 at he
      simp [glue,raw,he,hz]; rfl
  rw [he]
  exact hs.union ((hP _ inter_subset_left).preimage continuous_fst)

/-- Away from the ports, a fibre is a closed copy of the label space. -/
theorem label [T1Space Y] (hP : ∀ s ⊆ P, IsClosed s) {y : Y} (hy : y ∉ P) :
    IsClosedEmbedding (fun x ↦ copy P X x y) := by
  refine .of_continuous_injective_isClosedMap
    ((cont P X).comp (continuous_const.prodMk continuous_id))
    (fun a b e ↦ congrArg Prod.snd (inj P X (a := (y,a)) (b := (y,b)) hy e)) ?_
  intro s hs
  change IsClosed ((glue P X ∘ fun x ↦ (y,x)) '' s)
  rw [image_comp]
  apply closed P X hP
  have he : (fun x ↦ (y,x)) '' s = {y} ×ˢ s := by
    ext z
    rcases z with ⟨w,x⟩
    simp [eq_comm,and_comm]
  rw [he]
  exact isClosed_singleton.prod hs

variable [Nonempty X]

omit [TopologicalSpace Y] [TopologicalSpace X] in
/-- The fibre over a port is a singleton. -/
theorem one (y : Y) (hy : y ∈ P) : (proj P X ⁻¹' {y}).Subsingleton := by
  rintro a ha b hb
  obtain ⟨⟨u,x⟩,rfl⟩ := surj P X a
  obtain ⟨⟨v,z⟩,rfl⟩ := surj P X b
  simp only [mem_preimage,proj_glue,mem_singleton_iff] at ha hb
  subst u v
  exact (shared P X hy x).trans (shared P X hy z).symm

/-- Totally disconnected labels give totally disconnected fibres. -/
theorem td [T1Space Y] [TotallyDisconnectedSpace X] (hP : ∀ s ⊆ P, IsClosed s)
    (y : Y) : IsTotallyDisconnected (proj P X ⁻¹' {y}) := by
  by_cases hy : y ∈ P
  · exact fun _ hs _ _ ha _ hb ↦ one P X y hy (hs ha) (hs hb)
  have h := (label P X hP hy).isEmbedding.isTotallyDisconnected_range.mpr inferInstance
  intro s hs hc
  refine h s ?_ hc
  intro z hz
  obtain ⟨⟨w,x⟩,rfl⟩ := surj P X z
  have he := hs hz
  simp only [mem_preimage,proj_glue,mem_singleton_iff] at he
  subst w
  exact ⟨x,rfl⟩

/-- Intersection at shared ports lifts from the model to the product. -/
theorem bic [PreconnectedSpace Y] [T1Space Y] [TotallyDisconnectedSpace X]
    (hP : ∀ s ⊆ P, IsClosed s) (hp : P.Nonempty)
    (hi : ∀ A B : Set Y, IsPreconnected A → IsPreconnected B →
      ¬A.Subsingleton → ¬B.Subsingleton → (A ∩ B ∩ P).Nonempty) :
    BiconnectedSpace (Space P X) := by
  have hu : (univ : Set (Space P X)) = ⋃ x, range (copy P X x) := by
    refine (eq_univ_of_forall fun z ↦ ?_).symm
    obtain ⟨⟨w,x⟩,rfl⟩ := surj P X z
    exact mem_iUnion.mpr ⟨x,w,rfl⟩
  obtain ⟨p,hp⟩ := hp
  let : PreconnectedSpace (Space P X) := by
    constructor
    rw [hu]
    exact isPreconnected_iUnion ⟨_,mem_iInter.mpr fun x ↦ ⟨p,shared P X hp x⟩⟩
      (fun x ↦ isPreconnected_range (cont_copy P X x))
  exact biconnectedSpace_of_core_intersection (cont_proj P X) (td P X hP) P (one P X) hi

/-- A countable family of shared ports dispersing the model disperses the product. -/
theorem cds [T1Space Y] [TotallyDisconnectedSpace X] (hP : ∀ s ⊆ P, IsClosed s)
    (hc : P.Countable) (hd : IsTotallyDisconnected Pᶜ) :
    HasCountableDispersionSet (Space P X) := by
  let x := Classical.arbitrary X
  refine ⟨copy P X x '' P,hc.image _,?_⟩
  intro s hs h a ha b hb
  have hsub : proj P X '' s ⊆ Pᶜ := by
    rintro _ ⟨z,hz,rfl⟩ hp
    apply hs hz
    exact ⟨_,hp,one P X _ hp (proj_copy P X x _) rfl⟩
  have he := hd _ hsub (h.image _ (cont_proj P X).continuousOn)
  exact td P X hP (proj P X a) s (fun _ hu ↦ he (mem_image_of_mem _ hu)
    (mem_image_of_mem _ ha)) h ha hb

/-- Each point belongs to a copy of the model. -/
theorem noPoint [PreconnectedSpace Y] (hn : ¬HasDispersionPoint Y) :
    ¬HasDispersionPoint (Space P X) := by
  intro hd
  obtain ⟨p,hp⟩ := hd.exists_point
  obtain ⟨⟨y,x⟩,rfl⟩ := surj P X p
  have hi : Injective (copy P X x) := LeftInverse.injective (proj_copy P X x)
  apply hn
  refine { exists_point := ⟨y,?_⟩ }
  intro s hs h a ha b hb
  apply hi
  refine hp _ ?_ (h.image _ (cont_copy P X x).continuousOn)
    (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  rintro _ ⟨z,hz,rfl⟩ e
  exact hs hz (hi e)

/-- Meagreness lifts along the open projection. -/
theorem meagre (h : IsMeagre (univ : Set Y)) :
    IsMeagre (univ : Set (Space P X)) := by
  simpa only [preimage_univ] using h.preimage_of_isOpenMap (cont_proj P X) (open_proj P X)

omit [Nonempty X] in
/-- At an isolated label the part of the copy off the ports is open. -/
theorem second (hp : IsClosed P) (hm : ¬IsMeagre Pᶜ)
    (hi : ∃ x : X, IsOpen ({x} : Set X)) :
    ¬IsMeagre (univ : Set (Space P X)) := by
  obtain ⟨x,hx⟩ := hi
  let f : ↥Pᶜ → Space P X := copy P X x ∘ Subtype.val
  have hf : IsOpenEmbedding f := by
    have he : IsEmbedding (copy P X x) :=
      .of_leftInverse (proj_copy P X x) (cont_proj P X) (cont_copy P X x)
    refine ⟨he.comp IsEmbedding.subtypeVal,?_⟩
    change IsOpen (glue P X ⁻¹' range f)
    have hr : glue P X ⁻¹' range f = Pᶜ ×ˢ {x} := by
      ext z
      constructor
      · rintro ⟨y,hy⟩
        have hz := inj P X (a := (y.val,x)) (b := z) y.property hy
        subst z
        exact ⟨y.property,rfl⟩
      · rintro ⟨hz,h⟩
        refine ⟨⟨z.1,hz⟩,?_⟩
        exact congrArg (glue P X) (Prod.ext rfl (Eq.symm (show z.2 = x from h)))
    rw [hr]
    exact hp.isOpen_compl.prod hx
  intro h
  have hu : IsMeagre (univ : Set ↥Pᶜ) := by
    simpa using h.preimage_of_isOpenMap hf.continuous hf.isOpenMap
  apply hm
  simpa only [image_univ, Subtype.range_val] using IsInducing.subtypeVal.isMeagre_image hu

/-- Closed points descend along the closed quotient. -/
theorem t1 [T1Space X] [T1Space Y] (hp : ∀ s ⊆ P, IsClosed s) : T1Space (Space P X) := by
  constructor
  intro z
  obtain ⟨w,rfl⟩ := surj P X z
  simpa only [image_singleton] using closed P X hp {w} isClosed_singleton

omit [Nonempty X] in
/-- Each section is a closed embedding for closed labels. -/
theorem section_closed [T1Space X] (hp : ∀ s ⊆ P, IsClosed s) (x : X) :
    IsClosedEmbedding (copy P X x) := by
  refine ⟨.of_leftInverse (proj_copy P X x) (cont_proj P X) (cont_copy P X x),?_⟩
  have he : range (copy P X x) = glue P X '' (Set.univ ×ˢ {x}) := by
    ext z
    constructor
    · rintro ⟨y,rfl⟩
      exact ⟨(y,x),⟨trivial,rfl⟩,rfl⟩
    · rintro ⟨⟨y,w⟩,⟨_,h⟩,rfl⟩
      change w = x at h
      subst w
      exact ⟨y,rfl⟩
  rw [he]
  exact closed P X hp _ (isClosed_univ.prod isClosed_singleton)

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- One ordinary fibre suffices to realise the full product cardinality. -/
theorem size (ho : Pᶜ.Nonempty) (h : #Y = 𝔠) : #(Space P X) = max #X 𝔠 := by
  obtain ⟨y,hy⟩ := ho
  apply le_antisymm
  · refine (mk_le_of_surjective (surj P X)).trans ?_
    simp only [mk_prod,lift_uzero,h,lift_continuum]
    exact (mul_le_mul' (le_max_right _ _) (le_max_left _ _)).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans (le_max_right _ _)))
  · refine max_le (mk_le_of_injective (f := fun x ↦ copy P X x y) ?_) ?_
    · exact fun a b e ↦ congrArg Prod.snd (inj P X (a := (y,a)) (b := (y,b)) hy e)
    have hi : Injective (copy P X (Classical.arbitrary X)) :=
      LeftInverse.injective (proj_copy P X _)
    simpa [h] using lift_mk_le_lift_mk_of_injective hi

end TopologyByExample.PortProduct
