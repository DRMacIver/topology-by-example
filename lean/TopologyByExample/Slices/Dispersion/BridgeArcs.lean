/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Bridge
import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.TinyBundle007

/-!
# Embedded arcs in an interval bridge

In a wedge at closed points, an injective path with endpoints on the left stays
on the left, since any excursion must cross the join twice. For arcs crossing
the join, the two retractions land in the product of the original arc ranges.
That product is Hausdorff even if the ambient spaces are not.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {b : Y}

private def ArcIn (U : Set X) (x y : X) : Prop :=
  ∃ p : Path x y, IsEmbedding p ∧ ∀ t, p t ∈ U

private theorem arcIn_symm {U : Set X} {x y : X} (h : ArcIn U x y) : ArcIn U y x := by
  obtain ⟨p, hp, ht⟩ := h
  exact ⟨p.symm, hp.comp unitInterval.symmHomeomorph.isEmbedding,
    fun t ↦ ht (unitInterval.symm t)⟩

private theorem arcs_iff (U : Set X) :
    ArcConnectedSpace U ↔ ∀ x ∈ U, ∀ y ∈ U, x ≠ y → ArcIn U x y := by
  constructor
  · intro h x hx y hy hn
    obtain ⟨p, hp⟩ := h.exists_arc ⟨x, hx⟩ ⟨y, hy⟩ (fun he ↦ hn (congrArg Subtype.val he))
    exact ⟨p.map continuous_subtypeVal, IsEmbedding.subtypeVal.comp hp, fun t ↦ (p t).property⟩
  · intro h
    refine ⟨fun x y hn ↦ ?_⟩
    obtain ⟨p, hp, ht⟩ := h x.val x.property y.val y.property (fun he ↦ hn (Subtype.ext he))
    let q : Path x y := {
      toFun := fun t ↦ ⟨p t, ht t⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
    exact ⟨q, IsEmbedding.subtypeVal.of_comp_iff.mp hp⟩

private theorem arcs_univ_iff : ArcConnectedSpace (univ : Set X) ↔ ArcConnectedSpace X := by
  rw [arcs_iff]
  exact ⟨fun h ↦ ⟨fun x y hn ↦
    let ⟨p, hp, _⟩ := h x trivial y trivial hn
    ⟨p, hp⟩⟩, fun h x _ y _ hn ↦
    let ⟨p, hp⟩ := h.exists_arc x y hn
    ⟨p, hp, fun _ ↦ trivial⟩⟩

/-- An injective path beginning and ending on the left cannot leave the left side. -/
theorem no_excursion (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y))
    {x y : X} (p : Path (inl (x₀ := a) (y₀ := b) x) (inl y)) (hp : Function.Injective p)
    (t : I) : p t ∈ range inl := by
  by_contra hn
  let L := range (inl (x₀ := a) (y₀ := b))
  let R := range (inr (x₀ := a) (y₀ := b))
  have hL : IsClosed L := (isClosedEmbedding_inl hb).isClosed_range
  have hR : IsClosed R := (isClosedEmbedding_inr ha).isClosed_range
  have ht : p t ∈ R :=
    (WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ (p t))).resolve_left hn
  have cross (s : Set I) (hs : IsPreconnected s) (hs' : t ∈ s)
      (hsL : (s ∩ p ⁻¹' L).Nonempty) : ∃ u ∈ s, p u = glue := by
    obtain ⟨u, hu, he⟩ := isPreconnected_closed_iff.mp hs _ _
      (hL.preimage p.continuous) (hR.preimage p.continuous)
      (by rw [← preimage_union, show L ∪ R = univ from WedgeAt.range_inl_union_range_inr,
              preimage_univ]; exact subset_univ _) hsL ⟨t, hs', ht⟩
    exact ⟨u, hu, WedgeAt.range_inl_inter_range_inr.subset he⟩
  obtain ⟨l, hl, el⟩ := cross (Iic t) isPreconnected_Iic le_rfl
    ⟨0, unitInterval.nonneg _, x, p.source.symm⟩
  obtain ⟨r, hr, er⟩ := cross (Ici t) isPreconnected_Ici le_rfl
    ⟨1, unitInterval.le_one _, y, p.target.symm⟩
  have e : l = r := hp (el.trans er.symm)
  have ht' : l = t := le_antisymm hl (e.symm ▸ (show t ≤ r from hr))
  exact hn ⟨a, inl_base.trans (ht' ▸ el.symm)⟩

private theorem arcs_left (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y))
    {U : Set (WedgeAt X Y a b)} (h : ArcConnectedSpace U) :
    ArcConnectedSpace (inl ⁻¹' U) := by
  rw [arcs_iff] at h ⊢
  intro x hx y hy hn
  obtain ⟨p, hp, ht⟩ := h _ hx _ hy (inl_injective.ne hn)
  let q : Path x y := (p.map continuous_retractLeft).cast
    (retractLeft_inl x).symm (retractLeft_inl y).symm
  have he : inl ∘ q = (p : I → WedgeAt X Y a b) := by
    funext t
    change inl (retractLeft (p t)) = p t
    obtain ⟨z, hz⟩ := no_excursion ha hb p hp.injective t
    rw [← hz, retractLeft_inl]
  refine ⟨q, (isClosedEmbedding_inl (x₀ := a) hb).isEmbedding.of_comp_iff.mp
    (by rwa [he]), fun t ↦ ?_⟩
  exact (show (inl ∘ q) t ∈ U from he.symm ▸ ht t)

private theorem cross_embedding (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y))
    {x : X} {y : Y} (p : Path x a) (q : Path b y) (hp : IsEmbedding p) (hq : IsEmbedding q)
    (r : I → WedgeAt X Y a b) (hr : Continuous r) (hi : Function.Injective r)
    (h : ∀ t, r t ∈ range (inl ∘ p) ∪ range (inr ∘ q)) : IsEmbedding r := by
  have hl : ∀ z : range r, retractLeft z.val ∈ range p := by
    rintro ⟨_, t, rfl⟩
    dsimp only
    rcases h t with ⟨u, he⟩ | ⟨u, he⟩
    · exact ⟨u, by rw [← he, Function.comp_apply, retractLeft_inl]⟩
    · exact ⟨1, by rw [← he, Function.comp_apply, retractLeft_inr, p.target]⟩
  have hm : ∀ z : range r, retractRight z.val ∈ range q := by
    rintro ⟨_, t, rfl⟩
    dsimp only
    rcases h t with ⟨u, he⟩ | ⟨u, he⟩
    · exact ⟨0, by rw [← he, Function.comp_apply, retractRight_inl, q.source]⟩
    · exact ⟨u, by rw [← he, Function.comp_apply, retractRight_inr]⟩
  let f : range r → range p × range q := fun z ↦
    (⟨retractLeft z.val, hl z⟩, ⟨retractRight z.val, hm z⟩)
  have hf : Continuous f :=
    ((continuous_retractLeft.comp continuous_subtypeVal).subtype_mk hl).prodMk
      ((continuous_retractRight.comp continuous_subtypeVal).subtype_mk hm)
  have hfi : Function.Injective f := fun _ _ he ↦ Subtype.ext <|
    (axes ha hb).injective (congrArg (fun z : range p × range q ↦ (z.1.val, z.2.val)) he)
  have : T2Space (range p) := hp.toHomeomorph.t2Space
  have : T2Space (range q) := hq.toHomeomorph.t2Space
  have : T2Space (range r) := T2Space.of_injective_continuous hfi hf
  have he := hr.rangeFactorization.isClosedEmbedding (fun _ _ h ↦ hi (congrArg Subtype.val h))
  exact IsEmbedding.subtypeVal.comp he.isEmbedding


private theorem arc_map {f : X → Y} (hf : IsEmbedding f) {U : Set Y}
    (h : ArcConnectedSpace (f ⁻¹' U)) {x y : X} (hx : f x ∈ U) (hy : f y ∈ U)
    (hne : f x ≠ f y) : ArcIn U (f x) (f y) := by
  obtain ⟨p, hp, hu⟩ := (arcs_iff _).mp h x hx y hy (fun e ↦ hne (congrArg f e))
  exact ⟨p.map hf.continuous, hf.comp hp, hu⟩

private theorem arc_cross (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y))
    {U : Set (WedgeAt X Y a b)} (hu : glue ∈ U)
    (hl : ArcConnectedSpace (inl ⁻¹' U)) (hr : ArcConnectedSpace (inr ⁻¹' U))
    {x : X} {y : Y} (hx : inl x ∈ U) (hy : inr y ∈ U)
    (hn : inl (x₀ := a) (y₀ := b) x ≠ inr y) : ArcIn U (inl x) (inr y) := by
  have el : inl (x₀ := a) (y₀ := b) a = inr b := inl_base.trans inr_base.symm
  by_cases hxa : x = a
  · subst x
    rw [el] at hx hn ⊢
    exact arc_map (isClosedEmbedding_inr ha).isEmbedding hr hx hy hn
  by_cases hyb : y = b
  · subst y
    rw [← el] at hy hn ⊢
    exact arc_map (isClosedEmbedding_inl hb).isEmbedding hl hx hy hn
  obtain ⟨p, hp, hu₁⟩ := (arcs_iff _).mp hl x hx a
    (show inl a ∈ U by rwa [inl_base]) hxa
  obtain ⟨q, hq, hu₂⟩ := (arcs_iff _).mp hr b
    (show inr b ∈ U by rwa [inr_base]) y hy (Ne.symm hyb)
  let l : Path (inl (x₀ := a) (y₀ := b) x) glue :=
    (p.map WedgeAt.continuous_inl).cast rfl inl_base.symm
  let r : Path (glue : WedgeAt X Y a b) (inr y) :=
    (q.map WedgeAt.continuous_inr).cast inr_base.symm rfl
  have hi : Function.Injective (l.trans r) := by
    refine injective_path_trans l r (inl_injective.comp hp.injective)
      (inr_injective.comp hq.injective) ?_
    intro s t h
    change inl (x₀ := a) (y₀ := b) (p s) = inr (q t) at h
    obtain ⟨el', er'⟩ := inl_eq_inr_iff.mp h
    exact ⟨hp.injective (el'.trans p.target.symm), hq.injective (er'.trans q.source.symm)⟩
  have hmem (t : I) : l.trans r t ∈ range l ∪ range r :=
    (Path.trans_range l r).subset (mem_range_self t)
  refine ⟨l.trans r, cross_embedding ha hb p q hp hq _ (l.trans r).continuous hi hmem, ?_⟩
  intro t
  rcases hmem t with ⟨u, he⟩ | ⟨u, he⟩
  · exact he ▸ (show l u ∈ U from hu₁ u)
  · exact he ▸ (show r u ∈ U from hu₂ u)

private theorem arcs_glue (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y))
    {U : Set (WedgeAt X Y a b)} (hu : glue ∈ U)
    (hl : ArcConnectedSpace (inl ⁻¹' U)) (hr : ArcConnectedSpace (inr ⁻¹' U)) :
    ArcConnectedSpace U := by
  have parts : ∀ z : WedgeAt X Y a b, z ∈ range inl ∪ range inr :=
    fun z ↦ WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ z)
  rw [arcs_iff]
  intro x hx y hy hn
  rcases parts x with ⟨x, rfl⟩ | ⟨x, rfl⟩ <;> rcases parts y with ⟨y, rfl⟩ | ⟨y, rfl⟩
  · exact arc_map (isClosedEmbedding_inl hb).isEmbedding hl hx hy hn
  · exact arc_cross ha hb hu hl hr hx hy hn
  · exact arcIn_symm (arc_cross ha hb hu hl hr hy hx hn.symm)
  · exact arc_map (isClosedEmbedding_inr ha).isEmbedding hr hx hy hn

/-- Global arc connectedness distributes over wedges at arbitrary closed points. -/
theorem wedge_arc_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    ArcConnectedSpace (WedgeAt X Y a b) ↔ ArcConnectedSpace X ∧ ArcConnectedSpace Y := by
  constructor
  · intro h
    have h' := (Homeomorph.arcConnectedSpace_iff swapHomeomorph).mp h
    exact ⟨arcs_univ_iff.mp (arcs_left ha hb (arcs_univ_iff.mpr h)),
      arcs_univ_iff.mp (arcs_left hb ha (arcs_univ_iff.mpr h'))⟩
  · rintro ⟨hl, hr⟩
    exact arcs_univ_iff.mp (arcs_glue ha hb trivial (arcs_univ_iff.mpr hl)
      (arcs_univ_iff.mpr hr))

/-- A bridge is arc connected exactly when each end space is arc connected. -/
theorem arc_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    ArcConnectedSpace (Space a b) ↔ ArcConnectedSpace X ∧ ArcConnectedSpace Y := by
  have := injectivelyPathConnectedSpace_unitInterval
  exact distribute (inferInstance : ArcConnectedSpace I)
    (wedge_arc_iff ha isClosed_singleton) (wedge_arc_iff hb isClosed_singleton)
    (wedge_arc_iff (closed_tip ha) (closed_tip hb))


private theorem local_left (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y))
    (h : LocallyArcConnectedSpace (WedgeAt X Y a b)) : LocallyArcConnectedSpace X := by
  constructor
  intro x U ho hx
  obtain ⟨V, hv, rfl⟩ := (isClosedEmbedding_inl (x₀ := a) hb).isInducing.isOpen_iff.mp ho
  obtain ⟨W, hw, hmem, hsub, harc⟩ := h.exists_open (inl x) V hv hx
  exact ⟨inl ⁻¹' W, hw.preimage WedgeAt.continuous_inl, hmem, preimage_mono hsub,
    arcs_left ha hb harc⟩

private theorem local_away {x p : X} (hp : IsClosed ({p} : Set X)) (hn : x ≠ p)
    (h : LocallyArcConnectedSpace X) {f : X → Y} (hf : IsEmbedding f)
    (hop : ∀ {U : Set X}, IsOpen U → p ∉ U → IsOpen (f '' U))
    {V : Set Y} (hV : IsOpen V) (hx : f x ∈ V) :
    ∃ W : Set Y, IsOpen W ∧ f x ∈ W ∧ W ⊆ V ∧ ArcConnectedSpace W := by
  obtain ⟨U, hU, hxU, hu, ha⟩ := h.exists_open x _
    ((hV.preimage hf.continuous).sdiff hp) ⟨hx, hn⟩
  exact ⟨f '' U, hop hU (fun he ↦ (hu he).2 rfl), mem_image_of_mem _ hxU,
    image_subset_iff.mpr (hu.trans sdiff_subset),
    arcConnectedSpace_of_homeomorph (hf.homeomorphImage U) ha⟩

/-- Local arc connectedness distributes over wedges at arbitrary closed points. -/
theorem wedge_local_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    LocallyArcConnectedSpace (WedgeAt X Y a b) ↔
      LocallyArcConnectedSpace X ∧ LocallyArcConnectedSpace Y := by
  constructor
  · intro h
    exact ⟨local_left ha hb h, local_left hb ha
      ((Homeomorph.locallyArcConnectedSpace_iff swapHomeomorph).mp h)⟩
  rintro ⟨hX, hY⟩
  constructor
  intro z U ho hz
  cases z with
  | left x =>
    rw [← inl_of_ne x.property] at hz ⊢
    exact local_away ha x.property hX (isClosedEmbedding_inl hb).isEmbedding
      isOpen_image_inl_of_notMem ho hz
  | right y =>
    rw [← inr_of_ne y.property] at hz ⊢
    exact local_away hb y.property hY (isClosedEmbedding_inr ha).isEmbedding
      isOpen_image_inr_of_notMem ho hz
  | glue =>
    obtain ⟨V, hv, hx, hvs, hvl⟩ := hX.exists_open a _ ho.1
      (show inl a ∈ U by rwa [inl_base])
    obtain ⟨W, hw, hy, hws, hwr⟩ := hY.exists_open b _ ho.2
      (show inr b ∈ U by rwa [inr_base])
    have hg : glue ∈ (inl '' V ∪ inr '' W : Set (WedgeAt X Y a b)) :=
      Or.inl ⟨a, hx, inl_base⟩
    refine ⟨_, isOpen_union_image hv hw hx hy, hg,
      union_subset (image_subset_iff.mpr hvs) (image_subset_iff.mpr hws),
      arcs_glue ha hb hg ?_ ?_⟩
    · rw [preimage_union, inl_injective.preimage_image, inl_preimage_image_inr, ite_eq_left hy,
        union_eq_left.mpr (singleton_subset_iff.mpr hx)]
      exact hvl
    · rw [preimage_union, inr_injective.preimage_image, inr_preimage_image_inl, ite_eq_left hx,
        union_eq_right.mpr (singleton_subset_iff.mpr hy)]
      exact hwr

/-- The bridge has a basis of open arc connected sets exactly when both factors do. -/
theorem local_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    LocallyArcConnectedSpace (Space a b) ↔
      LocallyArcConnectedSpace X ∧ LocallyArcConnectedSpace Y := by
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  exact distribute (inferInstance : LocallyArcConnectedSpace I)
    (wedge_local_iff ha isClosed_singleton) (wedge_local_iff hb isClosed_singleton)
    (wedge_local_iff (closed_tip ha) (closed_tip hb))

end TopologyByExample.PilotBridge
