/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.DecoratedSuspension
public import TopologyByExample.Operators.TwoPoleTransfers

/-!
# Countable dense homogeneity of decorated suspensions and two-pole extensions

Let `X` be a nonempty separable space. In a decorated suspension of `X` (in particular in the
asymmetric and the `S₃`-decorated suspension) and in the two-pole extension of `X`, every open set
meeting a new point contains the whole copy of `X`, so a set containing a dense subset of `X` is
dense. Every homeomorphism maps `X` onto itself. Hence a countable dense subset `D` of `X` and the
set `D` together with one new point are countable dense subsets that no homeomorphism matches, and
none of these spaces is countable dense homogeneous.

## Catalogue forms

The theorems `asymmetricSuspension_cdh`, `s3DecoratedSuspension_cdh` and `twoPoleExtension_cdh`
state the transfer records in exactly the shape in which the catalogue verifier states them.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample

open Set TopologicalSpace

namespace OrdinalSumLeft

/-- An ordinal sum with a nonempty top is nonempty, whatever its base. -/
instance instNonempty {P X : Type*} [Nonempty P] : Nonempty (OrdinalSumLeft P X) :=
  ⟨top (Classical.arbitrary P)⟩

/-- If `X` is nonempty, a subset of `OrdinalSumLeft P X` containing the image of a dense subset of
`X` is dense. -/
theorem dense_of_image_base_subset {P X : Type*} [Preorder P] [TopologicalSpace X] [Nonempty X]
    {D : Set X} (hD : Dense D) {S : Set (OrdinalSumLeft P X)} (hS : base '' D ⊆ S) : Dense S := by
  rw [dense_iff_inter_open]
  intro U hU ⟨z, hz⟩
  have hne : (base (P := P) ⁻¹' U).Nonempty := by
    cases z with
    | base x => exact ⟨x, hz⟩
    | top p => exact ⟨Classical.arbitrary X, hU.2.2 p hz _⟩
  obtain ⟨x, hxU, hxD⟩ := dense_iff_inter_open.1 hD _ hU.1 hne
  exact ⟨_, hxU, hS ⟨x, hxD, rfl⟩⟩

end OrdinalSumLeft

namespace DecoratedSuspension

variable {A B : Type} {X : Type*} [PartialOrder A] [OrderBot A] [PartialOrder B] [OrderBot B]
  [TopologicalSpace X]

/-- A decorated suspension of a nonempty separable space is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace [Nonempty X] [SeparableSpace X]
    [Nonempty (PosetSum A B)] : ¬CountableDenseHomogeneousSpace (DecoratedSuspension A B X) := by
  rintro ⟨hc⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  obtain ⟨p⟩ := ‹Nonempty (PosetSum A B)›
  obtain ⟨h, hh⟩ := hc (OrdinalSumLeft.base '' D)
    (insert (OrdinalSumLeft.top p) (OrdinalSumLeft.base '' D)) (hDc.image _)
    (OrdinalSumLeft.dense_of_image_base_subset hDd subset_rfl) ((hDc.image _).insert _)
    (OrdinalSumLeft.dense_of_image_base_subset hDd (subset_insert _ _))
  have hp : OrdinalSumLeft.top p ∈ h '' (OrdinalSumLeft.base '' D) := hh ▸ mem_insert _ _
  obtain ⟨_, ⟨x, -, rfl⟩, hx⟩ := hp
  obtain ⟨y, hy⟩ := homeo_maps_base h x
  rw [hy] at hx
  nomatch hx

/-- The asymmetric suspension of any space is nonempty: it contains its decoration points. -/
instance asymmetricSuspension_nonempty : Nonempty (AsymmetricSuspension X) := inferInstance

/-- The `S₃`-decorated suspension of any space is nonempty: it contains its decoration points. -/
instance s3DecoratedSuspension_nonempty : Nonempty (S3DecoratedSuspension X) := inferInstance

/-- Catalogue form of the transfer `asymmetric-suspension-countable-dense-homogeneous`. -/
theorem asymmetricSuspension_cdh [Nonempty X] :
    SeparableSpace X → CountableDenseHomogeneousSpace (AsymmetricSuspension X) → False :=
  fun _ ↦ not_countableDenseHomogeneousSpace

/-- Catalogue form of the transfer `s3-decorated-suspension-countable-dense-homogeneous`. -/
theorem s3DecoratedSuspension_cdh [Nonempty X] :
    SeparableSpace X → CountableDenseHomogeneousSpace (S3DecoratedSuspension X) → False :=
  fun _ ↦ not_countableDenseHomogeneousSpace

end DecoratedSuspension

namespace TwoPoleExtension

variable {X : Type*} [TopologicalSpace X]

/-- If `X` is nonempty, a subset of `TwoPoleExtension X` containing the image of a dense subset of
`X` is dense. -/
theorem dense_of_image_base_subset [Nonempty X] {D : Set X} (hD : Dense D)
    {S : Set (TwoPoleExtension X)} (hS : base '' D ⊆ S) : Dense S := by
  rw [dense_iff_inter_open]
  intro U hU ⟨z, hz⟩
  have hne : (base ⁻¹' U).Nonempty := by
    cases z with
    | base x => exact ⟨x, hz⟩
    | pole b => exact ⟨Classical.arbitrary X, hU.2 b hz _⟩
  obtain ⟨x, hxU, hxD⟩ := dense_iff_inter_open.1 hD _ hU.1 hne
  exact ⟨_, hxU, hS ⟨x, hxD, rfl⟩⟩

/-- The two-pole extension of a nonempty separable space is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace [Nonempty X] [SeparableSpace X] :
    ¬CountableDenseHomogeneousSpace (TwoPoleExtension X) := by
  rintro ⟨hc⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  obtain ⟨h, hh⟩ := hc (base '' D) (insert (pole true) (base '' D)) (hDc.image _)
    (dense_of_image_base_subset hDd subset_rfl) ((hDc.image _).insert _)
    (dense_of_image_base_subset hDd (subset_insert _ _))
  have hp : pole true ∈ h '' (base '' D) := hh ▸ mem_insert _ _
  obtain ⟨_, ⟨x, -, rfl⟩, hx⟩ := hp
  obtain ⟨y, hy⟩ := homeo_maps_base h x
  rw [hy] at hx
  nomatch hx

end TwoPoleExtension

/-- Catalogue form of the transfer `two-pole-extension-countable-dense-homogeneous`. -/
theorem twoPoleExtension_cdh {X : Type*} [TopologicalSpace X] [Nonempty X] :
    SeparableSpace X → CountableDenseHomogeneousSpace (TwoPoleExtension X) → False :=
  fun _ ↦ TwoPoleExtension.not_countableDenseHomogeneousSpace

end TopologyByExample
