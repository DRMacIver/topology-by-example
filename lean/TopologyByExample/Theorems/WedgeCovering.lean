/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Paracompactness

/-!
# Pseudocompactness and covering properties of wedges

A wedge of two spaces at closed points is pseudocompact, metacompact or countably paracompact, or
has a sigma-locally finite base, exactly when the same holds for both summands. For the covering
properties, refinements of the traces of a cover
on the two summands are cut down to miss the basepoints, and a single member of the cover is added
to cover the glued point.

A Hausdorff summand of a semiregular wedge is semiregular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace WedgeAt

variable {x₀ : X} {y₀ : Y}

/-! ### Pseudocompactness -/

/-- A wedge of two spaces is pseudocompact if and only if both summands are. -/
theorem pseudocompactSpace_iff :
    PseudocompactSpace (WedgeAt X Y x₀ y₀) ↔ PseudocompactSpace X ∧ PseudocompactSpace Y := by
  constructor
  · intro h
    exact ⟨.of_surjective (continuous_retractLeft (x₀ := x₀) (y₀ := y₀))
      fun x ↦ ⟨inl x, retractLeft_inl x⟩,
      .of_surjective (continuous_retractRight (x₀ := x₀) (y₀ := y₀))
      fun y ↦ ⟨inr y, retractRight_inr y⟩⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun f ↦ ?_⟩
    have hf : range f = range (f ∘ inl) ∪ range (f ∘ inr) := by
      rw [range_comp, range_comp, ← image_union, range_inl_union_range_inr, image_univ]
    obtain ⟨a, b⟩ := hX.bddAbove_and_bddBelow_range ⟨f ∘ inl, f.continuous.comp continuous_inl⟩
    obtain ⟨c, d⟩ := hY.bddAbove_and_bddBelow_range ⟨f ∘ inr, f.continuous.comp continuous_inr⟩
    rw [hf]
    exact ⟨a.union c, b.union d⟩

/-! ### Refinements of covers -/

/-- The members of two families, cut down to miss the basepoints, together with one more set. -/
noncomputable def glued (V : Set (Set X)) (W : Set (Set Y)) (u : Set (WedgeAt X Y x₀ y₀)) :
    Set (Set (WedgeAt X Y x₀ y₀)) :=
  insert u ((fun v ↦ inl '' (v \ {x₀})) '' V ∪ (fun w ↦ inr '' (w \ {y₀})) '' W)

variable {V : Set (Set X)} {W : Set (Set Y)} {u : Set (WedgeAt X Y x₀ y₀)}

theorem isOpen_of_mem_glued (hx : IsClosed {x₀}) (hy : IsClosed {y₀}) (hu : IsOpen u)
    (hV : ∀ v ∈ V, IsOpen v) (hW : ∀ w ∈ W, IsOpen w) : ∀ v ∈ glued V W u, IsOpen v := by
  rintro _ (rfl | ⟨v, hv, rfl⟩ | ⟨w, hw, rfl⟩)
  · exact hu
  · exact isOpen_image_inl_of_notMem ((hV v hv).sdiff hx) fun h ↦ h.2 rfl
  · exact isOpen_image_inr_of_notMem ((hW w hw).sdiff hy) fun h ↦ h.2 rfl

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem sUnion_glued (hu : glue ∈ u) (hV : ⋃₀ V = univ) (hW : ⋃₀ W = univ) :
    ⋃₀ glued V W u = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  cases z with
  | glue => exact ⟨u, mem_insert _ _, hu⟩
  | left x =>
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV.symm ▸ mem_univ x.val : x.val ∈ ⋃₀ V)
    exact ⟨_, .inr (.inl ⟨v, hv, rfl⟩), x.val, ⟨hxv, x.property⟩, inl_of_ne x.property⟩
  | right y =>
    obtain ⟨w, hw, hyw⟩ := mem_sUnion.mp (hW.symm ▸ mem_univ y.val : y.val ∈ ⋃₀ W)
    exact ⟨_, .inr (.inr ⟨w, hw, rfl⟩), y.val, ⟨hyw, y.property⟩, inr_of_ne y.property⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem glued_refines {U : Set (Set (WedgeAt X Y x₀ y₀))} (hu : u ∈ U)
    (hV : ∀ v ∈ V, ∃ s ∈ U, v ⊆ inl ⁻¹' s) (hW : ∀ w ∈ W, ∃ s ∈ U, w ⊆ inr ⁻¹' s) :
    ∀ v ∈ glued V W u, ∃ s ∈ U, v ⊆ s := by
  rintro _ (rfl | ⟨v, hv, rfl⟩ | ⟨w, hw, rfl⟩)
  · exact ⟨_, hu, Subset.rfl⟩
  · obtain ⟨s, hs, h⟩ := hV v hv
    exact ⟨s, hs, image_subset_iff.mpr (sdiff_subset.trans h)⟩
  · obtain ⟨s, hs, h⟩ := hW w hw
    exact ⟨s, hs, image_subset_iff.mpr (sdiff_subset.trans h)⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem finite_glued_meeting {t : Set (WedgeAt X Y x₀ y₀)}
    (hV : {v ∈ V | (v ∩ inl ⁻¹' t).Nonempty}.Finite)
    (hW : {w ∈ W | (w ∩ inr ⁻¹' t).Nonempty}.Finite) :
    {v ∈ glued V W u | (v ∩ t).Nonempty}.Finite := by
  refine (((hV.image fun v ↦ inl '' (v \ {x₀})).union
    (hW.image fun w ↦ inr '' (w \ {y₀}))).insert u).subset ?_
  rintro _ ⟨rfl | ⟨v, hv, rfl⟩ | ⟨w, hw, rfl⟩, hn⟩
  · exact mem_insert _ _
  · obtain ⟨_, ⟨x, hx, rfl⟩, ht⟩ := hn
    exact .inr (.inl ⟨v, ⟨hv, x, hx.1, ht⟩, rfl⟩)
  · obtain ⟨_, ⟨y, hy, rfl⟩, ht⟩ := hn
    exact .inr (.inr ⟨w, ⟨hw, y, hy.1, ht⟩, rfl⟩)

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem traces_cover {Z : Type*} (f : Z → WedgeAt X Y x₀ y₀)
    {U : Set (Set (WedgeAt X Y x₀ y₀))} (hU : ⋃₀ U = univ) : ⋃₀ (preimage f '' U) = univ := by
  rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ]

/-! ### Metacompactness -/

private theorem finite_meeting {Z : Type*} {V : Set (Set Z)}
    (hV : ∀ x, {v : V | x ∈ (v : Set Z)}.Finite) {s : Set Z} (hs : s.Subsingleton) :
    {v ∈ V | (v ∩ s).Nonempty}.Finite := by
  rcases hs.eq_empty_or_singleton with rfl | ⟨x, rfl⟩
  · simp
  · refine ((hV x).image Subtype.val).subset ?_
    rintro v ⟨hv, y, hy, rfl⟩
    exact ⟨⟨v, hv⟩, hy, rfl⟩

/-- A wedge of two spaces at closed points is metacompact if and only if both summands are. -/
theorem metacompactSpace_iff (hx : IsClosed {x₀}) (hy : IsClosed {y₀}) :
    MetacompactSpace (WedgeAt X Y x₀ y₀) ↔ MetacompactSpace X ∧ MetacompactSpace Y := by
  refine ⟨fun _ ↦ ⟨(isClosedEmbedding_inl (x₀ := x₀) hy).metacompactSpace,
    (isClosedEmbedding_inr (y₀ := y₀) hx).metacompactSpace⟩, ?_⟩
  rintro ⟨hX, hY⟩
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨u, hu, hg⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ glue : glue ∈ ⋃₀ U)
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := hX.pointFinite_refinement (preimage inl '' U)
    (forall_mem_image.mpr fun s hs ↦ (hUo s hs).preimage continuous_inl) (traces_cover inl hU)
  obtain ⟨W, hWo, hW, hWf, hWU⟩ := hY.pointFinite_refinement (preimage inr '' U)
    (forall_mem_image.mpr fun s hs ↦ (hUo s hs).preimage continuous_inr) (traces_cover inr hU)
  refine ⟨glued V W u, isOpen_of_mem_glued hx hy (hUo u hu) hVo hWo, sUnion_glued hg hV hW,
    fun z ↦ ?_, glued_refines hu (fun v hv ↦ by simpa using hVU v hv)
      fun w hw ↦ by simpa using hWU w hw⟩
  have h := finite_glued_meeting (u := u) (t := {z})
    (finite_meeting hVf (subsingleton_singleton.preimage inl_injective))
    (finite_meeting hWf (subsingleton_singleton.preimage inr_injective))
  exact (h.preimage Subtype.val_injective.injOn).subset fun v hv ↦ ⟨v.property, z, hv, rfl⟩

/-! ### Countable paracompactness -/

/-- Locally finite families on the two summands give a locally finite family on the wedge. -/
theorem locallyFinite_glued (hx : IsClosed {x₀}) (hy : IsClosed {y₀})
    (hVf : LocallyFinite fun v : V ↦ (v : Set X)) (hWf : LocallyFinite fun w : W ↦ (w : Set Y)) :
    LocallyFinite fun v : glued V W u ↦ (v : Set (WedgeAt X Y x₀ y₀)) := by
  refine locallyFinite_subtype_iff.mpr fun z ↦ ?_
  cases z with
  | glue =>
    obtain ⟨s, hs, hsf⟩ := locallyFinite_subtype_iff.mp hVf x₀
    obtain ⟨t, ht, htf⟩ := locallyFinite_subtype_iff.mp hWf y₀
    obtain ⟨s', hs', ho, h₀⟩ := mem_nhds_iff.mp hs
    obtain ⟨t', ht', ho', h₀'⟩ := mem_nhds_iff.mp ht
    refine ⟨_, (isOpen_union_image ho ho' h₀ h₀').mem_nhds (.inl ⟨x₀, h₀, inl_base⟩),
      finite_glued_meeting (hsf.subset ?_) (htf.subset ?_)⟩
    · rw [preimage_union, inl_injective.preimage_image, inl_preimage_image_inr,
        ite_eq_left h₀', union_eq_left.mpr (singleton_subset_iff.mpr h₀)]
      exact fun v hv ↦ ⟨hv.1, hv.2.mono (inter_subset_inter_right _ hs')⟩
    · rw [preimage_union, inr_injective.preimage_image, inr_preimage_image_inl,
        ite_eq_left h₀, union_eq_right.mpr (singleton_subset_iff.mpr h₀')]
      exact fun v hv ↦ ⟨hv.1, hv.2.mono (inter_subset_inter_right _ ht')⟩
  | left x =>
    obtain ⟨s, hs, hsf⟩ := locallyFinite_subtype_iff.mp hVf x.val
    obtain ⟨s', hs', ho, h₀⟩ := mem_nhds_iff.mp hs
    have hn : x₀ ∉ s' \ {x₀} := fun h ↦ h.2 rfl
    refine ⟨_, (isOpen_image_inl_of_notMem (ho.sdiff hx) hn).mem_nhds
      ⟨x.val, ⟨h₀, x.property⟩, inl_of_ne x.property⟩, finite_glued_meeting (hsf.subset ?_) ?_⟩
    · rw [inl_injective.preimage_image]
      exact fun v hv ↦ ⟨hv.1, hv.2.mono (inter_subset_inter_right _ (sdiff_subset.trans hs'))⟩
    · rw [inr_preimage_image_inl, ite_eq_right hn]
      simp
  | right y =>
    obtain ⟨s, hs, hsf⟩ := locallyFinite_subtype_iff.mp hWf y.val
    obtain ⟨s', hs', ho, h₀⟩ := mem_nhds_iff.mp hs
    have hn : y₀ ∉ s' \ {y₀} := fun h ↦ h.2 rfl
    refine ⟨_, (isOpen_image_inr_of_notMem (ho.sdiff hy) hn).mem_nhds
      ⟨y.val, ⟨h₀, y.property⟩, inr_of_ne y.property⟩, finite_glued_meeting ?_ (hsf.subset ?_)⟩
    · rw [inl_preimage_image_inr, ite_eq_right hn]
      simp
    · rw [inr_injective.preimage_image]
      exact fun v hv ↦ ⟨hv.1, hv.2.mono (inter_subset_inter_right _ (sdiff_subset.trans hs'))⟩

/-- A wedge of two spaces at closed points is countably paracompact if and only if both summands
are. -/
theorem countablyParacompactSpace_iff (hx : IsClosed {x₀}) (hy : IsClosed {y₀}) :
    CountablyParacompactSpace (WedgeAt X Y x₀ y₀) ↔
      CountablyParacompactSpace X ∧ CountablyParacompactSpace Y := by
  refine ⟨fun _ ↦ ⟨(isClosedEmbedding_inl (x₀ := x₀) hy).countablyParacompactSpace,
    (isClosedEmbedding_inr (y₀ := y₀) hx).countablyParacompactSpace⟩, ?_⟩
  rintro ⟨hX, hY⟩
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨u, hu, hg⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ glue : glue ∈ ⋃₀ U)
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := hX.locallyFinite_refinement (preimage inl '' U)
    (hUc.image _) (forall_mem_image.mpr fun s hs ↦ (hUo s hs).preimage continuous_inl)
    (traces_cover inl hU)
  obtain ⟨W, hWo, hW, hWf, hWU⟩ := hY.locallyFinite_refinement (preimage inr '' U)
    (hUc.image _) (forall_mem_image.mpr fun s hs ↦ (hUo s hs).preimage continuous_inr)
    (traces_cover inr hU)
  refine ⟨glued V W u, isOpen_of_mem_glued hx hy (hUo u hu) hVo hWo, sUnion_glued hg hV hW,
    locallyFinite_glued hx hy hVf hWf,
    glued_refines hu (fun v hv ↦ by simpa using hVU v hv) fun w hw ↦ by simpa using hWU w hw⟩

/-! ### Sigma-locally finite bases -/

/-- A wedge of two spaces at closed points has a sigma-locally finite base if and only if both
summands do. -/
theorem sigmaLocallyFiniteBase_iff (hx : IsClosed {x₀}) (hy : IsClosed {y₀}) :
    SigmaLocallyFiniteBase (WedgeAt X Y x₀ y₀) ↔
      SigmaLocallyFiniteBase X ∧ SigmaLocallyFiniteBase Y := by
  refine ⟨fun _ ↦ ⟨sigmaLocallyFiniteBase_of_isInducing
      (isClosedEmbedding_inl (x₀ := x₀) hy).isEmbedding.isInducing,
    sigmaLocallyFiniteBase_of_isInducing
      (isClosedEmbedding_inr (y₀ := y₀) hx).isEmbedding.isInducing⟩, ?_⟩
  rintro ⟨hX, hY⟩
  obtain ⟨B, hB, hBf⟩ := hX.exists_basis
  obtain ⟨C, hC, hCf⟩ := hY.exists_basis
  have hcB : {b ∈ ⋃ n, B n | x₀ ∈ b}.Countable := by
    refine (countable_iUnion fun n ↦ ((hBf n).point_finite x₀).countable.image Subtype.val).mono ?_
    rintro b ⟨hb, hm⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    exact mem_iUnion.mpr ⟨n, ⟨b, hn⟩, hm, rfl⟩
  have hcC : {c ∈ ⋃ n, C n | y₀ ∈ c}.Countable := by
    refine (countable_iUnion fun n ↦ ((hCf n).point_finite y₀).countable.image Subtype.val).mono ?_
    rintro b ⟨hb, hm⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    exact mem_iUnion.mpr ⟨n, ⟨b, hn⟩, hm, rfl⟩
  obtain ⟨b₀, hb₀, hxb, -⟩ := hB.exists_subset_of_mem_open (mem_univ x₀) isOpen_univ
  obtain ⟨c₀, hc₀, hyc, -⟩ := hC.exists_subset_of_mem_open (mem_univ y₀) isOpen_univ
  obtain ⟨G, hG⟩ := (hcB.prod hcC).exists_eq_range ⟨(b₀, c₀), ⟨hb₀, hxb⟩, hc₀, hyc⟩
  have hGm : ∀ n, G n ∈ {b ∈ ⋃ n, B n | x₀ ∈ b} ×ˢ {c ∈ ⋃ n, C n | y₀ ∈ c} := fun n ↦
    hG ▸ mem_range_self n
  let D : ℕ → Set (Set (WedgeAt X Y x₀ y₀)) := fun n ↦
    glued (B n) (C n) (inl '' (G n).1 ∪ inr '' (G n).2)
  refine ⟨⟨D, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, fun n ↦
    locallyFinite_glued hx hy (hBf n) (hCf n)⟩⟩
  · intro v hv
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact isOpen_of_mem_glued hx hy
      (isOpen_union_image (hB.isOpen (hGm n).1.1) (hC.isOpen (hGm n).2.1) (hGm n).1.2 (hGm n).2.2)
      (fun b hb ↦ hB.isOpen (mem_iUnion.mpr ⟨n, hb⟩))
      (fun c hc ↦ hC.isOpen (mem_iUnion.mpr ⟨n, hc⟩)) v hn
  · intro z O hz hO
    obtain ⟨hl, hr⟩ := (isOpen_iff O).mp hO
    cases z with
    | glue =>
      obtain ⟨b, hb, hxb, hbO⟩ := hB.exists_subset_of_mem_open (a := x₀) (by simpa) hl
      obtain ⟨c, hc, hyc, hcO⟩ := hC.exists_subset_of_mem_open (a := y₀) (by simpa) hr
      obtain ⟨n, hn⟩ : (b, c) ∈ range G := hG ▸ ⟨⟨hb, hxb⟩, hc, hyc⟩
      refine ⟨_, mem_iUnion.mpr ⟨n, mem_insert _ _⟩, ?_, ?_⟩
      · rw [hn]
        exact .inl ⟨x₀, hxb, inl_base⟩
      · rw [hn]
        exact union_subset (image_subset_iff.mpr hbO) (image_subset_iff.mpr hcO)
    | left x =>
      obtain ⟨b, hb, hxb, hbO⟩ := hB.exists_subset_of_mem_open (a := x.val)
        (by rwa [mem_preimage, inl_of_ne x.property]) hl
      obtain ⟨n, hn⟩ := mem_iUnion.mp hb
      exact ⟨_, mem_iUnion.mpr ⟨n, .inr (.inl ⟨b, hn, rfl⟩)⟩,
        ⟨x.val, ⟨hxb, x.property⟩, inl_of_ne x.property⟩,
        image_subset_iff.mpr (sdiff_subset.trans hbO)⟩
    | right y =>
      obtain ⟨c, hc, hyc, hcO⟩ := hC.exists_subset_of_mem_open (a := y.val)
        (by rwa [mem_preimage, inr_of_ne y.property]) hr
      obtain ⟨n, hn⟩ := mem_iUnion.mp hc
      exact ⟨_, mem_iUnion.mpr ⟨n, .inr (.inr ⟨c, hn, rfl⟩)⟩,
        ⟨y.val, ⟨hyc, y.property⟩, inr_of_ne y.property⟩,
        image_subset_iff.mpr (sdiff_subset.trans hcO)⟩

/-! ### Semiregularity of the summands -/

private theorem isRegularOpen_trace (hx : IsClosed {x₀}) {U : Set (WedgeAt X Y x₀ y₀)}
    (hU : IsRegularOpen U)
    (h : x₀ ∈ (inl ⁻¹' U : Set X) ∨ x₀ ∉ closure (inl ⁻¹' U : Set X)) :
    IsRegularOpen (inl ⁻¹' U : Set X) := by
  refine Subset.antisymm (fun x hxi ↦ ?_)
    (interior_maximal subset_closure (hU.isOpen.preimage continuous_inl))
  by_cases hne : x = x₀
  · subst hne
    exact h.resolve_right fun hn ↦ hn (interior_subset hxi)
  · have ho := isOpen_image_inl_of_notMem (y₀ := y₀)
      ((isOpen_interior (s := closure (inl ⁻¹' U : Set X))).sdiff hx) fun h ↦ h.2 rfl
    have hs : inl '' (interior (closure (inl ⁻¹' U : Set X)) \ {x₀}) ⊆ closure U :=
      image_subset_iff.mpr fun a ha ↦
        continuous_inl.closure_preimage_subset U (interior_subset ha.1)
    change inl x ∈ U
    rw [← show interior (closure U) = U from hU]
    exact interior_maximal hs ho ⟨x, ⟨hxi, hne⟩, rfl⟩

/-- A Hausdorff left summand of a semiregular wedge is semiregular. -/
theorem semiregularSpace_left [T2Space X] [h : SemiregularSpace (WedgeAt X Y x₀ y₀)] :
    SemiregularSpace X := by
  have hx : IsClosed {x₀} := isClosed_singleton
  have hb := semiregularSpace_iff_isRegularOpen.mp h
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x W hxW hW ↦ ?_)
  by_cases hne : x = x₀
  · subst hne
    obtain ⟨U, hU, hg, hs⟩ := hb.exists_subset_of_mem_open
      (show glue ∈ inl '' W ∪ inr '' univ from .inl ⟨x, hxW, inl_base⟩)
      (isOpen_union_image hW isOpen_univ hxW (mem_univ y₀))
    have hm : x ∈ (inl ⁻¹' U : Set X) := by rwa [mem_preimage, inl_base]
    refine ⟨_, isRegularOpen_trace hx hU (.inl hm), hm, (preimage_mono hs).trans ?_⟩
    rw [preimage_union, inl_injective.preimage_image, inl_preimage_image_inr,
      ite_eq_left (mem_univ y₀)]
    exact union_subset Subset.rfl (singleton_subset_iff.mpr hxW)
  · obtain ⟨P, Q, hP, hQ, hxP, hxQ, hd⟩ := t2_separation hne
    have hn : x₀ ∉ closure (W ∩ P) := fun hc ↦ by
      obtain ⟨a, ha, hb⟩ := mem_closure_iff.mp hc Q hQ hxQ
      exact hd.le_bot ⟨hb.2, ha⟩
    obtain ⟨U, hU, hg, hs⟩ := hb.exists_subset_of_mem_open
      (mem_image_of_mem (inl (x₀ := x₀) (y₀ := y₀)) (show x ∈ W ∩ P from ⟨hxW, hxP⟩))
      (isOpen_image_inl_of_notMem (hW.inter hP) fun h ↦ hn (subset_closure h))
    have ht : (inl ⁻¹' U : Set X) ⊆ W ∩ P := by
      rw [← (inl_injective (x₀ := x₀) (y₀ := y₀)).preimage_image (W ∩ P)]
      exact preimage_mono hs
    exact ⟨_, isRegularOpen_trace hx hU (.inr fun h ↦ hn (closure_mono ht h)), hg,
      ht.trans inter_subset_left⟩

/-- A Hausdorff right summand of a semiregular wedge is semiregular. -/
theorem semiregularSpace_right [T2Space Y] [h : SemiregularSpace (WedgeAt X Y x₀ y₀)] :
    SemiregularSpace Y :=
  have := (Homeomorph.semiregularSpace_iff (swapHomeomorph (x₀ := x₀) (y₀ := y₀))).mp h
  semiregularSpace_left (x₀ := y₀) (y₀ := x₀)

end WedgeAt

namespace ClosedPointWedge

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- A closed-point wedge is pseudocompact if and only if both summands are. -/
theorem pseudocompactSpace_iff :
    PseudocompactSpace (ClosedPointWedge X Y) ↔ PseudocompactSpace X ∧ PseudocompactSpace Y :=
  (Homeomorph.pseudocompactSpace_iff equivWedgeAt).trans WedgeAt.pseudocompactSpace_iff

/-- A closed-point wedge is metacompact if and only if both summands are. -/
theorem metacompactSpace_iff :
    MetacompactSpace (ClosedPointWedge X Y) ↔ MetacompactSpace X ∧ MetacompactSpace Y :=
  (Homeomorph.metacompactSpace_iff equivWedgeAt).trans
    (WedgeAt.metacompactSpace_iff (isClosed_canonicalBasepoint hX)
      (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is countably paracompact if and only if both summands are. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (ClosedPointWedge X Y) ↔
      CountablyParacompactSpace X ∧ CountablyParacompactSpace Y :=
  (Homeomorph.countablyParacompactSpace_iff equivWedgeAt).trans
    (WedgeAt.countablyParacompactSpace_iff (isClosed_canonicalBasepoint hX)
      (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge has a sigma-locally finite base if and only if both summands do. -/
theorem sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (ClosedPointWedge X Y) ↔
      SigmaLocallyFiniteBase X ∧ SigmaLocallyFiniteBase Y :=
  (Homeomorph.sigmaLocallyFiniteBase_iff equivWedgeAt).trans
    (WedgeAt.sigmaLocallyFiniteBase_iff (isClosed_canonicalBasepoint hX)
      (isClosed_canonicalBasepoint hY))

/-- A Hausdorff left summand of a semiregular closed-point wedge is semiregular. -/
theorem semiregularSpace_left [T2Space X] [h : SemiregularSpace (ClosedPointWedge X Y)] :
    SemiregularSpace X :=
  have := (Homeomorph.semiregularSpace_iff equivWedgeAt).mp h
  WedgeAt.semiregularSpace_left (x₀ := canonicalBasepoint hX) (y₀ := canonicalBasepoint hY)

/-- A Hausdorff right summand of a semiregular closed-point wedge is semiregular. -/
theorem semiregularSpace_right [T2Space Y] [h : SemiregularSpace (ClosedPointWedge X Y)] :
    SemiregularSpace Y :=
  have := (Homeomorph.semiregularSpace_iff equivWedgeAt).mp h
  WedgeAt.semiregularSpace_right (x₀ := canonicalBasepoint hX) (y₀ := canonicalBasepoint hY)

end ClosedPointWedge
end TopologyByExample
