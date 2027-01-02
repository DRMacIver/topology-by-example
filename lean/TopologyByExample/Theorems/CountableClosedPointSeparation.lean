/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveTestsPoints
public import TopologyByExample.Theorems.CompactPointConsequences
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.SmallClassRetraction
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Tactic.TypeStar

/-!
# Countable separation at closed points of the Kolmogorov quotient

The quotient allows the same separation condition to handle spaces with
nontrivial classes of topologically indistinguishable points. It applies to
pseudonormal spaces when these classes are countable, and to collectionwise
Hausdorff T₀ spaces without any assumption on point closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample

/-- In the Kolmogorov quotient, disjoint open sets separate a closed point
from a countable closed discrete set missing it. -/
@[expose] def CountableClosedPointSeparation (X : Type*) [TopologicalSpace X] : Prop :=
  CurveTests.Separates (SeparationQuotient X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem CurveTests.Separates.pull (h : CurveTests.Separates Y) (e : X ≃ₜ Y) :
    CurveTests.Separates X := by
  intro x D hx hd hi hc hn
  have hs := h (e x) (e '' D) (by simpa only [image_singleton] using e.isClosedMap _ hx)
    (e.isClosedMap _ hd) (hi.image e.isInducing) (hc.image e)
    (by rintro ⟨y, hy, hxy⟩; exact hn (e.injective hxy ▸ hy))
  simpa only [← image_singleton, preimage_image_eq _ e.injective] using hs.preimage e.continuous

namespace CountableClosedPointSeparation

private theorem quotient_homeomorph (e : X ≃ₜ Y) :
    Nonempty (SeparationQuotient X ≃ₜ SeparationQuotient Y) := by
  let f := SeparationQuotient.lift (mk ∘ e) (fun _ _ h ↦ mk_eq_mk.mpr (h.map e.continuous))
  let g := SeparationQuotient.lift (mk ∘ e.symm)
    (fun _ _ h ↦ mk_eq_mk.mpr (h.map e.symm.continuous))
  refine ⟨⟨⟨f, g, ?_, ?_⟩, continuous_lift_iff.mpr (continuous_mk.comp e.continuous),
    continuous_lift_iff.mpr (continuous_mk.comp e.symm.continuous)⟩⟩
  · intro x
    obtain ⟨x, rfl⟩ := surjective_mk x
    exact congrArg mk (e.symm_apply_apply x)
  · intro y
    obtain ⟨y, rfl⟩ := surjective_mk y
    exact congrArg mk (e.apply_symm_apply y)

/-- The separation condition is invariant under homeomorphism. -/
theorem congr (e : X ≃ₜ Y) :
    CountableClosedPointSeparation X ↔ CountableClosedPointSeparation Y := by
  obtain ⟨f⟩ := quotient_homeomorph e
  exact ⟨fun h ↦ CurveTests.Separates.pull h f.symm, fun h ↦ CurveTests.Separates.pull h f⟩

/-- In a T₀ space the condition can be checked directly. -/
theorem t0_iff [T0Space X] : CountableClosedPointSeparation X ↔ CurveTests.Separates X :=
  ⟨fun h ↦ CurveTests.Separates.pull h homeomorphOfT0Space,
    fun h ↦ h.pull homeomorphOfT0Space.symm⟩

/-- Identifying indistinguishable points does not change the condition. -/
theorem quotient_iff :
    CountableClosedPointSeparation (SeparationQuotient X) ↔ CountableClosedPointSeparation X :=
  t0_iff

/-- A collectionwise Hausdorff T₀ space separates the enlarged discrete set. -/
theorem of_cwh [T0Space X] [CollectionwiseHausdorffSpace X] :
    CountableClosedPointSeparation X :=
  t0_iff.mpr CurveTests.separates_of_collectionwiseHausdorff

/-- The preimage of a countable set under the quotient map is countable. -/
theorem of_pseudonormal [PseudonormalSpace X]
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : CountableClosedPointSeparation X := by
  have := SmallClassRetraction.pseudonormal hf
  exact CurveTests.separates_of_pseudonormal

/-- Normality passes to the quotient and separates any two disjoint closed sets. -/
theorem of_normal [h : NormalSpace X] : CountableClosedPointSeparation X := by
  have := KolmogorovQuotient.normalSpace_iff.mpr h
  have := PseudonormalSpace.of_normal (X := SeparationQuotient X)
  exact CurveTests.separates_of_pseudonormal

/-- Regularity separates any point from a closed set missing it. -/
theorem of_regular [h : RegularSpace X] : CountableClosedPointSeparation X := by
  have := KolmogorovQuotient.regularSpace_iff.mpr h
  intro x D _ hd _ _ hx
  rwa [separatedNhds_iff_disjoint, nhdsSet_singleton, disjoint_nhds_nhdsSet, hd.closure_eq]

/-- In an R₀ space all points of the quotient are closed. -/
theorem preregular [R0Space X] (h : CountableClosedPointSeparation X) : R1Space X := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  apply SeparationQuotient.t2Space_iff.mp
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := h x {y} isClosed_singleton isClosed_singleton
    subsingleton_singleton.isDiscrete (countable_singleton _) hxy
  exact ⟨U, V, hu, hv, hx rfl, hy rfl, hd⟩

/-- Closed points and closed discrete sets have closed images in the quotient. -/
theorem separates (h : CountableClosedPointSeparation X) : CurveTests.Separates X := by
  intro x D hx hd hi hc hn
  have hs := h (mk x) (mk '' D) (by simpa only [image_singleton] using isClosedMap_mk _ hx)
    (isClosedMap_mk _ hd) (hi.image isInducing_mk) (hc.image mk)
    (by rintro ⟨d, hD, he⟩; exact hn ((mk_eq_mk.mp he).specializes.mem_closed hd hD))
  obtain ⟨U, V, hu, hv, ha, hb, hdis⟩ := hs
  exact ⟨mk ⁻¹' U, mk ⁻¹' V, hu.preimage continuous_mk, hv.preimage continuous_mk,
    singleton_subset_iff.mpr (ha rfl), image_subset_iff.mp hb, hdis.preimage _⟩

/-- Countable closed discrete sets in the original space have disjoint expansions. -/
theorem expand (h : CountableClosedPointSeparation X) (D : Set X) (hc : IsClosed D)
    (hd : IsDiscrete D) (ht : D.Countable) :
    ∃ U : D → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, i.val ∈ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  have : Countable D := ht
  obtain ⟨f, hi⟩ := Countable.exists_injective_nat D
  have sep (x : D) : SeparatedNhds ({x.val} : Set X) (D \ {x.val}) :=
    h.separates _ _ (isClosed_of_subset_discrete_closed
      (singleton_subset_iff.mpr x.property) hd hc)
      (isClosed_of_subset_discrete_closed sdiff_subset hd hc) (hd.mono sdiff_subset)
      (ht.mono sdiff_subset) (by simp)
  choose U V hu hv hx hy hdis using sep
  let W (x : D) := U x ∩ ⋂ y ∈ f ⁻¹' Iio (f x), V y
  have dis (x y : D) (hxy : f x < f y) : Disjoint (W x) (W y) :=
    (hdis x).mono inter_subset_left (inter_subset_right.trans (iInter₂_subset x hxy))
  refine ⟨W, fun x ↦ (hu x).inter (((finite_Iio (f x)).preimage hi.injOn).isOpen_biInter
    fun y _ ↦ hv y), fun x ↦ ⟨hx x rfl, mem_iInter₂.mpr fun y hy' ↦ ?_⟩, ?_⟩
  · exact hy y ⟨x.property, fun he ↦ (show f y < f x from hy').ne
      (congrArg f (Subtype.ext he)).symm⟩
  · intro x y hxy
    exact (lt_or_gt_of_ne (hi.ne hxy)).elim (dis x y) fun h ↦ (dis y x h).symm

open Filter in
/-- At countable extent these are all the required expansions. -/
theorem collectionwiseHausdorff (h : CountableClosedPointSeparation X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    CollectionwiseHausdorffSpace X :=
  ⟨fun D hc hd ↦ h.expand D hc hd (countableExtent_iff.mp he D hc hd)⟩

end CountableClosedPointSeparation

/-- Compactness of point closures passes in both directions through the projection. -/
theorem CompactPointClosures.quotient_iff :
    CompactPointClosures (SeparationQuotient X) ↔ CompactPointClosures X := by
  have h (x : X) : IsCompact (closure ({mk x} : Set (SeparationQuotient X))) ↔
      IsCompact (closure ({x} : Set X)) := by
    rw [iff_comm, isInducing_mk.isCompact_iff, image_mk_closure, image_singleton]
  refine ⟨fun hc x ↦ (h x).mp (hc _), fun hc q ↦ ?_⟩
  obtain ⟨x, rfl⟩ := surjective_mk q
  exact (h x).mpr (hc x)

end TopologyByExample
