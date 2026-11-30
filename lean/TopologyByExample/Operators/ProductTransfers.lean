/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Paracompactness

/-!
# Products with an indiscrete factor, and the factors of a product

If `Y` is indiscrete, the open sets of `X × Y` are exactly the sets `U ×ˢ univ` with `U` open in
`X`: the first projection `X × Y → X` is inducing, and it is surjective when `Y` is nonempty. A
surjective inducing map `f : X' → X` identifies the open sets of `X'` with those of `X` (`U ↦ f ⁻¹'
U`), so every property defined from the lattice of open sets passes both ways along it. We prove
this for Lindelöfness, extremal disconnectedness, countable paracompactness and being of second
category, and deduce the corresponding statements for `X × Y`. Moreover, when `Y` has two distinct
points, every point `(x, y)` of `X × Y` is in the closure of its twin `(x, y')`, so every nonempty
set of `X × Y` has an accumulation point and `X × Y` is limit point compact.

Separately, a separable, first countable or second countable product of two spaces has the property
in each factor whose companion is nonempty, and likewise for discreteness: the projection onto a
factor is a continuous surjection, and the factor embeds in the product as a slice.

They complement the transfer results of `Operators/Product.lean`.

## Main statements

* `Topology.IsInducing.lindelofSpace_iff_of_surjective`,
  `Topology.IsInducing.extremallyDisconnected_iff_of_surjective`,
  `Topology.IsInducing.countablyParacompactSpace_iff_of_surjective`,
  `Topology.IsInducing.isMeagre_univ_iff_of_surjective`: invariance along surjective inducing maps;
* `TopologyByExample.isInducing_fst_of_indiscreteTopology`,
  `TopologyByExample.isOpen_prod_iff_of_indiscreteTopology`: the open sets of `X × Y` for `Y`
  indiscrete;
* `TopologyByExample.limitPointCompact_prod_of_indiscreteTopology`,
  `TopologyByExample.lindelofSpace_prod_iff_of_indiscreteTopology`,
  `TopologyByExample.extremallyDisconnected_prod_iff_of_indiscreteTopology`,
  `TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology`,
  `TopologyByExample.not_isMeagre_univ_prod_iff_of_indiscreteTopology`;
* `TopologyByExample.separableSpace_of_prod_left`,
  `TopologyByExample.firstCountableTopology_of_prod_left`,
  `TopologyByExample.secondCountableTopology_of_prod_left`,
  `TopologyByExample.discreteTopology_of_prod_left`, and their `_right` forms.

## Tags

product, indiscrete, inducing map, Lindelöf, extremally disconnected, countably paracompact,
meagre, separable, first countable, second countable, discrete

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

/-! ### Invariance along surjective inducing maps -/

namespace Topology.IsInducing

variable {X' X : Type*} [TopologicalSpace X'] [TopologicalSpace X] {f : X' → X}

/-- A surjective inducing map is an open map. -/
theorem isOpenMap_of_surjective (hf : IsInducing f) (hs : Surjective f) : IsOpenMap f :=
  hf.isOpenMap (hs.range_eq ▸ isOpen_univ)

/-- Along a surjective inducing map, the domain is Lindelöf if and only if the codomain is. -/
theorem lindelofSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    LindelofSpace X' ↔ LindelofSpace X := by
  rw [← isLindelof_univ_iff, ← isLindelof_univ_iff, hf.isLindelof_iff, image_univ_of_surjective hs]

/-- Along a surjective inducing map, the domain is extremally disconnected if and only if the
codomain is. -/
theorem extremallyDisconnected_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    ExtremallyDisconnected X' ↔ ExtremallyDisconnected X := by
  have ho := hf.isOpenMap_of_surjective hs
  refine ⟨fun h ↦ ⟨fun U hU ↦ ?_⟩, fun h ↦ ⟨fun U' hU' ↦ ?_⟩⟩
  · have : IsOpen (f ⁻¹' closure U) := by
      rw [ho.preimage_closure_eq_closure_preimage hf.continuous]
      exact h.open_closure _ (hU.preimage hf.continuous)
    simpa [image_preimage_eq _ hs] using ho _ this
  · obtain ⟨U, hU, rfl⟩ := hf.isOpen_iff.1 hU'
    rw [← ho.preimage_closure_eq_closure_preimage hf.continuous]
    exact (h.open_closure U hU).preimage hf.continuous

/-- Along a surjective inducing map, a set is nowhere dense in the codomain if its preimage is
nowhere dense in the domain. -/
theorem isNowhereDense_image_of_surjective (hf : IsInducing f) (hs : Surjective f) {t : Set X'}
    (ht : IsNowhereDense t) : IsNowhereDense (f '' t) := by
  have ho := hf.isOpenMap_of_surjective hs
  have h : f ⁻¹' interior (closure (f '' t)) = ∅ := by
    rw [ho.preimage_interior_eq_interior_preimage hf.continuous,
      ← hf.closure_eq_preimage_closure_image]
    exact ht
  unfold IsNowhereDense
  rw [← image_preimage_eq (interior (closure (f '' t))) hs, h, image_empty]

/-- Along a surjective inducing map, the domain is meagre in itself if and only if the codomain
is. -/
theorem isMeagre_univ_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    IsMeagre (univ : Set X') ↔ IsMeagre (univ : Set X) := by
  refine ⟨fun h ↦ ?_, fun h ↦ by
    simpa using h.preimage_of_isOpenMap hf.continuous (hf.isOpenMap_of_surjective hs)⟩
  obtain ⟨S, hSd, hSc, hS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  refine isMeagre_iff_countable_union_isNowhereDense.2
    ⟨image f '' S,
      forall_mem_image.2 fun t ht ↦ hf.isNowhereDense_image_of_surjective hs (hSd t ht),
      hSc.image _, fun x _ ↦ ?_⟩
  obtain ⟨x', rfl⟩ := hs x
  obtain ⟨t, ht, hx't⟩ := mem_sUnion.1 (hS (mem_univ x'))
  exact mem_sUnion.2 ⟨f '' t, mem_image_of_mem _ ht, mem_image_of_mem _ hx't⟩

/-- Along an inducing map, the open sets of the domain are saturated: a point with the same image
as a point of an open set lies in it. -/
theorem mem_of_isOpen_of_eq (hf : IsInducing f) {U : Set X'} (hU : IsOpen U) {a b : X'}
    (hab : f a = f b) (ha : a ∈ U) : b ∈ U := by
  obtain ⟨V, -, rfl⟩ := hf.isOpen_iff.1 hU
  exact (mem_preimage.2 (hab ▸ ha : f b ∈ V))

/-- Along a surjective inducing map, the domain is countably paracompact if and only if the
codomain is. -/
theorem countablyParacompactSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    TopologyByExample.CountablyParacompactSpace X' ↔ TopologyByExample.CountablyParacompactSpace X
    := by
  have ho := hf.isOpenMap_of_surjective hs
  refine ⟨fun h ↦ ⟨fun U hUc hUo hU ↦ ?_⟩, fun h ↦ ⟨fun U' hU'c hU'o hU' ↦ ?_⟩⟩
  · -- Pull the cover back, refine it upstairs and push the refinement down.
    obtain ⟨V, hVo, hV, hVf, hVU⟩ := h.locallyFinite_refinement (preimage f '' U)
      (hUc.image _) (forall_mem_image.2 fun u hu ↦ (hUo u hu).preimage hf.continuous)
      (by rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ])
    refine ⟨image f '' V, forall_mem_image.2 fun v hv ↦ ho _ (hVo v hv), ?_, ?_, ?_⟩
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨x', rfl⟩ := hs x
      obtain ⟨v, hv, hx'⟩ := mem_sUnion.1 (hV ▸ mem_univ x' : x' ∈ ⋃₀ V)
      exact mem_sUnion.2 ⟨f '' v, mem_image_of_mem _ hv, mem_image_of_mem _ hx'⟩
    · refine TopologyByExample.locallyFinite_subtype_iff.2 fun x ↦ ?_
      obtain ⟨x', rfl⟩ := hs x
      obtain ⟨t, ht, htf⟩ := TopologyByExample.locallyFinite_subtype_iff.1 hVf x'
      obtain ⟨t', ht't, ht'o, hx't'⟩ := mem_nhds_iff.1 ht
      have hfin : {v ∈ V | (v ∩ t').Nonempty}.Finite :=
        htf.subset fun v hv ↦ ⟨hv.1, hv.2.mono (inter_subset_inter_right _ ht't)⟩
      refine ⟨f '' t', ho.image_mem_nhds (ht'o.mem_nhds hx't'), (hfin.image (image f)).subset ?_⟩
      rintro _ ⟨⟨v, hv, rfl⟩, _, ⟨a, ha, rfl⟩, b, hb, hab⟩
      exact ⟨v, ⟨hv, b, hf.mem_of_isOpen_of_eq (hVo v hv) hab.symm ha, hb⟩, rfl⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      exact ⟨u, hu, (image_mono hvu).trans (image_preimage_subset f u)⟩
  · -- Push the cover down, refine it downstairs and pull the refinement back.
    obtain ⟨V, hVo, hV, hVf, hVU⟩ := h.locallyFinite_refinement (image f '' U')
      (hU'c.image _) (forall_mem_image.2 fun u hu ↦ ho _ (hU'o u hu)) (by
        refine eq_univ_of_forall fun x ↦ ?_
        obtain ⟨x', rfl⟩ := hs x
        obtain ⟨u, hu, hx'⟩ := mem_sUnion.1 (hU' ▸ mem_univ x' : x' ∈ ⋃₀ U')
        exact mem_sUnion.2 ⟨f '' u, mem_image_of_mem _ hu, mem_image_of_mem _ hx'⟩)
    refine ⟨preimage f '' V, forall_mem_image.2 fun v hv ↦ (hVo v hv).preimage hf.continuous,
      ?_, ?_, ?_⟩
    · rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hV, preimage_univ]
    · refine TopologyByExample.locallyFinite_subtype_iff.2 fun x' ↦ ?_
      obtain ⟨t, ht, htf⟩ := TopologyByExample.locallyFinite_subtype_iff.1 hVf (f x')
      refine ⟨f ⁻¹' t, hf.continuous.continuousAt.preimage_mem_nhds ht,
        (htf.image (preimage f)).subset ?_⟩
      rintro _ ⟨⟨v, hv, rfl⟩, z, hzv, hzt⟩
      exact ⟨v, ⟨hv, f z, hzv, hzt⟩, rfl⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      refine ⟨u, hu, fun a ha ↦ ?_⟩
      obtain ⟨b, hb, hab⟩ := hvu ha
      exact hf.mem_of_isOpen_of_eq (hU'o u hu) hab hb

end Topology.IsInducing

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Products with an indiscrete factor -/

section Indiscrete

variable [IndiscreteTopology Y]

/-- If `Y` is indiscrete, the topology of `X × Y` is induced by the first projection. -/
theorem isInducing_fst_of_indiscreteTopology : IsInducing (Prod.fst : X × Y → X) :=
  ⟨by rw [instTopologicalSpaceProd, IndiscreteTopology.eq_top Y, induced_top, inf_top_eq]⟩

/-- If `Y` is indiscrete, the open sets of `X × Y` are exactly the sets `U ×ˢ univ` with `U` open
in `X`. -/
theorem isOpen_prod_iff_of_indiscreteTopology {W : Set (X × Y)} :
    IsOpen W ↔ ∃ U : Set X, IsOpen U ∧ W = U ×ˢ univ := by
  simp only [isInducing_fst_of_indiscreteTopology.isOpen_iff, prod_univ, eq_comm]

/-- If `Y` is indiscrete and has two distinct points, every nonempty subset of `X × Y` has an
accumulation point: the twin `(x, y')` of any of its points `(x, y)`, with `y' ≠ y`. -/
theorem exists_accPt_prod_of_indiscreteTopology [Nontrivial Y] {s : Set (X × Y)}
    (hs : s.Nonempty) : ∃ p, AccPt p (𝓟 s) := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hs
  obtain ⟨y', hy'⟩ := exists_ne y
  refine ⟨(x, y'), accPt_iff_nhds.2 fun U hU ↦
    ⟨(x, y), ⟨?_, hxy⟩, fun h ↦ hy' (congrArg Prod.snd h).symm⟩⟩
  obtain ⟨W, hWU, hWo, hW⟩ := mem_nhds_iff.1 hU
  exact hWU (isInducing_fst_of_indiscreteTopology.mem_of_isOpen_of_eq (a := (x, y'))
    (b := (x, y)) hWo rfl hW)

/-- If `Y` is indiscrete and has two distinct points, `X × Y` is limit point compact: every
infinite subset has an accumulation point. -/
theorem limitPointCompact_prod_of_indiscreteTopology [Nontrivial Y] :
    ∀ s : Set (X × Y), s.Infinite → ∃ p, AccPt p (𝓟 s) :=
  fun _ hs ↦ exists_accPt_prod_of_indiscreteTopology hs.nonempty

/-- If `Y` is indiscrete, then `X × Y` is limit point compact unless `Y` has at most one point:
the form of `TopologyByExample.limitPointCompact_prod_of_indiscreteTopology` with the case split on
`Y` made explicit. -/
theorem subsingleton_or_limitPointCompact_prod_of_indiscreteTopology :
    Subsingleton Y ∨ ∀ s : Set (X × Y), s.Infinite → ∃ p, AccPt p (𝓟 s) := by
  rcases subsingleton_or_nontrivial Y with h | h
  exacts [Or.inl h, Or.inr limitPointCompact_prod_of_indiscreteTopology]

/-- If `Y` is indiscrete and nonempty, `X × Y` is Lindelöf if and only if `X` is. -/
theorem lindelofSpace_prod_iff_of_indiscreteTopology [Nonempty Y] :
    LindelofSpace (X × Y) ↔ LindelofSpace X :=
  isInducing_fst_of_indiscreteTopology.lindelofSpace_iff_of_surjective Prod.fst_surjective

/-- If `Y` is indiscrete and nonempty, `X × Y` is extremally disconnected if and only if `X`
is. -/
theorem extremallyDisconnected_prod_iff_of_indiscreteTopology [Nonempty Y] :
    ExtremallyDisconnected (X × Y) ↔ ExtremallyDisconnected X :=
  isInducing_fst_of_indiscreteTopology.extremallyDisconnected_iff_of_surjective Prod.fst_surjective

/-- If `Y` is indiscrete and nonempty, `X × Y` is countably paracompact if and only if `X` is. -/
theorem countablyParacompactSpace_prod_iff_of_indiscreteTopology [Nonempty Y] :
    CountablyParacompactSpace (X × Y) ↔ CountablyParacompactSpace X :=
  isInducing_fst_of_indiscreteTopology.countablyParacompactSpace_iff_of_surjective
    Prod.fst_surjective

/-- If `Y` is indiscrete and nonempty, `X × Y` is of second category (not meagre in itself) if and
only if `X` is. -/
theorem not_isMeagre_univ_prod_iff_of_indiscreteTopology [Nonempty Y] :
    ¬IsMeagre (univ : Set (X × Y)) ↔ ¬IsMeagre (univ : Set X) :=
  (isInducing_fst_of_indiscreteTopology.isMeagre_univ_iff_of_surjective Prod.fst_surjective).not

end Indiscrete

/-! ### The factors of a product -/

section Factors

/-- If `X × Y` is separable and `Y` is nonempty, then `X` is separable. -/
theorem separableSpace_of_prod_left [Nonempty Y] [SeparableSpace (X × Y)] : SeparableSpace X :=
  DenseRange.separableSpace (f := (Prod.fst : X × Y → X)) Prod.fst_surjective.denseRange
    continuous_fst

/-- If `X × Y` is separable and `X` is nonempty, then `Y` is separable. -/
theorem separableSpace_of_prod_right [Nonempty X] [SeparableSpace (X × Y)] : SeparableSpace Y :=
  DenseRange.separableSpace (f := (Prod.snd : X × Y → Y)) Prod.snd_surjective.denseRange
    continuous_snd

/-- If `X × Y` is first countable and `Y` is nonempty, then `X` is first countable. -/
theorem firstCountableTopology_of_prod_left [Nonempty Y] [FirstCountableTopology (X × Y)] :
    FirstCountableTopology X :=
  (isEmbedding_prodMkLeft (Classical.arbitrary Y)).firstCountableTopology

/-- If `X × Y` is first countable and `X` is nonempty, then `Y` is first countable. -/
theorem firstCountableTopology_of_prod_right [Nonempty X] [FirstCountableTopology (X × Y)] :
    FirstCountableTopology Y :=
  (isEmbedding_prodMkRight (Classical.arbitrary X)).firstCountableTopology

/-- If `X × Y` is second countable and `Y` is nonempty, then `X` is second countable. -/
theorem secondCountableTopology_of_prod_left [Nonempty Y] [SecondCountableTopology (X × Y)] :
    SecondCountableTopology X :=
  (isEmbedding_prodMkLeft (Classical.arbitrary Y)).secondCountableTopology

/-- If `X × Y` is second countable and `X` is nonempty, then `Y` is second countable. -/
theorem secondCountableTopology_of_prod_right [Nonempty X] [SecondCountableTopology (X × Y)] :
    SecondCountableTopology Y :=
  (isEmbedding_prodMkRight (Classical.arbitrary X)).secondCountableTopology

/-- If `X × Y` is discrete and `Y` is nonempty, then `X` is discrete. -/
theorem discreteTopology_of_prod_left [Nonempty Y] [DiscreteTopology (X × Y)] :
    DiscreteTopology X :=
  (isEmbedding_prodMkLeft (Classical.arbitrary Y)).discreteTopology

/-- If `X × Y` is discrete and `X` is nonempty, then `Y` is discrete. -/
theorem discreteTopology_of_prod_right [Nonempty X] [DiscreteTopology (X × Y)] :
    DiscreteTopology Y :=
  (isEmbedding_prodMkRight (Classical.arbitrary X)).discreteTopology

end Factors

end TopologyByExample
