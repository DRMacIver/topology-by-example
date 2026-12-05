/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteMetricBiconnected
public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# The complete counterexample is nonseparably connected

Every separable subspace meets only countably many open bulks. Its carrier
image therefore lies in a sigma-compact subspace of a metrizable biconnected
space, which is totally disconnected. The singleton-core and disconnected
fiber properties then force every separable connected subset to be a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal Function

namespace TopologyByExample

/-- Every sigma-compact subspace of a metrizable biconnected space is totally disconnected. -/
theorem isTotallyDisconnected_of_isSigmaCompact_of_biconnectedSpace
    {X : Type*} [MetricSpace X] [BiconnectedSpace X] {S : Set X}
    (hS : IsSigmaCompact S) : IsTotallyDisconnected S := by
  let : SigmaCompactSpace S := isSigmaCompact_iff_sigmaCompactSpace.mp hS
  apply totallyDisconnectedSpace_subtype_iff.mp
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton]
  intro x
  let C : Set X := (Subtype.val : S → X) '' connectedComponent x
  have hCp : IsPreconnected C :=
    isPreconnected_connectedComponent.image Subtype.val continuous_subtypeVal.continuousOn
  let : SigmaCompactSpace (connectedComponent x) := isClosed_connectedComponent.sigmaCompactSpace
  have hCσ : IsSigmaCompact C := by
    have h := isSigmaCompact_range
      (continuous_subtypeVal.comp (continuous_subtypeVal : Continuous
        (Subtype.val : connectedComponent x → S)))
    simpa only [C, range_comp, Subtype.range_coe] using h
  let : SigmaCompactSpace C := isSigmaCompact_iff_sigmaCompactSpace.mp hCσ
  let : BiconnectedSpace C := biconnectedSpace_of_isPreconnected hCp
  have hsub : Subsingleton C :=
    subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace
  intro y hy z hz
  have he : (⟨y.val, ⟨y, hy, rfl⟩⟩ : C) = ⟨z.val, ⟨z, hz, rfl⟩⟩ := hsub.elim _ _
  exact Subtype.ext (congrArg (fun q : C ↦ q.val) he)

namespace Conj5Complete

open MetricAmalgam Conj5ThinSeed

variable (hCH : continuum.{0} = aleph 1)

/-- The original countable gluing core is a dispersion set of the complete example. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (Space hCH) := by
  let : Countable Conj5Carrier.core.points := Conj5Carrier.core.countable.to_subtype
  let : Countable Core := DiscreteCore.equiv.injective.countable
  exact ⟨range (MetricAmalgam.core (port hCH) (isometry_port hCH)), countable_range _,
    @MetricAmalgam.isTotallyDisconnected_compl_core (Copies hCH) Core (Piece hCH)
      inferInstance inferInstance (fun _ ↦ inferInstance) (port hCH) (isometry_port hCH)
      inferInstance inferInstance (fun _ ↦ inferInstance)
      (fun i ↦ Conj5CompletePieces.totallyDisconnectedSpace i.1)⟩

/-- The bounded carrier is itself biconnected. -/
theorem biconnected_carrier : BiconnectedSpace (Carrier hCH) := by
  let : PreconnectedSpace (Conj5Carrier.constructedSet hCH) :=
    isPreconnected_iff_preconnectedSpace.mp (Conj5Carrier.isPreconnected_constructedSet hCH)
  let e : Conj5Carrier.constructedSet hCH ≃ₜ Carrier hCH := BoundedMetric.homeomorph.symm
  let : PreconnectedSpace (Carrier hCH) :=
    e.surjective.denseRange.preconnectedSpace e.continuous
  refine ⟨?_⟩
  intro A B hA hB hdis _
  by_cases ha : A.Subsingleton
  · exact Or.inl ha
  by_cases hb : B.Subsingleton
  · exact Or.inr hb
  obtain ⟨p, ⟨hpA, hpB⟩, _⟩ := carrier_core_intersection hCH A B hA hB ha hb
  exact False.elim (disjoint_left.mp hdis hpA hpB)

/-- The global coordinate map into the bounded carrier. -/
def coordinateMap : Space hCH → Carrier hCH :=
  MetricAmalgam.map (port hCH) (isometry_port hCH)
    (fun i ↦ Conj5CompletePieces.map i.1 (Conj5Carrier.core_subset_constructedSet hCH))
    (coreMap hCH)
    (fun i ↦ Conj5CompletePieces.lipschitz_map i.1
      (Conj5Carrier.core_subset_constructedSet hCH))
    (fun i k ↦ Conj5CompletePieces.map_port i.1
      (Conj5Carrier.core_subset_constructedSet hCH) k)

/-- The coordinate map is continuous. -/
theorem continuous_coordinateMap : Continuous (coordinateMap hCH) :=
  (MetricAmalgam.lipschitz_map (port hCH) (isometry_port hCH)
    (fun i ↦ Conj5CompletePieces.map i.1 (Conj5Carrier.core_subset_constructedSet hCH))
    (coreMap hCH)
    (fun i ↦ Conj5CompletePieces.lipschitz_map i.1
      (Conj5Carrier.core_subset_constructedSet hCH))
    (fun i k ↦ Conj5CompletePieces.map_port i.1
      (Conj5Carrier.core_subset_constructedSet hCH) k)).continuous

/-- Every fiber of the coordinate map is totally disconnected. -/
theorem isTotallyDisconnected_coordinateMap_fiber (m : Carrier hCH) :
    IsTotallyDisconnected (coordinateMap hCH ⁻¹' {m}) := by
  exact @MetricAmalgam.isTotallyDisconnected_fiber (Copies hCH) Core (Carrier hCH) (Piece hCH)
    inferInstance inferInstance (fun _ ↦ inferInstance) inferInstance
    (port hCH) (isometry_port hCH)
    (fun i ↦ Conj5CompletePieces.map i.1 (Conj5Carrier.core_subset_constructedSet hCH))
    (coreMap hCH)
    (fun i ↦ Conj5CompletePieces.lipschitz_map i.1
      (Conj5Carrier.core_subset_constructedSet hCH))
    (fun i k ↦ Conj5CompletePieces.map_port i.1
      (Conj5Carrier.core_subset_constructedSet hCH) k)
    inferInstance inferInstance (fun _ ↦ inferInstance)
    (fun i ↦ Conj5CompletePieces.totallyDisconnectedSpace i.1)
    (fun i x k ↦ Conj5CompletePieces.eq_port_of_map_eq i.1
      (Conj5Carrier.core_subset_constructedSet hCH) x k) m

/-- The compact carrier image assigned to one piece. -/
def pieceCarrier (i : Copies hCH) : Set (Carrier hCH) :=
  range (fun p : i.1.piece.points ↦ (⟨⟨p.val, i.1.subset p.property⟩⟩ : Carrier hCH))

/-- Each piece's Cantor image is compact in the bounded carrier. -/
theorem isCompact_pieceCarrier (i : Copies hCH) : IsCompact (pieceCarrier hCH i) := by
  apply isCompact_range
  exact BoundedMetric.homeomorph.symm.continuous.comp (continuous_subtypeVal.subtype_mk _)

/-- A padded piece maps into its compact Cantor image together with the countable core. -/
theorem map_piece_subset (i : Copies hCH) (x : Piece hCH i) :
    Conj5CompletePieces.map i.1 (Conj5Carrier.core_subset_constructedSet hCH) x ∈
      range (coreMap hCH) ∪ pieceCarrier hCH i := by
  rcases x with ⟨x | k⟩
  · right
    exact ⟨i.1.homeomorph (actualStripData.projection
      (Conj5CompletePieces.normalizedHomeomorph i.1 x)), rfl⟩
  · exact Or.inl ⟨⟨k.val.val⟩, rfl⟩

/-- The core image is sigma-compact. -/
theorem isSigmaCompact_coreMap : IsSigmaCompact (range (coreMap hCH)) := by
  let : Countable Conj5Carrier.core.points := Conj5Carrier.core.countable.to_subtype
  let : Countable Core := DiscreteCore.equiv.injective.countable
  have he : range (coreMap hCH) = ⋃ k : Core, {coreMap hCH k} := by simp
  rw [he]
  exact isSigmaCompact_iUnion_of_isCompact _ (fun _ ↦ isCompact_singleton)

/-- The indices of the open bulks met by a given set. -/
def metBulks (A : Set (Space hCH)) : Set (Copies hCH) :=
  {i | (A ∩ (range (ofPiece (port hCH) (isometry_port hCH) i) \
    range (MetricAmalgam.core (port hCH) (isometry_port hCH)))).Nonempty}

/-- A separable subspace meets only countably many open bulks. -/
theorem countable_metBulks {A : Set (Space hCH)} (hA : IsSeparable A) :
    (metBulks hCH A).Countable := by
  let : SeparableSpace A := hA.separableSpace
  let U (i : Copies hCH) : Set A := (Subtype.val : A → Space hCH) ⁻¹'
    (range (ofPiece (port hCH) (isometry_port hCH) i) \
      range (MetricAmalgam.core (port hCH) (isometry_port hCH)))
  have hd : (metBulks hCH A).PairwiseDisjoint U := by
    intro i _ j _ hij
    exact (pairwise_disjoint_bulk (port hCH) (isometry_port hCH) hij).preimage _
  apply hd.countable_of_isOpen
  · intro i _
    exact (isOpen_bulk (port hCH) (isometry_port hCH) i).preimage continuous_subtypeVal
  · intro i hi
    obtain ⟨p, hpA, hpB⟩ := hi
    exact ⟨⟨p, hpA⟩, hpB⟩

/-- The carrier core together with the Cantor images of all bulks met by a set. -/
def carrierHull (A : Set (Space hCH)) : Set (Carrier hCH) :=
  range (coreMap hCH) ∪ ⋃ i ∈ metBulks hCH A, pieceCarrier hCH i

/-- A separable subset has a sigma-compact carrier hull. -/
theorem isSigmaCompact_carrierHull {A : Set (Space hCH)} (hA : IsSeparable A) :
    IsSigmaCompact (carrierHull hCH A) := by
  have hi : IsSigmaCompact (⋃ i ∈ metBulks hCH A, pieceCarrier hCH i) :=
    isSigmaCompact_biUnion (countable_metBulks hCH hA)
      (fun i _ ↦ (isCompact_pieceCarrier hCH i).isSigmaCompact)
  rw [carrierHull, union_eq_iUnion]
  apply isSigmaCompact_iUnion
  intro b
  cases b
  · exact hi
  · exact isSigmaCompact_coreMap hCH

/-- A set's coordinate image lies in its carrier hull. -/
theorem image_coordinateMap_subset_carrierHull (A : Set (Space hCH)) :
    coordinateMap hCH '' A ⊆ carrierHull hCH A := by
  rintro m ⟨x, hxA, rfl⟩
  by_cases hxC : x ∈ range (MetricAmalgam.core (port hCH) (isometry_port hCH))
  · obtain ⟨k, rfl⟩ := hxC
    left
    exact ⟨k, (MetricAmalgam.map_core _ _ _ _ _ _ k).symm⟩
  · obtain ⟨i, y, rfl⟩ := exists_piece (port hCH) (isometry_port hCH) x
    have hi : i ∈ metBulks hCH A :=
      ⟨_, hxA, mem_range_self y, hxC⟩
    rcases map_piece_subset hCH i y with hc | hp
    · exact Or.inl hc
    · exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, hp⟩)

/-- Every separable connected subset of the constructed complete space is a singleton. -/
theorem isNonseparablyConnected :
    ∀ A : Set (Space hCH), IsSeparable A → IsPreconnected A → A.Subsingleton := by
  let : BiconnectedSpace (Carrier hCH) := biconnected_carrier hCH
  intro A hAs hAp
  have hHull := isTotallyDisconnected_of_isSigmaCompact_of_biconnectedSpace
    (isSigmaCompact_carrierHull hCH hAs)
  have himage : (coordinateMap hCH '' A).Subsingleton := hHull _
    (image_coordinateMap_subset_carrierHull hCH A)
    (hAp.image _ (continuous_coordinateMap hCH).continuousOn)
  by_contra hn
  exact not_subsingleton_image_of_totallyDisconnected_fibers
    (isTotallyDisconnected_coordinateMap_fiber hCH) hAp hn himage

/-- Every separable subspace of the constructed complete space is totally disconnected. -/
theorem isTotallyDisconnected_of_isSeparable {A : Set (Space hCH)} (hA : IsSeparable A) :
    IsTotallyDisconnected A := by
  intro C hCA hCc
  exact isNonseparablyConnected hCH C (hA.mono hCA) hCc

end Conj5Complete

end TopologyByExample
