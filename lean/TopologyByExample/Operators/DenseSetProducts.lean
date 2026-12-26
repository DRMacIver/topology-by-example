/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
import Mathlib.Tactic.TypeStar

/-!
# Sums and products of spaces with conditions on dense sets

A nonisolated point makes a section of the product have empty interior. In a
submaximal product every subset of that section is closed. The same argument
applies to nodec products where one point is nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem dense_sum_of_traces {A : Set (X ⊕ Y)} (hl : Dense (Sum.inl ⁻¹' A))
    (hr : Dense (Sum.inr ⁻¹' A)) : Dense A := by
  rintro (x | y)
  · exact (continuous_inl.closure_preimage_subset A) (hl x)
  · exact (continuous_inr.closure_preimage_subset A) (hr y)

private theorem nowhereDense_preimage {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    {A : Set Y} (ha : IsNowhereDense A) : IsNowhereDense (f ⁻¹' A) := by
  rw [IsNowhereDense, ← ho.preimage_closure_eq_closure_preimage hc,
    ← ho.preimage_interior_eq_interior_preimage hc, show interior (closure A) = ∅ from ha,
    preimage_empty]

/-- Isolated points are dense in a disjoint sum precisely when they are dense in each summand. -/
theorem DenseIsolatedPoints.sum_iff :
    DenseIsolatedPoints (X ⊕ Y) ↔ DenseIsolatedPoints X ∧ DenseIsolatedPoints Y := by
  refine ⟨fun h ↦ ⟨h.of_isOpenEmbedding .inl, h.of_isOpenEmbedding .inr⟩, ?_⟩
  rintro ⟨hl, hr⟩
  apply dense_sum_of_traces
  · refine Dense.mono ?_ hl
    intro x hx
    change IsOpen ({Sum.inl x} : Set (X ⊕ Y))
    rw [← image_singleton]
    exact isOpenMap_inl _ hx
  · refine Dense.mono ?_ hr
    intro y hy
    change IsOpen ({Sum.inr y} : Set (X ⊕ Y))
    rw [← image_singleton]
    exact isOpenMap_inr _ hy

/-- A disjoint sum is resolvable precisely when both summands are. -/
theorem ResolvableSpace.sum_iff :
    ResolvableSpace (X ⊕ Y) ↔ ResolvableSpace X ∧ ResolvableSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_isOpenMap isOpenMap_inl, h.of_isOpenMap isOpenMap_inr⟩, ?_⟩
  rintro ⟨⟨A, B, ha, hb, hab⟩, ⟨C, D, hc, hd, hcd⟩⟩
  refine ⟨{z | Sum.elim (· ∈ A) (· ∈ C) z}, {z | Sum.elim (· ∈ B) (· ∈ D) z},
    dense_sum_of_traces ha hc, dense_sum_of_traces hb hd,
    disjoint_left.mpr ?_⟩
  rintro (x | y)
  · exact fun hx hy ↦ disjoint_left.mp hab hx hy
  · exact fun hx hy ↦ disjoint_left.mp hcd hx hy

/-- A disjoint sum is submaximal precisely when both summands are. -/
theorem SubmaximalSpace.sum_iff :
    SubmaximalSpace (X ⊕ Y) ↔ SubmaximalSpace X ∧ SubmaximalSpace Y :=
  ⟨fun h ↦ ⟨h.of_isEmbedding .inl, h.of_isEmbedding .inr⟩,
    fun ⟨hl, hr⟩ _ ha ↦ isOpen_sum_iff.mpr
      ⟨hl _ (ha.preimage isOpenMap_inl), hr _ (ha.preimage isOpenMap_inr)⟩⟩

/-- A disjoint sum is nodec precisely when both summands are. -/
theorem NodecSpace.sum_iff : NodecSpace (X ⊕ Y) ↔ NodecSpace X ∧ NodecSpace Y :=
  ⟨fun h ↦ ⟨h.of_isEmbedding .inl, h.of_isEmbedding .inr⟩,
    fun ⟨hl, hr⟩ _ ha ↦ isClosed_sum_iff.mpr
      ⟨hl _ (nowhereDense_preimage isOpenMap_inl continuous_inl ha),
        hr _ (nowhereDense_preimage isOpenMap_inr continuous_inr ha)⟩⟩

/-- A disjoint sum is T₁⁄₂ precisely when both summands are. -/
theorem THalfSpace.sum_iff : THalfSpace (X ⊕ Y) ↔ THalfSpace X ∧ THalfSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_injective Sum.inl_injective continuous_inl,
    h.of_injective Sum.inr_injective continuous_inr⟩, ?_⟩
  rintro ⟨hl, hr⟩ (x | y)
  · rw [← image_singleton]
    exact (hl x).imp (isOpenMap_inl _) (isClosedMap_inl _)
  · rw [← image_singleton]
    exact (hr y).imp (isOpenMap_inr _) (isClosedMap_inr _)

/-- A pair of isolated points is isolated in the product. -/
theorem DenseIsolatedPoints.prod (h : DenseIsolatedPoints X) (k : DenseIsolatedPoints Y) :
    DenseIsolatedPoints (X × Y) := by
  refine (Dense.prod h k).mono ?_
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  change IsOpen ({(x, y)} : Set (X × Y))
  rw [← singleton_prod_singleton]
  exact IsOpen.prod hx hy

/-- For nonempty factors, density of isolated points is equivalent to density in both factors. -/
theorem DenseIsolatedPoints.prod_iff [Nonempty X] [Nonempty Y] :
    DenseIsolatedPoints (X × Y) ↔ DenseIsolatedPoints X ∧ DenseIsolatedPoints Y :=
  ⟨fun h ↦ ⟨h.map continuous_fst isOpenMap_fst Prod.fst_surjective.denseRange,
    h.map continuous_snd isOpenMap_snd Prod.snd_surjective.denseRange⟩,
    fun ⟨hl, hr⟩ ↦ hl.prod hr⟩

/-- A resolvable factor makes the product resolvable. -/
theorem ResolvableSpace.prod_left : ResolvableSpace X → ResolvableSpace (X × Y) :=
  of_isOpenMap isOpenMap_fst

private theorem open_section {y : Y} (hy : IsOpen ({y} : Set Y)) :
    IsOpenMap (fun x : X ↦ (x, y)) := by
  intro A ha
  rw [← prod_singleton]
  exact ha.prod hy

/-- A section over an isolated point is open, so resolvability restricts to the other factor. -/
theorem ResolvableSpace.of_prod : ResolvableSpace (X × Y) → HasIsolatedPoint Y →
    ResolvableSpace X := by
  rintro h ⟨y, hy⟩
  exact h.of_isOpenMap (open_section hy)

/-- A nonempty second factor allows submaximality to descend to the first. -/
theorem SubmaximalSpace.of_prod [Nonempty Y] : SubmaximalSpace (X × Y) → SubmaximalSpace X :=
  of_isEmbedding (isEmbedding_prodMkLeft (Classical.arbitrary Y))

/-- A nonempty second factor allows the nodec condition to descend to the first. -/
theorem NodecSpace.of_prod [Nonempty Y] : NodecSpace (X × Y) → NodecSpace X :=
  of_isEmbedding (isEmbedding_prodMkLeft (Classical.arbitrary Y))

/-- A nonempty second factor allows T₁⁄₂ to descend to the first. -/
theorem THalfSpace.of_prod [Nonempty Y] : THalfSpace (X × Y) → THalfSpace X :=
  (of_injective (isEmbedding_prodMkLeft (Classical.arbitrary Y)).injective
    (isEmbedding_prodMkLeft _).continuous)

/-- Openness can be tested on each section over a discrete factor. -/
private theorem isOpen_sections [DiscreteTopology Y] {A : Set (X × Y)}
    (h : ∀ y, IsOpen ((fun x ↦ (x, y)) ⁻¹' A)) : IsOpen A := by
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro ⟨x, y⟩ hx
  exact ⟨_, image_preimage_subset (fun x ↦ (x, y)) A,
    open_section (isOpen_discrete {y}) _ (h y), mem_image_of_mem _ hx⟩

/-- A discrete factor preserves submaximality. -/
theorem SubmaximalSpace.prod_discrete :
    SubmaximalSpace X → DiscreteTopology Y → SubmaximalSpace (X × Y) := by
  intro h _ A ha
  exact isOpen_sections fun y ↦ h _ (ha.preimage (open_section (isOpen_discrete {y})))

/-- A discrete factor preserves the nodec condition. -/
theorem NodecSpace.prod_discrete : NodecSpace X → DiscreteTopology Y → NodecSpace (X × Y) := by
  intro h _ A ha
  refine isOpen_compl_iff.mp (isOpen_sections fun y ↦ ?_)
  exact (h _ (nowhereDense_preimage (open_section (isOpen_discrete {y}))
    (isEmbedding_prodMkLeft y).continuous ha)).isOpen_compl

/-- A discrete factor preserves T₁⁄₂. -/
theorem THalfSpace.prod_discrete : THalfSpace X → DiscreteTopology Y → THalfSpace (X × Y) := by
  rintro h _ ⟨x, y⟩
  rw [← singleton_prod_singleton]
  exact (h x).imp (fun ho ↦ ho.prod (isOpen_discrete _))
    fun hc ↦ hc.prod (isClosed_discrete _)

/-- If T₁⁄₂ holds in a product, either the first factor is T₁ or the second is discrete. -/
theorem THalfSpace.product_constraint : THalfSpace (X × Y) → T1Space X ∨ DiscreteTopology Y := by
  intro h
  by_cases hy : ∀ y : Y, IsOpen ({y} : Set Y)
  · exact Or.inr (discreteTopology_iff_isOpen_singleton.mpr hy)
  push Not at hy
  obtain ⟨y, hy⟩ := hy
  refine Or.inl ⟨fun x ↦ ?_⟩
  rcases h (x, y) with ho | hc
  · have hop := isOpenMap_snd _ ho
    rw [image_singleton] at hop
    exact (hy hop).elim
  · have hi := isEmbedding_prodMkLeft (X := X) y
    rw [← preimage_image_eq {x} hi.injective, image_singleton]
    exact hc.preimage hi.continuous

/-- In a submaximal product at least one factor must be discrete. -/
theorem SubmaximalSpace.product_constraint :
    SubmaximalSpace (X × Y) → DiscreteTopology X ∨ DiscreteTopology Y := by
  intro h
  by_cases hy : ∀ y : Y, IsOpen ({y} : Set Y)
  · exact Or.inr (discreteTopology_iff_isOpen_singleton.mpr hy)
  push Not at hy
  obtain ⟨y, hy⟩ := hy
  refine Or.inl (discreteTopology_iff_forall_isOpen.mpr fun A ↦ isClosed_compl_iff.mp ?_)
  have hi := isEmbedding_prodMkLeft (X := X) y
  rw [← preimage_image_eq Aᶜ hi.injective]
  apply IsClosed.preimage hi.continuous
  apply iff_empty_interior.mp h
  refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
  have hzy : z.2 = y := by
    obtain ⟨x, _, rfl⟩ := interior_subset hz
    rfl
  have he : Prod.snd '' interior ((fun x ↦ (x, y)) '' Aᶜ) = {y} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨z, hz, hzy⟩)
    rintro _ ⟨w, hw, rfl⟩
    obtain ⟨x, _, rfl⟩ := interior_subset hw
    rfl
  exact hy (he ▸ isOpenMap_snd _ isOpen_interior)

/-- If a point of the second factor is nowhere dense, the first factor of a nodec
product must be discrete. -/
theorem NodecSpace.discrete_of_nowhereDense (h : NodecSpace (X × Y)) {y : Y}
    (hy : IsNowhereDense ({y} : Set Y)) : DiscreteTopology X := by
  refine discreteTopology_iff_forall_isOpen.mpr fun A ↦ isClosed_compl_iff.mp ?_
  have hi := isEmbedding_prodMkLeft (X := X) y
  rw [← preimage_image_eq Aᶜ hi.injective]
  refine (h _ ((nowhereDense_preimage isOpenMap_snd continuous_snd hy).mono ?_)).preimage
    hi.continuous
  rintro _ ⟨x, _, rfl⟩
  rfl

end TopologyByExample
