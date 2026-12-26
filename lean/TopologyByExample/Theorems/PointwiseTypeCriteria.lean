/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseCountableType
public import TopologyByExample.Theorems.CompactCharacterCoherence
import Mathlib.Tactic.TypeStar

/-!
# Pointwise countable type

The existing definition in terms of neighbourhood filters is used throughout.
A compact witness through a point interacts with proper and open maps and
with the compact-cover games.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable type implies pointwise countable type. -/
theorem CountableTypeSpace.pointwise (h : CountableTypeSpace X) : PointwiseCountableType X :=
  h.at_point

/-- One compact witness in a homogeneous space suffices for pointwise countable type. -/
theorem HasCompactSetOfCountableCharacter.pointwise [HomogeneousSpace X]
    (h : HasCompactSetOfCountableCharacter X) : PointwiseCountableType X :=
  h.at_point

namespace PointwiseCountableType

/-- Pointwise countable type gives a nonempty compact witness in a nonempty space. -/
theorem nonempty_witness [Nonempty X] (h : PointwiseCountableType X) :
    HasCompactSetOfCountableCharacter X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact HasCountableTypeAt.exists_compact (h x)

/-- Pointwise countable type is preserved by open continuous surjections. -/
theorem image (h : PointwiseCountableType X) {f : X → Y} (hc : Continuous f)
    (ho : IsOpenMap f) (hs : Function.Surjective f) : PointwiseCountableType Y := by
  intro y
  obtain ⟨x, rfl⟩ := hs y
  exact HasCountableTypeAt.image (h x) hc ho

/-- Pointwise countable type pulls back along proper maps. -/
theorem preimage (h : PointwiseCountableType Y) {f : X → Y} (hp : IsProperMap f) :
    PointwiseCountableType X :=
  fun x ↦ HasCountableTypeAt.preimage (h (f x)) hp

/-- Pointwise countable type is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) : PointwiseCountableType X ↔ PointwiseCountableType Y :=
  ⟨fun h ↦ h.image e.continuous e.isOpenMap e.surjective,
    fun h ↦ h.image e.symm.continuous e.symm.isOpenMap e.symm.surjective⟩

/-- Surjections inducing the topology preserve and reflect pointwise countable type. -/
theorem induced_iff {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    PointwiseCountableType X ↔ PointwiseCountableType Y := by
  obtain ⟨ho, hp⟩ := CountableTypeSpace.open_proper hi hs
  exact ⟨fun h ↦ h.image hi.continuous ho hs, fun h ↦ h.preimage hp⟩

/-- Pointwise countable type passes to Gδ subspaces of regular Hausdorff spaces. -/
theorem gδ [RegularSpace Y] [T2Space Y] (h : PointwiseCountableType Y) {e : X → Y}
    (he : IsEmbedding e) (hg : IsGδ (range e)) : PointwiseCountableType X :=
  fun x ↦ HasCountableTypeAt.gδ (h (e x)) he hg

/-- Countable products preserve pointwise countable type. -/
theorem pi {ι : Type*} [Countable ι] {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, PointwiseCountableType (A i)) : PointwiseCountableType (∀ i, A i) :=
  fun x ↦ HasCountableTypeAt.pi (z := x) fun i ↦ h i (x i)

/-- Pointwise countable type is unchanged by taking a countable power. -/
theorem power_iff : PointwiseCountableType (ℕ → X) ↔ PointwiseCountableType X :=
  ⟨fun h ↦ h.image (continuous_apply 0) (isOpenMap_eval 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩,
    fun h ↦ pi fun _ ↦ h⟩

/-- Binary products preserve pointwise countable type. -/
theorem prod (hx : PointwiseCountableType X) (hy : PointwiseCountableType Y) :
    PointwiseCountableType (X × Y) :=
  fun z ↦ HasCountableTypeAt.prod (hx z.1) (hy z.2)

/-- Nonempty binary products reflect pointwise countable type. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    PointwiseCountableType (X × Y) ↔ PointwiseCountableType X ∧ PointwiseCountableType Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨fun h ↦ ⟨h.image continuous_fst isOpenMap_fst fun z ↦ ⟨(z, y), rfl⟩,
    h.image continuous_snd isOpenMap_snd fun z ↦ ⟨(x, z), rfl⟩⟩, fun h ↦ h.1.prod h.2⟩

/-- Sums preserve and reflect pointwise countable type. -/
theorem sum_iff :
    PointwiseCountableType (X ⊕ Y) ↔ PointwiseCountableType X ∧ PointwiseCountableType Y := by
  refine ⟨fun h ↦ ⟨h.preimage IsClosedEmbedding.inl.isProperMap,
    h.preimage IsClosedEmbedding.inr.isProperMap⟩, ?_⟩
  rintro ⟨hx, hy⟩ (x | y)
  · exact HasCountableTypeAt.image (hx x) continuous_inl isOpenMap_inl
  exact HasCountableTypeAt.image (hy y) continuous_inr isOpenMap_inr

/-- Hausdorff spaces of pointwise countable type have countable character at Gδ points. -/
theorem firstCountable [T2Space X] (h : PointwiseCountableType X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : FirstCountableTopology X :=
  ⟨fun x ↦ HasCountableTypeAt.firstCountableAt (h x) (hg x)⟩

/-- The compact test for closed sets holds in Hausdorff spaces of pointwise countable type. -/
theorem coherent [T2Space X] (h : PointwiseCountableType X) : CompactlyCoherentSpace X :=
  HasCountableTypeAt.coherent h

/-- Regular spaces of pointwise countable type also satisfy the compact test. -/
theorem coherent_of_regular [RegularSpace X] (h : PointwiseCountableType X) :
    CompactlyCoherentSpace X :=
  HasCountableTypeAt.coherent_of_regular h

open CoverGames

/-- On spaces of pointwise countable type, k-Menger selection gives hemicompactness. -/
theorem hemicompact (h : PointwiseCountableType X) (hm : Wins .compact .fin .sequence X) :
    CompactTests.Hemicompact X :=
  (pointwiseCountableType_kMenger_iff h).mp hm

/-- A k-Menger space of pointwise countable type has compact neighbourhoods at each point. -/
theorem weaklyLocallyCompact (h : PointwiseCountableType X)
    (hm : Wins .compact .fin .sequence X) : WeaklyLocallyCompactSpace X :=
  (weaklyLocallyCompact_iff_canHitCompact hm).mpr (canHitCompact_of_pointwiseCountableType h)

end PointwiseCountableType

/-- The Kolmogorov quotient preserves and reflects pointwise countable type. -/
theorem KolmogorovQuotient.pointwiseCountableType_iff :
    PointwiseCountableType (SeparationQuotient X) ↔ PointwiseCountableType X :=
  (PointwiseCountableType.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

end TopologyByExample
