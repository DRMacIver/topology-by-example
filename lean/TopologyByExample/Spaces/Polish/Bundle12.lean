/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.CompleteBiconnectedPart07
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle12
public import TopologyByExample.Theorems.SetTheoretic.Bundle10

/-!
# `TopologyByExample.Spaces.Polish.Bundle12`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompleteMetricBiconnected
section _Consolidated_001

/-!
# A complete metric biconnected space without a dispersion point under CH

The space is the complete metric amalgam of the explicitly constructed thin
seeds parametrized over the Cantor witnesses in the CH carrier. Each piece
is repeated over the real numbers. The resulting space is nonseparable,
biconnected, and remains connected after every finite deletion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5Complete

open Conj5ThinSeed MetricAmalgam

variable (hCH : continuum.{0} = aleph 1)

/-- The actual index family, with uncountably many copies of each parametrization. -/
abbrev Copies := Index hCH actualStripData × ℝ

instance : Nonempty (Copies hCH) := by
  have := nonempty_index hCH actualStripData
  infer_instance

local instance : Infinite Conj5Carrier.core.points := Conj5Carrier.infinite_core

/-- The full countable core with its unit-discrete complete metric. -/
abbrev Core := Conj5CompletePieces.Core Conj5Carrier.core.points

instance : Infinite Core := Infinite.of_injective DiscreteCore.equiv.symm
  DiscreteCore.equiv.symm.injective

/-- The complete piece at a repeated index. -/
abbrev Piece (i : Copies hCH) := Conj5CompletePieces.Space i.1

instance (i : Copies hCH) : TotallyDisconnectedSpace (Piece hCH i) :=
  Conj5CompletePieces.totallyDisconnectedSpace i.1

/-- The isometric core inclusion in each piece. -/
def port (i : Copies hCH) : Core → Piece hCH i := Conj5CompletePieces.port i.1

/-- Each piece contains the same core isometrically. -/
theorem isometry_port (i : Copies hCH) : Isometry (port hCH i) :=
  Conj5CompletePieces.isometry_port i.1

/-- The actual complete metric counterexample. -/
abbrev Space := MetricAmalgam.Space (port hCH) (isometry_port hCH)

instance : CompleteSpace (Space hCH) := inferInstance

instance : Infinite (Space hCH) := Infinite.of_injective
  (MetricAmalgam.core (port hCH) (isometry_port hCH))
  (MetricAmalgam.isometry_core (port hCH) (isometry_port hCH)).injective

/-- Every color in a finitely punctured piece is detected on its surviving core. -/
theorem detects_colors : DetectsColors (port hCH) :=
  fun i ↦ Conj5CompletePieces.detects_ports i.1

/-- Every nonconstant finite-puncture coloring has infinitely many actual obstructing pieces. -/
theorem infinitely_many_obstructions (P : Set Core) (hP : P.Finite) (χ : Core → Bool)
    (hχ : ∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) :
    ∃ I : Set (Copies hCH), I.Infinite ∧
      ∀ i ∈ I, ObstructsColor (port hCH) (isometry_port hCH) i P χ := by
  obtain ⟨Q, hQ⟩ := exists_obstructing_piece hCH actualStripData P hP χ hχ
  refine ⟨range (fun r : ℝ ↦ (Q, r)), ?_, ?_⟩
  · exact Set.infinite_range_of_injective (fun _ _ he ↦ congrArg Prod.snd he)
  · rintro _ ⟨r, rfl⟩
    exact hQ

/-- Every finite puncture of the constructed complete metric space is connected. -/
theorem preconnectedSpace_compl_finite (F : Set (Space hCH)) (hF : F.Finite) :
    PreconnectedSpace ↥(Fᶜ) :=
  MetricAmalgam.preconnectedSpace_compl_finite (port hCH) (isometry_port hCH)
    (detects_colors hCH) (infinitely_many_obstructions hCH) F hF

/-- Every finite puncture is nonempty and connected. -/
theorem isConnected_compl_finite (F : Set (Space hCH)) (hF : F.Finite) :
    IsConnected Fᶜ :=
  ⟨hF.infinite_compl.nonempty,
    isPreconnected_iff_preconnectedSpace.mpr (preconnectedSpace_compl_finite hCH F hF)⟩

/-- The bounded carrier coordinate. -/
abbrev Carrier := Conj5CompletePieces.Carrier (Conj5Carrier.constructedSet hCH)

/-- The core inclusion in the bounded carrier. -/
def coreMap (k : Core) : Carrier hCH :=
  Conj5CompletePieces.coreMap (Conj5Carrier.core_subset_constructedSet hCH) k.val

/-- The bounded carrier retains the common-core intersection property. -/
theorem carrier_core_intersection (A B : Set (Carrier hCH))
    (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAn : ¬A.Subsingleton) (hBn : ¬B.Subsingleton) :
    (A ∩ B ∩ range (coreMap hCH)).Nonempty := by
  let e : Carrier hCH ≃ₜ Conj5Carrier.constructedSet hCH := BoundedMetric.homeomorph
  have hnA : ¬(e '' A).Subsingleton := by
    intro hs
    exact hAn fun x hx y hy ↦ e.injective (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  have hnB : ¬(e '' B).Subsingleton := by
    intro hs
    exact hBn fun x hx y hy ↦ e.injective (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  obtain ⟨z, ⟨⟨x, hx, hxz⟩, ⟨y, hy, hyz⟩⟩, hzD⟩ :=
    Conj5Carrier.constructed_core_intersection hCH (e '' A) (e '' B)
      (hA.image e e.continuous.continuousOn) (hB.image e e.continuous.continuousOn) hnA hnB
  have hxy : x = y := e.injective (hxz.trans hyz.symm)
  refine ⟨x, ⟨hx, hxy ▸ hy⟩, ⟨⟨z.val, hzD⟩⟩, ?_⟩
  apply e.injective
  rw [hxz]
  exact Subtype.ext rfl

/-- The complete metric counterexample is biconnected and has no dispersion point. -/
theorem biconnected_no_dispersion :
    BiconnectedSpace (Space hCH) ∧ ¬HasDispersionPoint (Space hCH) := by
  let hDM := Conj5Carrier.core_subset_constructedSet hCH
  exact @MetricAmalgam.biconnected_no_dispersion (Copies hCH) Core (Piece hCH)
    inferInstance inferInstance (fun _ ↦ inferInstance) (port hCH) (isometry_port hCH)
    inferInstance inferInstance (fun _ ↦ inferInstance)
    (fun i ↦ Conj5CompletePieces.totallyDisconnectedSpace i.1) inferInstance
    (detects_colors hCH) (infinitely_many_obstructions hCH)
    (Carrier hCH) inferInstance
    (fun i ↦ Conj5CompletePieces.map i.1 hDM) (coreMap hCH)
    (fun i ↦ Conj5CompletePieces.lipschitz_map i.1 hDM)
    (fun i k ↦ Conj5CompletePieces.map_port i.1 hDM k)
    (fun i x k ↦ Conj5CompletePieces.eq_port_of_map_eq i.1 hDM x k)
    (carrier_core_intersection hCH)

/-- The constructed complete metric space is nonseparable. -/
theorem not_separableSpace : ¬SeparableSpace (Space hCH) := by
  apply MetricAmalgam.not_separableSpace (port hCH) (isometry_port hCH)
  · intro hc
    have : Countable (Copies hCH) := hc
    have := nonempty_index hCH actualStripData
    let Q : Index hCH actualStripData := Classical.choice this
    have hR : Countable ℝ :=
      (show Function.Injective (fun r : ℝ ↦ (Q, r)) from
        fun _ _ he ↦ congrArg Prod.snd he).countable
    exact not_countable hR
  · intro i
    obtain ⟨x, hx⟩ := actualStripData.exists_nonport
    exact ⟨Conj5CompletePieces.inclusion i.1 x,
      Conj5CompletePieces.inclusion_notMem_range_port i.1 hx⟩

/-- Under CH, there exists a nonseparable complete metric counterexample. -/
theorem exists_counterexample (hCH : continuum.{0} = aleph 1) :
    ∃ (X : Type) (_m : MetricSpace X), CompleteSpace X ∧ Nontrivial X ∧
      BiconnectedSpace X ∧ ¬HasDispersionPoint X ∧ ¬SeparableSpace X ∧
      ∀ F : Set X, F.Finite → IsConnected Fᶜ := by
  refine ⟨Space hCH, inferInstance, inferInstance, inferInstance,
    (biconnected_no_dispersion hCH).1, (biconnected_no_dispersion hCH).2,
    not_separableSpace hCH, ?_⟩
  exact isConnected_compl_finite hCH

end TopologyByExample.Conj5Complete

end
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompleteMetricBiconnectedProfile
section _Consolidated_002

/-!
# Content profile declarations for the CH complete metric biconnected space

This file exposes the standalone property declarations for
`TopologyByExample.Conj5Complete.Space` used by the content catalogue.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologicalSpace

namespace TopologyByExample.CompleteMetricBiconnected

/-- The CH non-separable completely metrizable biconnected space without a dispersion point. -/
abbrev Space (hCH : continuum.{0} = aleph 1) : Type :=
  TopologyByExample.Conj5Complete.Space hCH

/-- Under CH, the space is nonempty. -/
theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (Space hCH) :=
  inferInstance

/-- Under CH, the space is nontrivial. -/
theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (Space hCH) :=
  inferInstance

/-- Under CH, the space is completely metrizable. -/
theorem isCompletelyMetrizableSpace (hCH : continuum.{0} = aleph 1) :
    IsCompletelyMetrizableSpace (Space hCH) :=
  inferInstance

/-- Under CH, the space is biconnected. -/
theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (Space hCH) :=
  (TopologyByExample.Conj5Complete.biconnected_no_dispersion hCH).1

/-- Under CH, the space has no dispersion point. -/
theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (Space hCH) :=
  (TopologyByExample.Conj5Complete.biconnected_no_dispersion hCH).2

/-- Under CH, the space is not separable. -/
theorem not_separableSpace (hCH : continuum.{0} = aleph 1) :
    ¬SeparableSpace (Space hCH) :=
  TopologyByExample.Conj5Complete.not_separableSpace hCH

end TopologyByExample.CompleteMetricBiconnected

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CompleteMetricBiconnectedSeparable
section _Consolidated_003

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

end
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.DoubledBaireMillerSet
section _Consolidated_004

/-!
# A second-countable, Baire, non-homogeneous Lipham space under CH

We first construct a Baire variant `BaireMillerSet` of Miller's planar biconnected set under the
continuum hypothesis by interleaving an `ω₁`-enumeration of pairs `(O, W)` (a nonempty open set `O`
and a sequence `W : ℕ → Set carrier` of dense open subsets of `MillerPlane.carrier`) into the
transfinite recursion of `MillerCHRecursion`, selecting a fresh point `bairePoint ∈ O ∩ ⋂ n, W n`
outside the countable seed, all earlier local curves, and all earlier composants.

We then double a single non-seed point `p₀` of `BaireMillerSet` to obtain `DoubledBaireMillerSet`.
Under CH, `DoubledBaireMillerSet` is nondegenerate, $T_1$, non-Hausdorff, second-countable,
paracompact, Baire, biconnected, dispersion-free, has a countable dispersion set, is neither
$\sigma$-compact nor locally connected, and fails to be homogeneous (hence also fails to be
countable dense homogeneous). This closes the `second-countable = True` coordinate in the
Lipham-space classification as a complete 19-property witness under CH.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.BaireMiller

open MillerPlane MillerCH

/-! ### Part 1: Baire variant of Miller's biconnected set under CH -/

/-- A pair `(O, W)` consisting of a nonempty open set `O` and a sequence `W` of dense open sets
in `MillerPlane.carrier`. -/
def BaireTarget : Type :=
  {p : Set carrier × (ℕ → Set carrier) //
    IsOpen p.1 ∧ p.1.Nonempty ∧ ∀ n, IsOpen (p.2 n) ∧ Dense (p.2 n)}

/-- `BaireTarget` is nonempty (`(univ, fun _ ↦ univ)`). -/
theorem nonempty_baireTarget : Nonempty BaireTarget :=
  ⟨⟨(Set.univ, fun _ ↦ Set.univ), isOpen_univ,
    ⟨verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨0, by norm_num⟩, trivial⟩,
    fun _ ↦ ⟨isOpen_univ, dense_univ⟩⟩⟩

/-- There are at most continuum many `BaireTarget`s because `carrier` is second-countable. -/
theorem cardinal_baireTarget : #BaireTarget ≤ 𝔠 := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis carrier
  have : Countable B := hBc.to_subtype
  let code : BaireTarget → Set B × (ℕ → Set B) := fun T ↦
    ({b | (b : Set carrier) ⊆ T.val.1}, fun n ↦ {b | (b : Set carrier) ⊆ T.val.2 n})
  have hi : Function.Injective code := by
    intro T₁ T₂ he
    apply Subtype.ext
    apply Prod.ext
    · exact hB.eq_of_forall_subset_iff T₁.property.1 T₂.property.1 fun U hU ↦
        Set.ext_iff.mp (congrArg Prod.fst he) ⟨U, hU⟩
    · funext n
      exact hB.eq_of_forall_subset_iff (T₁.property.2.2 n).1 (T₂.property.2.2 n).1 fun U hU ↦
        Set.ext_iff.mp (congrFun (congrArg Prod.snd he) n) ⟨U, hU⟩
  have hB_le : #B ≤ ℵ₀ := Cardinal.mk_le_aleph0
  have hSetB : #(Set B) ≤ 𝔠 := by
    rw [Cardinal.mk_set, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero hB_le
  have hFun : #(ℕ → Set B) ≤ 𝔠 := by
    have h1 : #(ℕ → Set B) = #(Set B) ^ #ℕ := by
      simpa only [Cardinal.lift_id] using Cardinal.mk_arrow ℕ (Set B)
    rw [h1, Cardinal.mk_nat]
    calc #(Set B) ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right hSetB
      _ = 𝔠 := by
        rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  have hProd : #(Set B × (ℕ → Set B)) = #(Set B) * #(ℕ → Set B) := by
    simpa only [Cardinal.lift_id] using Cardinal.mk_prod (Set B) (ℕ → Set B)
  calc #BaireTarget ≤ #(Set B × (ℕ → Set B)) := Cardinal.mk_le_of_injective hi
    _ = #(Set B) * #(ℕ → Set B) := hProd
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' hSetB hFun
    _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le

/-- Under CH, `BaireTarget` admits an `OmegaOne`-indexed enumeration. -/
theorem exists_baire_enumeration (hCH : continuum.{0} = aleph 1) :
    ∃ enumBaire : OmegaOne → BaireTarget, Function.Surjective enumBaire := by
  have := nonempty_baireTarget
  have hc : #BaireTarget ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_baireTarget
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Every local curve has nowhere-dense trace in `MillerPlane.carrier`. -/
theorem isNowhereDense_localCurve {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ) :
    IsNowhereDense ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve) := by
  have hcl : IsClosed ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve) :=
    J.isCompact_curve.isClosed.preimage continuous_subtypeVal
  rw [IsNowhereDense, hcl.closure_eq]
  by_contra hne
  obtain ⟨v, hv⟩ := Set.ne_empty_iff_nonempty.mp hne
  have hv_curve : v.val ∈ J.curve := (interior_subset hv : v ∈ Subtype.val ⁻¹' J.curve)
  have hv_ht : v.val.2 ∈ Ioo (-1 : ℝ) 1 := J.height v.val hv_curve
  have hv_range : v ∈ range openVerticalPoint := by
    rw [range_openVerticalPoint]
    exact hv_ht
  obtain ⟨⟨x, y⟩, hxy⟩ := hv_range
  have hopen_pre : IsOpen (openVerticalPoint ⁻¹' interior (Subtype.val ⁻¹' J.curve)) :=
    isOpen_interior.preimage continuous_openVerticalPoint
  have hxy_mem : (x, y) ∈ openVerticalPoint ⁻¹' interior (Subtype.val ⁻¹' J.curve) := by
    rw [mem_preimage, hxy]
    exact hv
  have hopen_sec : IsOpen ((fun y' : OpenVerticalHeight ↦ (x, y')) ⁻¹'
      (openVerticalPoint ⁻¹' interior (Subtype.val ⁻¹' J.curve))) :=
    hopen_pre.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen_sec y hxy_mem
  let δ : ℝ := min ε (min (y.val - (-1)) (1 - y.val))
  have hδ : 0 < δ := lt_min hε (lt_min (by linarith [y.property.1]) (by linarith [y.property.2]))
  have hIoo_sub : Ioo (y.val - δ) (y.val + δ) ⊆ {t : ℝ | ((x : ℝ), t) ∈ J.curve} := by
    intro t ht
    have ht_band : t ∈ Ioo (-1 : ℝ) 1 := by
      have h1 : δ ≤ y.val - (-1) := (min_le_right _ _).trans (min_le_left _ _)
      have h2 : δ ≤ 1 - y.val := (min_le_right _ _).trans (min_le_right _ _)
      exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
    let t' : OpenVerticalHeight := ⟨t, ht_band⟩
    have hdist : dist t' y < ε := by
      change |t - y.val| < ε
      have h1 : δ ≤ ε := min_le_left _ _
      rw [abs_lt]
      exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
    exact (interior_subset (hball hdist) : openVerticalPoint (x, t') ∈ Subtype.val ⁻¹' J.curve)
  have hcnt : (Ioo (y.val - δ) (y.val + δ)).Countable :=
    (J.countable_fibre x).mono hIoo_sub
  have hcard : #(Ioo (y.val - δ) (y.val + δ)) ≤ ℵ₀ :=
    Cardinal.mk_le_aleph0_iff.mpr hcnt.to_subtype
  rw [Cardinal.mk_Ioo_real (by linarith)] at hcard
  exact not_le_of_gt Cardinal.aleph0_lt_continuum hcard

/-- Every singleton in `MillerPlane.carrier` is nowhere dense. -/
theorem isNowhereDense_singleton_carrier (x : carrier) :
    IsNowhereDense ({x} : Set carrier) := by
  rw [IsNowhereDense, isClosed_singleton.closure_eq]
  by_contra hne
  obtain ⟨y, hy⟩ := Set.ne_empty_iff_nonempty.mp hne
  have hyx : y = x := interior_subset hy
  subst hyx
  have hx_open : IsOpen ({y} : Set carrier) := by
    have : interior ({y} : Set carrier) = {y} :=
      Subset.antisymm interior_subset (singleton_subset_iff.mpr hy)
    rw [← this]
    exact isOpen_interior
  have hclopen : IsClopen ({y} : Set carrier) := ⟨isClosed_singleton, hx_open⟩
  have huniv : ({y} : Set carrier) = Set.univ :=
    (isClopen_iff.mp hclopen).resolve_left (singleton_nonempty y).ne_empty
  have hsub : Subsingleton carrier := by
    refine ⟨fun a b ↦ ?_⟩
    have ha : a ∈ ({y} : Set carrier) := huniv ▸ trivial
    have hb : b ∈ ({y} : Set carrier) := huniv ▸ trivial
    exact ha.trans hb.symm
  have hne2 : verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨0, by norm_num⟩ ≠
      verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨1, by norm_num⟩ := by
    intro h
    have h2 : (0 : ℝ) = 1 := congrArg (fun p : carrier ↦ p.val.2) h
    norm_num at h2
  exact hne2 (hsub.elim _ _)

/-- In `MillerPlane.carrier`, any `BaireTarget` contains a fresh point avoiding `seed`,
countably many local curves, and countably many composants. -/
theorem exists_baire_fresh_point {ι : Type*} [Countable ι]
    (T : BaireTarget) (history : ι → LocalCurve seedPlane)
    {D : Set carrier} (hD : D.Countable) :
    ∃ q : carrier,
      q ∈ T.val.1 ∧ (∀ n, q ∈ T.val.2 n) ∧ q ∉ seed ∧
      (∀ i, q.val ∉ (history i).curve) ∧ (∀ r ∈ D, q ∉ composant r) := by
  have : CompactSpace carrier := isCompact_iff_compactSpace.mp isCompact_carrier
  have hM1 : IsMeagre (⋃ n, (T.val.2 n)ᶜ) :=
    isMeagre_iUnion fun n ↦
      (show IsNowhereDense (T.val.2 n)ᶜ by
        rw [IsNowhereDense, (T.property.2.2 n).1.isClosed_compl.closure_eq, interior_compl,
          (T.property.2.2 n).2.closure_eq, compl_univ]).isMeagre
  have hM2 : IsMeagre seed := by
    have : seed = ⋃ s ∈ seed, ({s} : Set carrier) := by ext x; simp
    rw [this]
    exact isMeagre_biUnion seed_countable fun s _ ↦ (isNowhereDense_singleton_carrier s).isMeagre
  have hM3 : IsMeagre (⋃ i, (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (history i).curve) :=
    isMeagre_iUnion fun i ↦ (isNowhereDense_localCurve (history i)).isMeagre
  have hM4 : IsMeagre (⋃ r ∈ D, composant r) :=
    isMeagre_biUnion hD fun r _ ↦ indecomposable_carrier.isMeagre_composant r
  have hMall : IsMeagre
      ((⋃ n, (T.val.2 n)ᶜ) ∪ seed ∪
        (⋃ i, (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (history i).curve) ∪
        (⋃ r ∈ D, composant r)) :=
    ((hM1.union hM2).union hM3).union hM4
  obtain ⟨q, hq_not, hqO⟩ :=
    (dense_of_mem_residual hMall).exists_mem_open T.property.1 T.property.2.1
  refine ⟨q, hqO, fun n ↦ ?_, fun hs ↦ ?_, fun i hi ↦ ?_, fun r hr hrc ↦ ?_⟩
  · by_contra hnot
    exact hq_not (Or.inl (Or.inl (Or.inl (mem_iUnion.mpr ⟨n, hnot⟩))))
  · exact hq_not (Or.inl (Or.inl (Or.inr hs)))
  · exact hq_not (Or.inl (Or.inr (mem_iUnion.mpr ⟨i, hi⟩)))
  · exact hq_not (Or.inr (mem_biUnion hr hrc))

/-- Output of one stage of the Baire-Miller CH recursion. -/
structure BaireStagePair where
  /-- Fresh point chosen in the stage's separator. -/
  point : carrier
  /-- Fresh point chosen in the stage's Baire target. -/
  bairePoint : carrier
  /-- Local separating curve chosen for the stage's trace subset. -/
  curve : LocalCurve seedPlane
  /-- `point` lies outside the fixed seed. -/
  point_notMem_seed : point ∉ seed
  /-- `bairePoint` lies outside the fixed seed. -/
  bairePoint_notMem_seed : bairePoint ∉ seed
  /-- `bairePoint` lies in a different composant from `point`. -/
  bairePoint_notMem_composant : bairePoint ∉ composant point

/-- One transfinite stage of the Baire-Miller recursion. -/
theorem exists_baire_stage_step (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) (enumBaire : OmegaOne → BaireTarget) (a : OmegaOne)
    (old : ∀ b, b < a → BaireStagePair) :
    ∃ out : BaireStagePair,
      out.point.val ∈ (enumSep a).val ∧
      out.bairePoint ∈ (enumBaire a).val.1 ∧
      (∀ n, out.bairePoint ∈ (enumBaire a).val.2 n) ∧
      (∀ b (hb : b < a), out.point.val ∉ (old b hb).curve.curve) ∧
      (∀ b (hb : b < a), out.bairePoint.val ∉ (old b hb).curve.curve) ∧
      (∀ b (hb : b < a), out.point ∉ composant (old b hb).point ∧
        out.point ∉ composant (old b hb).bairePoint) ∧
      (∀ b (hb : b < a), out.bairePoint ∉ composant (old b hb).point ∧
        out.bairePoint ∉ composant (old b hb).bairePoint) ∧
      Disjoint out.curve.curve (insert out.point.val (insert out.bairePoint.val
        ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (enumTrace a).val) ∪
          range (fun b : Iio a ↦ (old b.val b.property).point.val) ∪
          range (fun b : Iio a ↦ (old b.val b.property).bairePoint.val)))) := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let B := enumSep a
  let δ := enumTrace a
  let T := enumBaire a
  let history : Iio a → LocalCurve seedPlane := fun b ↦ (old b.val b.property).curve
  let D : Set carrier :=
    range (fun b : Iio a ↦ (old b.val b.property).point) ∪
      range (fun b : Iio a ↦ (old b.val b.property).bairePoint)
  have hD : D.Countable := (countable_range _).union (countable_range _)
  obtain ⟨p, hpB, hpJ, hpD⟩ :=
    exists_fresh_point_of_localCurves B.property.1 B.property.2.1 B.property.2.2.1 B.property.2.2.2
      history hD
  have hp_notMem_seed : p ∉ seed := fun hpS ↦
    B.property.2.2.2.notMem_of_mem_left hpB (mem_image_of_mem _ hpS)
  obtain ⟨q, hqO, hqW, hq_notMem_seed, hqJ, hqD⟩ :=
    exists_baire_fresh_point T history (hD.insert p)
  have hq_not_p : q ∉ composant p := hqD p (mem_insert p D)
  have hδc : δ.val.Countable := seed_countable.mono δ.property.1
  have hδΔ : (Subtype.val : carrier → ℝ × ℝ) '' δ.val ⊆ seedPlane := image_mono δ.property.1
  let H : Set (ℝ × ℝ) :=
    insert p.val (insert q.val
      ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ δ.val) ∪
        range (fun b : Iio a ↦ (old b.val b.property).point.val) ∪
        range (fun b : Iio a ↦ (old b.val b.property).bairePoint.val)))
  have hH : H.Countable :=
    ((((seed_countable.mono sdiff_subset).image _).union (countable_range _)).union
      (countable_range _)).insert q.val |>.insert p.val
  have hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ.val) H := by
    rw [disjoint_left]
    rintro _ ⟨r, hrδ, rfl⟩ hmem
    rcases hmem with hEq | hEq | ((⟨s, ⟨_, hsnot⟩, hseq⟩ | ⟨b, hbeq⟩) | ⟨b, hbeq⟩)
    · exact hp_notMem_seed (Subtype.val_injective hEq ▸ δ.property.1 hrδ)
    · exact hq_notMem_seed (Subtype.val_injective hEq ▸ δ.property.1 hrδ)
    · exact hsnot (Subtype.val_injective hseq ▸ hrδ)
    · exact (old b.val b.property).point_notMem_seed
        (Subtype.val_injective hbeq ▸ δ.property.1 hrδ)
    · exact (old b.val b.property).bairePoint_notMem_seed
        (Subtype.val_injective hbeq ▸ δ.property.1 hrδ)
  obtain ⟨x, l, r, c, d, hl, hr, hc, hcd, hd, hδdense⟩ := δ.property.2
  obtain ⟨J, hJH, _⟩ := exists_localCurve hδc hH hδH x hl hr hc hcd hd hδdense
  refine ⟨⟨p, q, J.mono hδΔ, hp_notMem_seed, hq_notMem_seed, hq_not_p⟩,
    hpB, hqO, hqW, fun b hb ↦ hpJ ⟨b, hb⟩, fun b hb ↦ hqJ ⟨b, hb⟩,
    fun b hb ↦ ⟨hpD _ (Or.inl ⟨⟨b, hb⟩, rfl⟩), hpD _ (Or.inr ⟨⟨b, hb⟩, rfl⟩)⟩,
    fun b hb ↦ ⟨hqD _ (Or.inr (Or.inl ⟨⟨b, hb⟩, rfl⟩)), hqD _ (Or.inr (Or.inr ⟨⟨b, hb⟩, rfl⟩))⟩,
    by simpa only [LocalCurve.curve_mono] using hJH⟩

/-- The transfinite sequence of Baire-Miller stages. -/
def baireStages (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace)
    (enumBaire : OmegaOne → BaireTarget) : OmegaOne → BaireStagePair :=
  wellFounded_lt.fix fun a old ↦ (exists_baire_stage_step enumSep enumTrace enumBaire a old).choose

/-- Specification of `baireStages`. -/
theorem baireStages_spec (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace)
    (enumBaire : OmegaOne → BaireTarget) (a : OmegaOne) :
    (baireStages enumSep enumTrace enumBaire a).point.val ∈ (enumSep a).val ∧
      (baireStages enumSep enumTrace enumBaire a).bairePoint ∈ (enumBaire a).val.1 ∧
      (∀ n, (baireStages enumSep enumTrace enumBaire a).bairePoint ∈ (enumBaire a).val.2 n) ∧
      (∀ b < a, (baireStages enumSep enumTrace enumBaire a).point.val ∉
        (baireStages enumSep enumTrace enumBaire b).curve.curve) ∧
      (∀ b < a, (baireStages enumSep enumTrace enumBaire a).bairePoint.val ∉
        (baireStages enumSep enumTrace enumBaire b).curve.curve) ∧
      (∀ b < a, (baireStages enumSep enumTrace enumBaire a).point ∉
          composant (baireStages enumSep enumTrace enumBaire b).point ∧
        (baireStages enumSep enumTrace enumBaire a).point ∉
          composant (baireStages enumSep enumTrace enumBaire b).bairePoint) ∧
      (∀ b < a, (baireStages enumSep enumTrace enumBaire a).bairePoint ∉
          composant (baireStages enumSep enumTrace enumBaire b).point ∧
        (baireStages enumSep enumTrace enumBaire a).bairePoint ∉
          composant (baireStages enumSep enumTrace enumBaire b).bairePoint) ∧
      Disjoint (baireStages enumSep enumTrace enumBaire a).curve.curve
        (insert (baireStages enumSep enumTrace enumBaire a).point.val
          (insert (baireStages enumSep enumTrace enumBaire a).bairePoint.val
            ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (enumTrace a).val) ∪
              range (fun b : Iio a ↦ (baireStages enumSep enumTrace enumBaire b.val).point.val) ∪
              range (fun b : Iio a ↦
                (baireStages enumSep enumTrace enumBaire b.val).bairePoint.val)))) := by
  rw [baireStages, WellFounded.fix_eq]
  exact (exists_baire_stage_step enumSep enumTrace enumBaire a
    (fun b _ ↦ baireStages enumSep enumTrace enumBaire b)).choose_spec

/-- The Baire-Miller subset built from fixed enumerations. -/
def baireMillerSetOf (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace)
    (enumBaire : OmegaOne → BaireTarget) : Set carrier :=
  seed ∪ range (fun a ↦ (baireStages enumSep enumTrace enumBaire a).point) ∪
    range (fun a ↦ (baireStages enumSep enumTrace enumBaire a).bairePoint)

/-- Fixed CH enumeration of good separators. -/
abbrev eSep (hCH : continuum.{0} = aleph 1) : OmegaOne → GoodSeparator :=
  (exists_separator_enumeration hCH).choose

/-- Fixed CH enumeration of good trace subsets. -/
abbrev eTr (hCH : continuum.{0} = aleph 1) : OmegaOne → GoodTrace :=
  (exists_trace_enumeration hCH).choose

/-- Fixed CH enumeration of Baire targets. -/
abbrev eBa (hCH : continuum.{0} = aleph 1) : OmegaOne → BaireTarget :=
  (exists_baire_enumeration hCH).choose

/-- Under CH, the Baire-Miller subset of `MillerPlane.carrier`. -/
def baireMillerSet (hCH : continuum.{0} = aleph 1) : Set carrier :=
  baireMillerSetOf (eSep hCH) (eTr hCH) (eBa hCH)

section BaireMillerProps

variable (hCH : continuum.{0} = aleph 1)

theorem dense_baireMillerSet : Dense (baireMillerSet hCH) :=
  seed_dense.mono (subset_union_left.trans subset_union_left)

theorem countable_composant_inter_baireMillerSet (q : carrier) :
    (baireMillerSet hCH ∩ composant q).Countable := by
  unfold baireMillerSet baireMillerSetOf
  rw [union_inter_distrib_right, union_inter_distrib_right]
  refine ((seed_countable.mono inter_subset_left).union ?_).union ?_
  · apply Set.Subsingleton.countable
    rintro _ ⟨⟨a, rfl⟩, ha⟩ _ ⟨⟨b, rfl⟩, hb⟩
    rcases lt_trichotomy a b with h | rfl | h
    · exact ((baireStages_spec _ _ _ b).2.2.2.2.2.1 a h).1
        (indecomposable_carrier.mem_composant_trans (mem_composant_symm ha) hb) |>.elim
    · rfl
    · exact ((baireStages_spec _ _ _ a).2.2.2.2.2.1 b h).1
        (indecomposable_carrier.mem_composant_trans (mem_composant_symm hb) ha) |>.elim
  · apply Set.Subsingleton.countable
    rintro _ ⟨⟨a, rfl⟩, ha⟩ _ ⟨⟨b, rfl⟩, hb⟩
    rcases lt_trichotomy a b with h | rfl | h
    · exact ((baireStages_spec _ _ _ b).2.2.2.2.2.2.1 a h).2
        (indecomposable_carrier.mem_composant_trans (mem_composant_symm ha) hb) |>.elim
    · rfl
    · exact ((baireStages_spec _ _ _ a).2.2.2.2.2.2.1 b h).2
        (indecomposable_carrier.mem_composant_trans (mem_composant_symm hb) ha) |>.elim

theorem isPreconnected_baireMillerSet : IsPreconnected (baireMillerSet hCH) := by
  apply isPreconnected_of_inter_closed_connected_separators isCompact_carrier
  intro B hBc hBp hBs
  by_cases hdis : Disjoint B seedPlane
  · obtain ⟨a, ha⟩ := (exists_separator_enumeration hCH).choose_spec ⟨B, hBc, hBp, hBs, hdis⟩
    have hpB : (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).point.val ∈ B := by
      have h := (baireStages_spec (eSep hCH) (eTr hCH) (eBa hCH) a).1
      change (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).point.val ∈
        ((exists_separator_enumeration hCH).choose a).val at h
      rwa [ha] at h
    exact ⟨(baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).point,
      Or.inl (Or.inr (mem_range_self a)), hpB⟩
  · rw [not_disjoint_iff] at hdis
    obtain ⟨_, hpB, p, hpS, rfl⟩ := hdis
    exact ⟨p, Or.inl (Or.inl hpS), hpB⟩

theorem widelyConnectedSpace_baireMillerSet : WidelyConnectedSpace (baireMillerSet hCH) :=
  widelyConnectedSpace_of_countable_composant_intersections
    (isPreconnected_baireMillerSet hCH) (countable_composant_inter_baireMillerSet hCH)

theorem mem_trace_of_mem_curve_baire (a : OmegaOne) {p : carrier}
    (hpM : p ∈ baireMillerSet hCH)
    (hpJ : p.val ∈ (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).curve.curve) :
    p ∈ (eTr hCH a).val := by
  have hdis := (baireStages_spec (eSep hCH) (eTr hCH) (eBa hCH) a).2.2.2.2.2.2.2
  rcases hpM with (hpS | ⟨b, rfl⟩) | ⟨b, rfl⟩
  · by_contra hpnot
    exact hdis.notMem_of_mem_left hpJ
      (Or.inr (Or.inr (Or.inl (Or.inl (mem_image_of_mem _ ⟨hpS, hpnot⟩)))))
  · rcases lt_trichotomy b a with hlt | rfl | hgt
    · exact (hdis.notMem_of_mem_left hpJ
        (Or.inr (Or.inr (Or.inl (Or.inr ⟨⟨b, hlt⟩, rfl⟩))))).elim
    · exact (hdis.notMem_of_mem_left hpJ (Or.inl rfl)).elim
    · exact ((baireStages_spec (eSep hCH) (eTr hCH) (eBa hCH) b).2.2.2.1 a hgt hpJ).elim
  · rcases lt_trichotomy b a with hlt | rfl | hgt
    · exact (hdis.notMem_of_mem_left hpJ (Or.inr (Or.inr (Or.inr ⟨⟨b, hlt⟩, rfl⟩)))).elim
    · exact (hdis.notMem_of_mem_left hpJ (Or.inr (Or.inl rfl))).elim
    · exact ((baireStages_spec (eSep hCH) (eTr hCH) (eBa hCH) b).2.2.2.2.1 a hgt hpJ).elim

/-- The family of stage separating curve traces in `baireMillerSet hCH` lacks property B. -/
theorem not_hasPropertyB_baireMillerSet :
    ¬ MillerTheory.HasPropertyB
      (range fun a : OmegaOne ↦
        (Subtype.val : baireMillerSet hCH → carrier) ⁻¹'
          ((Subtype.val : carrier → ℝ × ℝ) ⁻¹'
            (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).curve.curve)) := by
  rintro ⟨Q, hQ⟩
  let M := baireMillerSet hCH
  let D₁ : Set carrier := {p : carrier | ∃ hp : p ∈ seed, (⟨p, Or.inl (Or.inl hp)⟩ : M) ∈ Q}
  have hD₁ : D₁ ⊆ seed := fun _ ⟨hp, _⟩ ↦ hp
  rcases exists_locallyDense_of_seed_partition D₁ hD₁ with hloc₁ | hloc₂
  · obtain ⟨a, ha⟩ := (exists_trace_enumeration hCH).choose_spec ⟨D₁, hD₁, hloc₁⟩
    obtain ⟨z, hzS, hzQ⟩ := (hQ _ ⟨a, rfl⟩).2
    have hz_tr : z.val ∈ (eTr hCH a).val := mem_trace_of_mem_curve_baire hCH a z.property hzS
    have hzD₁ : z.val ∈ D₁ := by
      change z.val ∈ ((exists_trace_enumeration hCH).choose a).val at hz_tr
      rwa [ha] at hz_tr
    obtain ⟨hpS, hpQ⟩ := hzD₁
    exact hzQ (show z ∈ Q from (Subtype.ext rfl : (⟨z.val, Or.inl (Or.inl hpS)⟩ : M) = z) ▸ hpQ)
  · obtain ⟨a, ha⟩ := (exists_trace_enumeration hCH).choose_spec ⟨seed \ D₁, sdiff_subset, hloc₂⟩
    obtain ⟨z, hzS, hzQ⟩ := (hQ _ ⟨a, rfl⟩).1
    have hz_tr : z.val ∈ (eTr hCH a).val := mem_trace_of_mem_curve_baire hCH a z.property hzS
    have hzD₂ : z.val ∈ seed \ D₁ := by
      change z.val ∈ ((exists_trace_enumeration hCH).choose a).val at hz_tr
      rwa [ha] at hz_tr
    exact hzD₂.2 ⟨hzD₂.1, by simpa using hzQ⟩

theorem nontrivial_baireMillerSet : Nontrivial (baireMillerSet hCH) := by
  let p := (baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).point
  let q := (baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).bairePoint
  refine ⟨⟨⟨p, Or.inl (Or.inr (mem_range_self ⊥))⟩, ⟨q, Or.inr (mem_range_self ⊥)⟩, ?_⟩⟩
  intro h
  have hpq : q = p := (congrArg Subtype.val h).symm
  have hnc : q ∉ composant p :=
    (baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).bairePoint_notMem_composant
  exact hnc (hpq ▸ mem_composant_self p)

theorem biconnected_baireMillerSet : BiconnectedSpace (baireMillerSet hCH) := by
  let _ : WidelyConnectedSpace (baireMillerSet hCH) := widelyConnectedSpace_baireMillerSet hCH
  let _ : Nontrivial (baireMillerSet hCH) := nontrivial_baireMillerSet hCH
  refine MillerTheory.biconnectedSpace_of_not_hasPropertyB _ ?_
    (not_hasPropertyB_baireMillerSet hCH)
  rintro _ ⟨a, rfl⟩
  exact (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).curve.separating_carrier.preimage_subtype
    (dense_baireMillerSet hCH)

theorem baireSpace_baireMillerSet : BaireSpace (baireMillerSet hCH) := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo ⟨v₀, hv₀⟩
  obtain ⟨O, hOo, hOV⟩ := isOpen_induced_iff.mp hVo
  have hOne : O.Nonempty := ⟨v₀.val, (Set.ext_iff.mp hOV v₀).mpr hv₀⟩
  choose W hWo hWU using fun n ↦ isOpen_induced_iff.mp (hUo n)
  have hWd : ∀ n, Dense (W n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro G hGo hGne
    obtain ⟨m, hmM, hmG⟩ := (dense_baireMillerSet hCH).exists_mem_open hGo hGne
    have hGm_open : IsOpen ((Subtype.val : baireMillerSet hCH → carrier) ⁻¹' G) :=
      hGo.preimage continuous_subtypeVal
    obtain ⟨u, huG, huU⟩ :=
      dense_iff_inter_open.mp (hUd n) _ hGm_open ⟨⟨m, hmM⟩, hmG⟩
    exact ⟨u.val, huG, (Set.ext_iff.mp (hWU n) u).mpr huU⟩
  let T : BaireTarget := ⟨(O, W), hOo, hOne, fun n ↦ ⟨hWo n, hWd n⟩⟩
  obtain ⟨a, ha⟩ := (exists_baire_enumeration hCH).choose_spec T
  let q := (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).bairePoint
  have hqO : q ∈ O := by
    have h := (baireStages_spec (eSep hCH) (eTr hCH) (eBa hCH) a).2.1
    change q ∈ ((exists_baire_enumeration hCH).choose a).val.1 at h
    rw [ha] at h
    exact h
  have hqW : ∀ n, q ∈ W n := fun n ↦ by
    have h := (baireStages_spec (eSep hCH) (eTr hCH) (eBa hCH) a).2.2.1 n
    change q ∈ ((exists_baire_enumeration hCH).choose a).val.2 n at h
    rw [ha] at h
    exact h
  let q' : baireMillerSet hCH := ⟨q, Or.inr (mem_range_self a)⟩
  refine ⟨q', (Set.ext_iff.mp hOV q').mp hqO,
    mem_iInter.mpr fun n ↦ (Set.ext_iff.mp (hWU n) q').mp (hqW n)⟩

/-- The distinguished non-seed point of `baireMillerSet hCH` that will be doubled. -/
def basePt : baireMillerSet hCH :=
  ⟨(baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).point, Or.inl (Or.inr (mem_range_self ⊥))⟩

theorem basePt_notMem_seed : (basePt hCH).val ∉ seed :=
  (baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).point_notMem_seed

end BaireMillerProps

/-! ### Part 2: Doubling one non-seed point of `baireMillerSet hCH` -/

/-- Doubling a single point `p₀` of a topological space `X`: `of x` for `x ∈ X` together with
a twin `twin` of `of p₀`. -/
@[nolint unusedArguments]
inductive DoubledPoint (X : Type*) (p₀ : X) : Type _
  | of : X → DoubledPoint X p₀
  | twin : DoubledPoint X p₀

namespace DoubledPoint

variable {X : Type*} [TopologicalSpace X] {p₀ : X}

omit [TopologicalSpace X] in
theorem of_injective : Function.Injective (of (X := X) (p₀ := p₀)) := fun _ _ h ↦ by
  cases h; rfl

omit [TopologicalSpace X] in
theorem of_ne_twin (x : X) : (of x : DoubledPoint X p₀) ≠ twin := fun h ↦ by cases h

/-- Projection collapsing `twin` back to `p₀`. -/
def proj : DoubledPoint X p₀ → X
  | of x => x
  | twin => p₀

/-- The doubled-point topology: `U` is open iff `of ⁻¹' U` is open in `X` and, whenever
`twin ∈ U`, there is an open neighborhood `V` of `p₀` in `X` with `V \ {p₀} ⊆ of ⁻¹' U`. -/
instance : TopologicalSpace (DoubledPoint X p₀) where
  IsOpen U :=
    IsOpen (of ⁻¹' U) ∧
      (twin ∈ U → ∃ V : Set X, IsOpen V ∧ p₀ ∈ V ∧ ∀ x ∈ V, x ≠ p₀ → (of x : DoubledPoint X p₀) ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U₁ U₂ := by
    rintro ⟨h1, h1'⟩ ⟨h2, h2'⟩
    refine ⟨h1.inter h2, fun ⟨hn1, hn2⟩ ↦ ?_⟩
    obtain ⟨V₁, hV₁o, hpV₁, hV₁s⟩ := h1' hn1
    obtain ⟨V₂, hV₂o, hpV₂, hV₂s⟩ := h2' hn2
    exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hpV₁, hpV₂⟩,
      fun x ⟨hx1, hx2⟩ hne ↦ ⟨hV₁s x hx1 hne, hV₂s x hx2 hne⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨U, hUS, hnU⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨V, hVo, hpV, hVs⟩ := (hS U hUS).2 hnU
      exact ⟨V, hVo, hpV, fun x hx hne ↦ ⟨U, hUS, hVs x hx hne⟩⟩

theorem continuous_of : Continuous (of (X := X) (p₀ := p₀)) :=
  continuous_def.mpr fun _ hU ↦ hU.1

theorem continuous_proj : Continuous (proj (X := X) (p₀ := p₀)) := by
  rw [continuous_def]
  intro V hV
  refine ⟨by exact hV, fun hpV ↦ ?_⟩
  exact ⟨V, hV, hpV, fun x hx _ ↦ hx⟩

theorem isOpen_of_image {V : Set X} (hV : IsOpen V) :
    IsOpen ((of (X := X) (p₀ := p₀)) '' V) := by
  refine ⟨?_, fun h ↦ by rcases h with ⟨_, _, h⟩; cases h⟩
  rw [preimage_image_eq V of_injective]
  exact hV

theorem isOpen_twin_nbhd [T1Space X] {V : Set X} (hV : IsOpen V) (hpV : p₀ ∈ V) :
    IsOpen (insert (twin : DoubledPoint X p₀) (of '' (V \ {p₀}))) := by
  refine ⟨?_, fun _ ↦ ⟨V, hV, hpV, fun x hx hne ↦ Or.inr ⟨x, ⟨hx, hne⟩, rfl⟩⟩⟩
  have heq : (of (X := X) (p₀ := p₀)) ⁻¹' insert twin (of '' (V \ {p₀})) = V \ {p₀} := by
    ext x
    constructor
    · rintro (h | ⟨y, hy, hyx⟩)
      · cases h
      · exact of_injective hyx ▸ hy
    · intro hx
      exact Or.inr ⟨x, hx, rfl⟩
  rw [heq]
  exact hV.sdiff isClosed_singleton

/-- `T1Space` is preserved by doubling a point. -/
theorem t1Space [T1Space X] : T1Space (DoubledPoint X p₀) where
  t1 y := by
    rw [← isOpen_compl_iff]
    cases y with
    | twin =>
      have : ({(twin : DoubledPoint X p₀)}ᶜ : Set (DoubledPoint X p₀)) = of '' Set.univ := by
        ext z
        cases z with
        | of x => exact iff_of_true (of_ne_twin x) ⟨x, trivial, rfl⟩
        | twin => exact iff_of_false (fun h ↦ h rfl) (by rintro ⟨x, _, h⟩; cases h)
      rw [this]
      exact isOpen_of_image isOpen_univ
    | of x =>
      refine ⟨?_, fun _ ↦ ?_⟩
      · have : (of (X := X) (p₀ := p₀)) ⁻¹' ({of x}ᶜ : Set (DoubledPoint X p₀)) =
            ({x}ᶜ : Set X) := by
          ext z
          simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
          exact ⟨fun h hzx ↦ h (congrArg of hzx), fun h hzx ↦ h (of_injective hzx)⟩
        rw [this]
        exact isClosed_singleton.isOpen_compl
      · by_cases hxp : x = p₀
        · subst hxp
          exact ⟨Set.univ, isOpen_univ, trivial, fun z _ hne h ↦ hne (of_injective h)⟩
        · exact ⟨{x}ᶜ, isClosed_singleton.isOpen_compl, Ne.symm hxp,
            fun z hz _ h ↦ hz (of_injective h)⟩

/-- If `p₀` is not isolated in `X`, `DoubledPoint X p₀` is not Hausdorff. -/
theorem not_t2Space (hni : ¬ IsOpen ({p₀} : Set X)) : ¬ T2Space (DoubledPoint X p₀) := by
  intro hT2
  obtain ⟨U, V, hUo, hVo, hpU, hnV, hdisj⟩ := t2_separation (of_ne_twin (p₀ := p₀) p₀)
  obtain ⟨W, hWo, hpW, hWV⟩ := hVo.2 hnV
  have hI_open : IsOpen ((of ⁻¹' U) ∩ W) := hUo.1.inter hWo
  have hpI : p₀ ∈ (of ⁻¹' U) ∩ W := ⟨hpU, hpW⟩
  have hne : (((of ⁻¹' U) ∩ W) \ {p₀}).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    have heq : (of ⁻¹' U) ∩ W = {p₀} :=
      Subset.antisymm hemp (singleton_subset_iff.mpr hpI)
    exact hni (heq ▸ hI_open)
  obtain ⟨x, ⟨hxU, hxW⟩, hxne⟩ := hne
  exact Set.disjoint_left.mp hdisj hxU (hWV x hxW hxne)

/-- Doubling a point preserves second-countability (for `T1Space X`). -/
theorem secondCountableTopology [T1Space X] [SecondCountableTopology X] :
    SecondCountableTopology (DoubledPoint X p₀) := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis X
  let B₁ : Set (Set (DoubledPoint X p₀)) := (fun U ↦ of '' U) '' B
  let B₂ : Set (Set (DoubledPoint X p₀)) :=
    (fun U ↦ insert (twin : DoubledPoint X p₀) (of '' (U \ {p₀}))) '' {U ∈ B | p₀ ∈ U}
  have hBsub : {U ∈ B | p₀ ∈ U} ⊆ B := fun _ h ↦ h.1
  have hcnt : (B₁ ∪ B₂).Countable :=
    (hBc.image _).union ((hBc.mono hBsub).image _)
  refine ⟨⟨B₁ ∪ B₂, hcnt, (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_).eq_generateFrom⟩⟩
  · rintro _ (⟨U, hUB, rfl⟩ | ⟨U, ⟨hUB, hpU⟩, rfl⟩)
    · exact isOpen_of_image (hB.isOpen hUB)
    · exact isOpen_twin_nbhd (hB.isOpen hUB) hpU
  · intro y W hyW hWo
    cases y with
    | of x =>
      obtain ⟨U, hUB, hxU, hUW⟩ := hB.exists_subset_of_mem_open hyW hWo.1
      exact ⟨of '' U, Or.inl ⟨U, hUB, rfl⟩, ⟨x, hxU, rfl⟩,
        by rintro _ ⟨z, hzU, rfl⟩; exact hUW hzU⟩
    | twin =>
      obtain ⟨V, hVo, hpV, hVW⟩ := hWo.2 hyW
      obtain ⟨U, hUB, hpU, hUV⟩ := hB.exists_subset_of_mem_open hpV hVo
      refine ⟨insert twin (of '' (U \ {p₀})), Or.inr ⟨U, ⟨hUB, hpU⟩, rfl⟩, Or.inl rfl, ?_⟩
      rintro _ (rfl | ⟨z, ⟨hzU, hzne⟩, rfl⟩)
      · exact hyW
      · exact hVW z (hUV hzU) hzne

/-- Transfer `BaireSpace` along a homeomorphism. -/
theorem baireSpace_of_homeomorph {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    (e : A ≃ₜ B) [BaireSpace A] : BaireSpace B := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  have h1 : ∀ n, IsOpen (e ⁻¹' U n) := fun n ↦ (hUo n).preimage e.continuous
  have h2 : ∀ n, Dense (e ⁻¹' U n) := fun n ↦ (hUd n).preimage e.isOpenMap
  have hd : Dense (⋂ n, e ⁻¹' U n) := BaireSpace.baire_property _ h1 h2
  rw [← preimage_iInter] at hd
  rw [dense_iff_inter_open]
  intro V hVo ⟨b, hb⟩
  obtain ⟨a, haV, haI⟩ := dense_iff_inter_open.mp hd (e ⁻¹' V) (hVo.preimage e.continuous)
    ⟨e.symm b, by simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hb⟩
  exact ⟨e a, haV, haI⟩

/-- Doubling a non-isolated point of a Baire $T_1$ space preserves the Baire property. -/
theorem baireSpace [T1Space X] [BaireSpace X] (hni : ¬ IsOpen ({p₀} : Set X)) :
    BaireSpace (DoubledPoint X p₀) := by
  let S : Set (DoubledPoint X p₀) := of '' ({p₀}ᶜ : Set X)
  have hS_open : IsOpen S := isOpen_of_image isClosed_singleton.isOpen_compl
  have hS_dense : Dense S := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨y, hyU⟩ := hUne
    cases y with
    | of x =>
      by_cases hxp : x = p₀
      · subst hxp
        have hne : ((of ⁻¹' U) \ {x}).Nonempty := by
          by_contra hemp
          rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
          have heq : of ⁻¹' U = {x} :=
            Subset.antisymm hemp (singleton_subset_iff.mpr hyU)
          exact hni (heq ▸ hUo.1)
        obtain ⟨z, hzU, hzne⟩ := hne
        exact ⟨of z, hzU, z, hzne, rfl⟩
      · exact ⟨of x, hyU, x, hxp, rfl⟩
    | twin =>
      obtain ⟨V, hVo, hpV, hVU⟩ := hUo.2 hyU
      have hne : (V \ {p₀}).Nonempty := by
        by_contra hemp
        rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
        exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr hpV)) ▸ hVo)
      obtain ⟨z, hzV, hzne⟩ := hne
      exact ⟨of z, hVU z hzV hzne, z, hzne, rfl⟩
  have hbaire_punc : BaireSpace ({p₀}ᶜ : Set X) := isClosed_singleton.isOpen_compl.baireSpace
  let e : ({p₀}ᶜ : Set X) ≃ₜ S :=
    { toFun := fun x ↦ ⟨of x.val, x.val, x.property, rfl⟩
      invFun := fun y ↦ ⟨proj y.val, by
        obtain ⟨x, hx, heq⟩ := y.property
        rw [← heq]
        exact hx⟩
      left_inv := fun ⟨x, _⟩ ↦ rfl
      right_inv := fun ⟨y, ⟨x, _, heq⟩⟩ ↦ by subst heq; rfl
      continuous_toFun := (continuous_of.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_proj.comp continuous_subtypeVal).subtype_mk
        (fun y ↦ by
          obtain ⟨x, hx, heq⟩ := y.property
          change proj y.val ∈ ({p₀}ᶜ : Set X)
          rw [← heq]
          exact hx) }
  have hbaire_S : BaireSpace S := baireSpace_of_homeomorph e
  refine ⟨fun U hUo hUd ↦ ?_⟩
  have hUS_open : ∀ n, IsOpen ((Subtype.val : S → DoubledPoint X p₀) ⁻¹' U n) := fun n ↦
    (hUo n).preimage continuous_subtypeVal
  have hUS_dense : ∀ n, Dense ((Subtype.val : S → DoubledPoint X p₀) ⁻¹' U n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro W hWo ⟨s, hsW⟩
    obtain ⟨V, hVo, hVW⟩ := isOpen_induced_iff.mp hWo
    have hVS_open : IsOpen (V ∩ S) := hVo.inter hS_open
    obtain ⟨z, ⟨hzV, hzS⟩, hzU⟩ :=
      dense_iff_inter_open.mp (hUd n) (V ∩ S) hVS_open
        ⟨s.val, (Set.ext_iff.mp hVW s).mpr hsW, s.property⟩
    exact ⟨⟨z, hzS⟩, (Set.ext_iff.mp hVW ⟨z, hzS⟩).mp hzV, hzU⟩
  have hdS : Dense (⋂ n, (Subtype.val : S → DoubledPoint X p₀) ⁻¹' U n) :=
    hbaire_S.baire_property _ hUS_open hUS_dense
  rw [dense_iff_inter_open]
  intro V hVo hVne
  obtain ⟨z, hzV, hzS⟩ := dense_iff_inter_open.mp hS_dense V hVo hVne
  have hVS : IsOpen ((Subtype.val : S → DoubledPoint X p₀) ⁻¹' V) :=
    hVo.preimage continuous_subtypeVal
  obtain ⟨w, hwV, hwI⟩ := dense_iff_inter_open.mp hdS _ hVS ⟨⟨z, hzS⟩, hzV⟩
  exact ⟨w.val, hwV, mem_iInter.mpr fun n ↦ mem_iInter.mp hwI n⟩

open Classical in
/-- Doubling a point preserves paracompactness (for `T1Space X`). -/
theorem paracompactSpace [T1Space X] [ParacompactSpace X] :
    ParacompactSpace (DoubledPoint X p₀) := by
  refine ⟨fun α U hUo hUcov ↦ ?_⟩
  obtain ⟨a₁, ha₁⟩ := mem_iUnion.mp (hUcov.symm ▸ mem_univ (of p₀ : DoubledPoint X p₀))
  obtain ⟨a₂, ha₂⟩ := mem_iUnion.mp (hUcov.symm ▸ mem_univ (twin : DoubledPoint X p₀))
  obtain ⟨W₂, hW₂o, hpW₂, hW₂s⟩ := (hUo a₂).2 ha₂
  let W₀ : Set X := (of ⁻¹' U a₁) ∩ W₂
  have hW₀o : IsOpen W₀ := (hUo a₁).1.inter hW₂o
  have hpW₀ : p₀ ∈ W₀ := ⟨ha₁, hpW₂⟩
  let U' : Option α → Set X
    | none => W₀
    | some a => (of ⁻¹' U a) \ {p₀}
  have hU'o : ∀ i, IsOpen (U' i)
    | none => hW₀o
    | some a => (hUo a).1.sdiff isClosed_singleton
  have hU'cov : (⋃ i, U' i) = Set.univ := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    by_cases hxp : x = p₀
    · exact ⟨none, hxp ▸ hpW₀⟩
    · obtain ⟨a, ha⟩ := mem_iUnion.mp (hUcov.symm ▸ mem_univ (of x : DoubledPoint X p₀))
      exact ⟨some a, ha, hxp⟩
  obtain ⟨β, V, hVo, hVcov, hVlf, hVref⟩ :=
    ParacompactSpace.locallyFinite_refinement (Option α) U' hU'o hU'cov
  let L : β × Bool → Set (DoubledPoint X p₀)
    | (b, false) => of '' V b
    | (b, true) =>
        if p₀ ∈ V b then insert twin (of '' (V b \ {p₀})) else ∅
  have hLo : ∀ j, IsOpen (L j) := by
    rintro ⟨b, fl⟩
    cases fl with
    | false => exact isOpen_of_image (hVo b)
    | true =>
      dsimp only [L]
      split_ifs with hp
      · exact isOpen_twin_nbhd (hVo b) hp
      · exact isOpen_empty
  have hLcov : (⋃ j, L j) = Set.univ := by
    ext y
    simp only [mem_iUnion, mem_univ, iff_true]
    cases y with
    | of x =>
      obtain ⟨b, hb⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ x)
      exact ⟨(b, false), x, hb, rfl⟩
    | twin =>
      obtain ⟨b, hb⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ p₀)
      exact ⟨(b, true), by simp [L, hb]⟩
  have hLlf : LocallyFinite L := by
    intro y
    obtain ⟨N, hN_nhds, hN_fin⟩ := hVlf (proj y)
    obtain ⟨N₀, hN₀sub, hN₀o, hpN₀⟩ := mem_nhds_iff.mp hN_nhds
    let M : Set (DoubledPoint X p₀) := proj ⁻¹' N₀
    have hM_nhds : M ∈ 𝓝 y := (hN₀o.preimage continuous_proj).mem_nhds hpN₀
    refine ⟨M, hM_nhds, ?_⟩
    have hsub : {j : β × Bool | (L j ∩ M).Nonempty} ⊆
        {b : β | (V b ∩ N).Nonempty} ×ˢ (Set.univ : Set Bool) := by
      rintro ⟨b, fl⟩ ⟨z, hzL, hzM⟩
      refine ⟨?_, trivial⟩
      cases fl with
      | false =>
        obtain ⟨x, hxV, rfl⟩ := hzL
        exact ⟨x, hxV, hN₀sub hzM⟩
      | true =>
        dsimp only [L] at hzL
        split_ifs at hzL with hp
        · rcases hzL with rfl | ⟨x, ⟨hxV, _⟩, rfl⟩
          · exact ⟨p₀, hp, hN₀sub hzM⟩
          · exact ⟨x, hxV, hN₀sub hzM⟩
        · exact hzL.elim
    exact (hN_fin.prod Set.finite_univ).subset hsub
  have hLref : ∀ j, ∃ a, L j ⊆ U a := by
    rintro ⟨b, fl⟩
    obtain ⟨i, hi⟩ := hVref b
    cases fl with
    | false =>
      cases i with
      | none =>
        refine ⟨a₁, ?_⟩
        rintro _ ⟨x, hxV, rfl⟩
        exact (hi hxV).1
      | some a =>
        refine ⟨a, ?_⟩
        rintro _ ⟨x, hxV, rfl⟩
        exact (hi hxV).1
    | true =>
      dsimp only [L]
      split_ifs with hp
      · cases i with
        | none =>
          refine ⟨a₂, ?_⟩
          rintro _ (rfl | ⟨x, ⟨hxV, hne⟩, rfl⟩)
          · exact ha₂
          · exact hW₂s x (hi hxV).2 hne
        | some a =>
          exact ((hi hp).2 rfl).elim
      · exact ⟨a₁, empty_subset _⟩
  exact ⟨β × Bool, L, hLo, hLcov, hLlf, hLref⟩

/-- In a Hausdorff space `X` where `p₀` is not isolated, `DoubledPoint X p₀` is not homogeneous. -/
theorem not_homogeneousSpace [T2Space X] (hni : ¬ IsOpen ({p₀} : Set X))
    {q : X} (hq : q ≠ p₀) : ¬ HomogeneousSpace (DoubledPoint X p₀) := by
  intro hhom
  obtain ⟨e, he⟩ := hhom.out (of p₀ : DoubledPoint X p₀) (of q : DoubledPoint X p₀)
  have hne : e twin ≠ of q := fun h ↦ of_ne_twin p₀ (e.injective (he.trans h.symm))
  have hsep : ∃ U V : Set (DoubledPoint X p₀), IsOpen U ∧ IsOpen V ∧
      (of q : DoubledPoint X p₀) ∈ U ∧ e twin ∈ V ∧ Disjoint U V := by
    cases h : e twin with
    | twin =>
      obtain ⟨W₁, W₂, hW₁, hW₂, hqW₁, hpW₂, hdisj⟩ := t2_separation hq
      refine ⟨of '' W₁, insert twin (of '' (W₂ \ {p₀})),
        isOpen_of_image hW₁, isOpen_twin_nbhd hW₂ hpW₂, ⟨q, hqW₁, rfl⟩, Or.inl rfl, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨x, hx1, rfl⟩ (htwin | ⟨y, ⟨hy2, _⟩, hyx⟩)
      · cases htwin
      · cases of_injective hyx
        exact Set.disjoint_left.mp hdisj hx1 hy2
    | of r =>
      have hqr : q ≠ r := fun hqr ↦ hne (by rw [h, hqr])
      obtain ⟨W₁, W₂, hW₁, hW₂, hqW₁, hrW₂, hdisj⟩ := t2_separation hqr
      refine ⟨of '' W₁, of '' W₂,
        isOpen_of_image hW₁, isOpen_of_image hW₂, ⟨q, hqW₁, rfl⟩, ⟨r, hrW₂, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨x, hx1, rfl⟩ ⟨y, hy2, hyx⟩
      cases of_injective hyx
      exact Set.disjoint_left.mp hdisj hx1 hy2
  obtain ⟨U, V, hUo, hVo, hqU, heV, hdisj⟩ := hsep
  have hU' : IsOpen (e ⁻¹' U) := hUo.preimage e.continuous
  have hV' : IsOpen (e ⁻¹' V) := hVo.preimage e.continuous
  have hpU' : (of p₀ : DoubledPoint X p₀) ∈ e ⁻¹' U := by simpa [he] using hqU
  have hnV' : (twin : DoubledPoint X p₀) ∈ e ⁻¹' V := heV
  obtain ⟨W, hWo, hpW, hWV⟩ := hV'.2 hnV'
  have hI_open : IsOpen ((of ⁻¹' (e ⁻¹' U)) ∩ W) := hU'.1.inter hWo
  have hpI : p₀ ∈ (of ⁻¹' (e ⁻¹' U)) ∩ W := ⟨hpU', hpW⟩
  have hneI : (((of ⁻¹' (e ⁻¹' U)) ∩ W) \ {p₀}).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr hpI)) ▸ hI_open)
  obtain ⟨x, ⟨hxU, hxW⟩, hxne⟩ := hneI
  exact Set.disjoint_left.mp hdisj hxU (hWV x hxW hxne)

end DoubledPoint

end TopologyByExample.BaireMiller

namespace TopologyByExample

open BaireMiller

open Classical in
/-- The doubled-point Baire-Miller space under CH, defaulting to `Empty` when CH fails. -/
def DoubledBaireMillerSet : Type :=
  if h : continuum.{0} = aleph 1 then
    DoubledPoint (baireMillerSet h) (basePt h)
  else Empty

namespace DoubledBaireMillerSet

open MillerPlane MillerCH

theorem eq_ch (hCH : continuum.{0} = aleph 1) :
    DoubledBaireMillerSet = DoubledPoint (baireMillerSet hCH) (basePt hCH) := by
  unfold DoubledBaireMillerSet
  exact dite_eq_left hCH

theorem eq_not_ch (hCH : ¬ continuum.{0} = aleph 1) :
    DoubledBaireMillerSet = Empty := by
  unfold DoubledBaireMillerSet
  exact dite_eq_right hCH

open Classical in
instance instTopologicalSpace : TopologicalSpace DoubledBaireMillerSet :=
  if h : continuum.{0} = aleph 1 then
    TopologicalSpace.induced (Equiv.cast (eq_ch h)) inferInstance
  else
    TopologicalSpace.induced (Equiv.cast (eq_not_ch h)) inferInstance

private def homeomorphCH (hCH : continuum.{0} = aleph 1) :
    DoubledBaireMillerSet ≃ₜ DoubledPoint (baireMillerSet hCH) (basePt hCH) :=
  { toEquiv := Equiv.cast (eq_ch hCH)
    continuous_toFun := by
      rw [instTopologicalSpace, dite_eq_left hCH]
      exact continuous_induced_dom
    continuous_invFun := by
      rw [instTopologicalSpace, dite_eq_left hCH, continuous_induced_rng]
      change Continuous (fun x : DoubledPoint (baireMillerSet hCH) (basePt hCH) ↦
        (Equiv.cast (eq_ch hCH)) ((Equiv.cast (eq_ch hCH)).symm x))
      simp only [Equiv.apply_symm_apply]
      exact continuous_id }

private theorem not_isOpen_singleton_basePt (hCH : continuum.{0} = aleph 1) :
    ¬ IsOpen ({basePt hCH} : Set (baireMillerSet hCH)) := by
  intro hopen
  have hclopen : IsClopen ({basePt hCH} : Set (baireMillerSet hCH)) :=
    ⟨isClosed_singleton, hopen⟩
  have hpre : PreconnectedSpace (baireMillerSet hCH) :=
    (widelyConnectedSpace_baireMillerSet hCH).toPreconnectedSpace
  have huniv : ({basePt hCH} : Set (baireMillerSet hCH)) = Set.univ :=
    (isClopen_iff.mp hclopen).resolve_left (singleton_nonempty _).ne_empty
  obtain ⟨a, b, hab⟩ := (nontrivial_baireMillerSet hCH).exists_pair_ne
  have ha : a ∈ ({basePt hCH} : Set (baireMillerSet hCH)) := huniv ▸ trivial
  have hb : b ∈ ({basePt hCH} : Set (baireMillerSet hCH)) := huniv ▸ trivial
  exact hab (ha.trans hb.symm)

/-- Under CH, `DoubledBaireMillerSet` is nontrivial. -/
theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial DoubledBaireMillerSet :=
  (homeomorphCH hCH).toEquiv.nontrivial_congr.mpr
    ⟨⟨DoubledPoint.of (basePt hCH), DoubledPoint.twin, DoubledPoint.of_ne_twin _⟩⟩

/-- Under CH, `DoubledBaireMillerSet` is nonempty. -/
theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty DoubledBaireMillerSet :=
  (nontrivial hCH).to_nonempty

/-- Under CH, `DoubledBaireMillerSet` is $T_1$. -/
theorem t1Space (hCH : continuum.{0} = aleph 1) : T1Space DoubledBaireMillerSet := by
  let : T1Space (DoubledPoint (baireMillerSet hCH) (basePt hCH)) := DoubledPoint.t1Space
  exact (homeomorphCH hCH).isEmbedding.t1Space

/-- Under CH, `DoubledBaireMillerSet` is not Hausdorff. -/
theorem not_t2Space (hCH : continuum.{0} = aleph 1) : ¬ T2Space DoubledBaireMillerSet :=
  fun _ ↦ DoubledPoint.not_t2Space (not_isOpen_singleton_basePt hCH)
    (homeomorphCH hCH).symm.isEmbedding.t2Space

/-- Under CH, `DoubledBaireMillerSet` is second-countable. -/
theorem secondCountableTopology (hCH : continuum.{0} = aleph 1) :
    SecondCountableTopology DoubledBaireMillerSet := by
  let : SecondCountableTopology (DoubledPoint (baireMillerSet hCH) (basePt hCH)) :=
    DoubledPoint.secondCountableTopology
  exact (homeomorphCH hCH).isEmbedding.secondCountableTopology

/-- Under CH, `DoubledBaireMillerSet` is paracompact. -/
theorem paracompactSpace (hCH : continuum.{0} = aleph 1) :
    ParacompactSpace DoubledBaireMillerSet :=
  (homeomorphCH hCH).paracompactSpace_iff.mpr DoubledPoint.paracompactSpace

/-- Under CH, `DoubledBaireMillerSet` is a Baire space. -/
theorem baireSpace (hCH : continuum.{0} = aleph 1) : BaireSpace DoubledBaireMillerSet := by
  let : BaireSpace (baireMillerSet hCH) := baireSpace_baireMillerSet hCH
  let : BaireSpace (DoubledPoint (baireMillerSet hCH) (basePt hCH)) :=
    DoubledPoint.baireSpace (not_isOpen_singleton_basePt hCH)
  exact DoubledPoint.baireSpace_of_homeomorph (homeomorphCH hCH).symm

/-- Under CH, `DoubledBaireMillerSet` is biconnected. -/
theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace DoubledBaireMillerSet := by
  apply (Homeomorph.biconnectedSpace_iff (homeomorphCH hCH)).mpr
  let X := baireMillerSet hCH
  let p₀ := basePt hCH
  let Y := DoubledPoint X p₀
  have hwide : WidelyConnectedSpace X := widelyConnectedSpace_baireMillerSet hCH
  have hpreX : PreconnectedSpace X := hwide.toPreconnectedSpace
  have hni : ¬ IsOpen ({p₀} : Set X) := not_isOpen_singleton_basePt hCH
  have hpreY : PreconnectedSpace Y := by
    refine ⟨?_⟩
    have hof_conn : IsPreconnected ((DoubledPoint.of : X → Y) '' Set.univ) :=
      isPreconnected_univ.image _ DoubledPoint.continuous_of.continuousOn
    have hclos : (Set.univ : Set Y) ⊆ closure ((DoubledPoint.of : X → Y) '' Set.univ) := by
      intro y _
      cases y with
      | of x => exact subset_closure ⟨x, trivial, rfl⟩
      | twin =>
        rw [mem_closure_iff]
        intro U hUo hnU
        obtain ⟨V, hVo, hpV, hVU⟩ := hUo.2 hnU
        have hne : (V \ {p₀}).Nonempty := by
          by_contra hemp
          rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
          exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr hpV)) ▸ hVo)
        obtain ⟨z, hzV, hzne⟩ := hne
        exact ⟨DoubledPoint.of z, hVU z hzV hzne, z, trivial, rfl⟩
    exact hof_conn.subset_closure (subset_univ _) hclos
  refine ⟨fun S T hSc hTc hdisj _ ↦ ?_⟩
  by_contra hboth
  push Not at hboth
  obtain ⟨hSn, hTn⟩ := hboth
  let : T1Space Y := DoubledPoint.t1Space
  have hproj_non : ∀ R : Set Y, IsPreconnected R → ¬ R.Subsingleton →
      ¬ (DoubledPoint.proj '' R : Set X).Subsingleton := by
    intro R hRc hRn hsub
    obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := Set.not_subsingleton_iff.mp hRn
    have hpeq : DoubledPoint.proj y₁ = DoubledPoint.proj y₂ :=
      hsub (mem_image_of_mem _ hy₁) (mem_image_of_mem _ hy₂)
    have hRsub : R ⊆ {DoubledPoint.of p₀, DoubledPoint.twin} := by
      intro y hy
      have hy1 : DoubledPoint.proj y = DoubledPoint.proj y₁ :=
        hsub (mem_image_of_mem _ hy) (mem_image_of_mem _ hy₁)
      cases y₁ with
      | twin =>
        cases y with
        | twin => exact Or.inr rfl
        | of x =>
          change x = p₀ at hy1
          exact Or.inl (congrArg DoubledPoint.of hy1)
      | of x₁ =>
        cases y₂ with
        | twin =>
          change x₁ = p₀ at hpeq
          subst hpeq
          cases y with
          | twin => exact Or.inr rfl
          | of x =>
            change x = p₀ at hy1
            exact Or.inl (congrArg DoubledPoint.of hy1)
        | of x₂ =>
          change x₁ = x₂ at hpeq
          exact (hne (congrArg DoubledPoint.of hpeq)).elim
    have hRfin : R.Finite :=
      ((Set.finite_singleton DoubledPoint.twin).insert (DoubledPoint.of p₀)).subset hRsub
    have hRsub2 := hRc.isDiscrete_iff_subsingleton.mp hRfin.isDiscrete
    exact hRn hRsub2
  let S' : Set X := DoubledPoint.proj '' S
  let T' : Set X := DoubledPoint.proj '' T
  have hS'c : IsPreconnected S' := hSc.image _ DoubledPoint.continuous_proj.continuousOn
  have hT'c : IsPreconnected T' := hTc.image _ DoubledPoint.continuous_proj.continuousOn
  have hS'd : Dense S' := hwide.dense_of_preconnected S' hS'c (hproj_non S hSc hSn.not_subsingleton)
  have hT'd : Dense T' := hwide.dense_of_preconnected T' hT'c (hproj_non T hTc hTn.not_subsingleton)
  apply not_hasPropertyB_baireMillerSet hCH
  refine ⟨S', ?_⟩
  rintro _ ⟨a, rfl⟩
  have hsep : MillerTheory.SeparatingSet
      ((Subtype.val : X → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹'
          (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).curve.curve)) :=
    (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).curve.separating_carrier.preimage_subtype
      (dense_baireMillerSet hCH)
  refine ⟨hsep.inter_nonempty hS'c hS'd, ?_⟩
  obtain ⟨x, hxC, hxT'⟩ := hsep.inter_nonempty hT'c hT'd
  refine ⟨x, hxC, fun hxS' ↦ ?_⟩
  obtain ⟨y₁, hy₁S, hy₁x⟩ := hxS'
  obtain ⟨y₂, hy₂T, hy₂x⟩ := hxT'
  have hx_ne_p₀ : x ≠ p₀ := by
    intro hxp
    have hx_seed : x.val ∈ seed := (eTr hCH a).property.1
      (BaireMiller.mem_trace_of_mem_curve_baire hCH a x.property hxC)
    rw [hxp] at hx_seed
    exact basePt_notMem_seed hCH hx_seed
  have hy_eq : y₁ = y₂ := by
    cases y₁ with
    | twin => exact (hx_ne_p₀ hy₁x.symm).elim
    | of x₁ =>
      cases y₂ with
      | twin => exact (hx_ne_p₀ hy₂x.symm).elim
      | of x₂ =>
        change x₁ = x at hy₁x
        change x₂ = x at hy₂x
        rw [hy₁x, hy₂x]
  exact Set.disjoint_left.mp hdisj hy₁S (hy_eq ▸ hy₂T)

/-- Under CH, `DoubledBaireMillerSet` has no dispersion point. -/
theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬ HasDispersionPoint DoubledBaireMillerSet := by
  intro h
  have hY : HasDispersionPoint (DoubledPoint (baireMillerSet hCH) (basePt hCH)) :=
    (Homeomorph.hasDispersionPoint_iff (homeomorphCH hCH)).mp h
  obtain ⟨y, hy⟩ := hY.exists_point
  let X := baireMillerSet hCH
  let p₀ := basePt hCH
  have hwide : WidelyConnectedSpace X := widelyConnectedSpace_baireMillerSet hCH
  have hntX : Nontrivial X := nontrivial_baireMillerSet hCH
  cases y with
  | twin =>
    have hsub : ((DoubledPoint.of : X → DoubledPoint X p₀) '' Set.univ) ⊆
        ({DoubledPoint.twin}ᶜ : Set (DoubledPoint X p₀)) := by
      rintro _ ⟨x, _, rfl⟩ h; cases h
    have hconn : IsPreconnected ((DoubledPoint.of : X → DoubledPoint X p₀) '' Set.univ) :=
      isPreconnected_univ.image _ DoubledPoint.continuous_of.continuousOn
    have hss := hy _ hsub hconn
    obtain ⟨a, b, hab⟩ := hntX.exists_pair_ne
    exact hab (DoubledPoint.of_injective (hss ⟨a, trivial, rfl⟩ ⟨b, trivial, rfl⟩))
  | of q =>
    have hpc : IsPreconnected ({q}ᶜ : Set X) := WidelyConnectedSpace.isPreconnected_puncture q
    have hsub : ((DoubledPoint.of : X → DoubledPoint X p₀) '' ({q}ᶜ : Set X)) ⊆
        ({DoubledPoint.of q}ᶜ : Set (DoubledPoint X p₀)) := by
      rintro _ ⟨x, hxq, rfl⟩ h
      exact hxq (DoubledPoint.of_injective h)
    have hconn : IsPreconnected ((DoubledPoint.of : X → DoubledPoint X p₀) '' ({q}ᶜ : Set X)) :=
      hpc.image _ DoubledPoint.continuous_of.continuousOn
    have hss := hy _ hsub hconn
    have hinf : Infinite X := by
      by_contra hfin
      have : Finite X := not_infinite_iff_finite.mp hfin
      have hssX := isPreconnected_univ.isDiscrete_iff_subsingleton.mp
        (Set.toFinite (Set.univ : Set X)).isDiscrete
      obtain ⟨a, b, hab⟩ := hntX.exists_pair_ne
      exact hab (hssX trivial trivial)
    have hne : ({q}ᶜ : Set X).Infinite := (Set.finite_singleton q).infinite_compl
    obtain ⟨a, ha, b, hb, hab⟩ := hne.nontrivial
    exact hab (DoubledPoint.of_injective (hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩))

/-- Under CH, `DoubledBaireMillerSet` has a countable dispersion set (`of '' seed ∪ {twin}`). -/
theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet DoubledBaireMillerSet := by
  apply (Homeomorph.hasCountableDispersionSet_iff (homeomorphCH hCH)).mpr
  let X := baireMillerSet hCH
  let p₀ := basePt hCH
  let D : Set (DoubledPoint X p₀) :=
    insert DoubledPoint.twin (DoubledPoint.of '' ((Subtype.val : X → carrier) ⁻¹' seed))
  have hD_cnt : D.Countable :=
    ((seed_countable.preimage Subtype.val_injective).image _).insert DoubledPoint.twin
  refine ⟨D, hD_cnt, ?_⟩
  intro C hCsub hCconn
  by_contra hnot
  have hCproj_inj : Set.InjOn (DoubledPoint.proj (X := X) (p₀ := p₀)) C := by
    intro y₁ hy₁ y₂ hy₂ heq
    cases y₁ with
    | twin => exact (hCsub hy₁ (Or.inl rfl)).elim
    | of x₁ =>
      cases y₂ with
      | twin => exact (hCsub hy₂ (Or.inl rfl)).elim
      | of x₂ => exact congrArg DoubledPoint.of heq
  have hC'_non : ¬ (DoubledPoint.proj '' C : Set X).Subsingleton := by
    intro hsub
    obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := Set.not_subsingleton_iff.mp hnot
    exact hne (hCproj_inj hy₁ hy₂ (hsub (mem_image_of_mem _ hy₁) (mem_image_of_mem _ hy₂)))
  have hC'_conn : IsPreconnected (DoubledPoint.proj '' C : Set X) :=
    hCconn.image _ DoubledPoint.continuous_proj.continuousOn
  have hwide : WidelyConnectedSpace X := widelyConnectedSpace_baireMillerSet hCH
  have hC'_dense : Dense (DoubledPoint.proj '' C : Set X) :=
    hwide.dense_of_preconnected _ hC'_conn hC'_non
  have hsep : MillerTheory.SeparatingSet
      ((Subtype.val : X → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹'
          (baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).curve.curve)) :=
    (baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).curve.separating_carrier.preimage_subtype
      (dense_baireMillerSet hCH)
  obtain ⟨x, hxS, ⟨y, hyC, rfl⟩⟩ := hsep.inter_nonempty hC'_conn hC'_dense
  have hx_seed : (DoubledPoint.proj y).val ∈ seed :=
    (eTr hCH ⊥).property.1
      (BaireMiller.mem_trace_of_mem_curve_baire hCH ⊥ (DoubledPoint.proj y).property hxS)
  cases y with
  | twin => exact hCsub hyC (Or.inl rfl)
  | of z => exact hCsub hyC (Or.inr ⟨z, hx_seed, rfl⟩)

/-- Under CH, `DoubledBaireMillerSet` is not $\sigma$-compact. -/
theorem not_sigmaCompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬ SigmaCompactSpace DoubledBaireMillerSet := by
  intro hsc
  let f : DoubledBaireMillerSet → baireMillerSet hCH :=
    DoubledPoint.proj ∘ (homeomorphCH hCH)
  have hf_cont : Continuous f := DoubledPoint.continuous_proj.comp (homeomorphCH hCH).continuous
  have hf_surj : Function.Surjective f := fun x ↦
    ⟨(homeomorphCH hCH).symm (DoubledPoint.of x), by simp [f, DoubledPoint.proj]⟩
  have hscX : IsSigmaCompact (Set.univ : Set (baireMillerSet hCH)) := by
    rw [← hf_surj.range_eq]
    exact isSigmaCompact_range hf_cont
  let : BiconnectedSpace (baireMillerSet hCH) := biconnected_baireMillerSet hCH
  have htd := isTotallyDisconnected_of_isSigmaCompact_of_biconnectedSpace hscX
  have hsub := htd Set.univ Subset.rfl isPreconnected_univ
  obtain ⟨a, b, hab⟩ := (nontrivial_baireMillerSet hCH).exists_pair_ne
  exact hab (hsub trivial trivial)

/-- Under CH, `DoubledBaireMillerSet` is not locally connected. -/
theorem not_locallyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    ¬ LocallyConnectedSpace DoubledBaireMillerSet := by
  intro hlc
  let X := baireMillerSet hCH
  let p₀ := basePt hCH
  let e := homeomorphCH hCH
  have hwide : WidelyConnectedSpace X := widelyConnectedSpace_baireMillerSet hCH
  let : Nontrivial X := nontrivial_baireMillerSet hCH
  obtain ⟨q, hq⟩ := exists_ne p₀
  obtain ⟨W₁, W₂, hW₁o, hW₂o, hqW₁, hpW₂, hdisj⟩ := t2_separation hq
  have hopen_W₁ : IsOpen (e ⁻¹' ((DoubledPoint.of : X → DoubledPoint X p₀) '' W₁)) :=
    (DoubledPoint.isOpen_of_image hW₁o).preimage e.continuous
  obtain ⟨U₀, ⟨hU₀o, hqU₀, hU₀c⟩, hU₀_sub⟩ :=
    (hlc.open_connected_basis (e.symm (DoubledPoint.of q))).mem_iff.mp
      (hopen_W₁.mem_nhds
        (by simp only [mem_preimage, Homeomorph.apply_symm_apply]; exact ⟨q, hqW₁, rfl⟩))
  let U : Set (DoubledPoint X p₀) := e '' U₀
  have hUo : IsOpen U := e.isOpenMap _ hU₀o
  have hUc : IsPreconnected U := hU₀c.isPreconnected.image e e.continuous.continuousOn
  have hU_sub : U ⊆ (DoubledPoint.of : X → DoubledPoint X p₀) '' W₁ := by
    rintro _ ⟨z, hz, rfl⟩
    exact hU₀_sub hz
  have hqU : (DoubledPoint.of q : DoubledPoint X p₀) ∈ U :=
    ⟨e.symm (DoubledPoint.of q), hqU₀, e.apply_symm_apply _⟩
  let V : Set X := DoubledPoint.of ⁻¹' U
  have hVo : IsOpen V := hUo.1
  have hqV : q ∈ V := hqU
  have hVW₁ : V ⊆ W₁ := fun x hx ↦ by
    obtain ⟨z, hz, hzx⟩ := hU_sub hx
    exact DoubledPoint.of_injective hzx ▸ hz
  have hVc : IsPreconnected V := by
    have heq : V = DoubledPoint.proj '' U := by
      ext x
      constructor
      · intro hx; exact ⟨DoubledPoint.of x, hx, rfl⟩
      · rintro ⟨y, hyU, rfl⟩
        obtain ⟨z, _, rfl⟩ := hU_sub hyU
        exact hyU
    rw [heq]
    exact hUc.image _ DoubledPoint.continuous_proj.continuousOn
  have hV_not_dense : ¬ Dense V := by
    intro hd
    obtain ⟨x, hxW₂, hxV⟩ := dense_iff_inter_open.mp hd W₂ hW₂o ⟨p₀, hpW₂⟩
    exact Set.disjoint_left.mp hdisj (hVW₁ hxV) hxW₂
  have hV_sub : V.Subsingleton := by
    by_contra hnot
    exact hV_not_dense (hwide.dense_of_preconnected V hVc hnot)
  have hVeq : V = {q} := Subset.antisymm (fun x hx ↦ hV_sub hx hqV) (singleton_subset_iff.mpr hqV)
  have hq_open : IsOpen ({q} : Set X) := hVeq ▸ hVo
  have hpreX : PreconnectedSpace X := hwide.toPreconnectedSpace
  have huniv : ({q} : Set X) = Set.univ :=
    (isClopen_iff.mp ⟨isClosed_singleton, hq_open⟩).resolve_left (singleton_nonempty q).ne_empty
  have hpq : p₀ ∈ ({q} : Set X) := huniv ▸ trivial
  exact hq hpq.symm

/-- Under CH, `DoubledBaireMillerSet` is not homogeneous. -/
theorem not_homogeneousSpace (hCH : continuum.{0} = aleph 1) :
    ¬ HomogeneousSpace DoubledBaireMillerSet := by
  intro hhom
  let : Nontrivial (baireMillerSet hCH) := nontrivial_baireMillerSet hCH
  obtain ⟨q, hq⟩ := exists_ne (basePt hCH)
  exact DoubledPoint.not_homogeneousSpace (not_isOpen_singleton_basePt hCH) hq
    ((Homeomorph.homogeneousSpace_iff (homeomorphCH hCH)).mp hhom)

/-- Under CH, `DoubledBaireMillerSet` is not countable dense homogeneous (since it is connected,
second-countable, and non-homogeneous). -/
theorem not_countableDenseHomogeneousSpace (hCH : continuum.{0} = aleph 1) :
    ¬ CountableDenseHomogeneousSpace DoubledBaireMillerSet := by
  intro hcdh
  let : SecondCountableTopology DoubledBaireMillerSet := secondCountableTopology hCH
  let : PreconnectedSpace DoubledBaireMillerSet := (biconnectedSpace hCH).toPreconnectedSpace
  have hopen_orbits : OpenOrbitsSpace DoubledBaireMillerSet :=
    OpenProblemTheorems.openOrbitsSpace_of_secondCountable_cdh
  apply not_homogeneousSpace hCH
  refine ⟨fun x y ↦ ?_⟩
  have hO_open : IsOpen {z : DoubledBaireMillerSet | ∃ h : DoubledBaireMillerSet ≃ₜ
      DoubledBaireMillerSet, h x = z} := hopen_orbits.out x
  have hOc_open : IsOpen {z : DoubledBaireMillerSet | ∃ h : DoubledBaireMillerSet ≃ₜ
      DoubledBaireMillerSet, h x = z}ᶜ := by
    rw [isOpen_iff_forall_mem_open]
    intro z hz
    refine ⟨{w | ∃ h : DoubledBaireMillerSet ≃ₜ DoubledBaireMillerSet, h z = w}, ?_,
      hopen_orbits.out z, ⟨Homeomorph.refl _, rfl⟩⟩
    rintro w ⟨h₁, rfl⟩ ⟨h₂, h2⟩
    exact hz ⟨h₂.trans h₁.symm, by simp [h2]⟩
  have hO_cl : IsClosed {z : DoubledBaireMillerSet | ∃ h : DoubledBaireMillerSet ≃ₜ
      DoubledBaireMillerSet, h x = z} := by
    rw [← isOpen_compl_iff]
    exact hOc_open
  have huniv : {z : DoubledBaireMillerSet | ∃ h : DoubledBaireMillerSet ≃ₜ
      DoubledBaireMillerSet, h x = z} = Set.univ :=
    (isClopen_iff.mp ⟨hO_cl, hO_open⟩).resolve_left
      (Set.ne_empty_iff_nonempty.mpr ⟨x, Homeomorph.refl _, rfl⟩)
  have hy : y ∈ {z : DoubledBaireMillerSet | ∃ h : DoubledBaireMillerSet ≃ₜ
      DoubledBaireMillerSet, h x = z} := huniv ▸ trivial
  exact hy

end DoubledBaireMillerSet

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.AsymmetricBaireMillerSet
section _Consolidated_005

/-!
# An asymmetric Baire Miller biconnected set under CH

Under the continuum hypothesis, we augment the Baire-Miller transfinite recursion of
`TopologyByExample.Spaces.DoubledBaireMillerSet` with an `ω₁`-enumeration of all functions
`g : seed → MillerPlane.carrier`, adding a countable anti-homogeneity sequence (and at most one
banned point) at each stage so that no self-homeomorphism can carry a fixed seed point `p₀` to a
second fixed seed point `p₁`.

The resulting planar subspace `AsymmetricBaireMillerSet` (defaulting to `∅` when CH fails) is,
under CH, a nondegenerate, $T_1$, metrizable, second-countable, separable, perfectly normal,
paracompact, Lindelöf, Baire, non-completely-metrizable, biconnected, dispersion-free (Lipham)
space with a countable dispersion set that is neither $\sigma$-compact, nor locally connected,
nor homogeneous (hence also not countable dense homogeneous).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.AsymmetricBaireMiller

open MillerPlane MillerCH BaireMiller

/-- Two distinct fixed points in `seed`. -/
theorem exists_two_seed_points : ∃ p₀ ∈ seed, ∃ p₁ ∈ seed, p₀ ≠ p₁ := by
  have hne : verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨0, by norm_num⟩ ≠
      verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨1, by norm_num⟩ := by
    intro h
    have h2 : (0 : ℝ) = 1 := congrArg (fun p : carrier ↦ p.val.2) h
    norm_num at h2
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdisj⟩ := t2_separation hne
  obtain ⟨p₀, hp₀S, hp₀U⟩ := seed_dense.exists_mem_open hUo ⟨_, h0U⟩
  obtain ⟨p₁, hp₁S, hp₁V⟩ := seed_dense.exists_mem_open hVo ⟨_, h1V⟩
  exact ⟨p₀, hp₀S, p₁, hp₁S, fun h ↦ disjoint_left.mp hdisj hp₀U (h ▸ hp₁V)⟩

/-- First distinguished seed point. -/
def p₀ : carrier := exists_two_seed_points.choose

theorem p₀_mem_seed : p₀ ∈ seed := exists_two_seed_points.choose_spec.1

/-- Second distinguished seed point, distinct from `p₀`. -/
def p₁ : carrier := exists_two_seed_points.choose_spec.2.choose

theorem p₁_mem_seed : p₁ ∈ seed := exists_two_seed_points.choose_spec.2.choose_spec.1

theorem p₀_ne_p₁ : p₀ ≠ p₁ := exists_two_seed_points.choose_spec.2.choose_spec.2

/-- There are at most continuum many functions `seed → carrier`. -/
theorem cardinal_seed_maps : #(seed → carrier) ≤ 𝔠 := by
  have hseed : #seed ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr seed_countable
  have hcar : #carrier ≤ 𝔠 := by
    have hR2 : #(ℝ × ℝ) = 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real,
        Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
    exact (Cardinal.mk_le_of_injective Subtype.val_injective).trans hR2.le
  have hpow : #(seed → carrier) = #carrier ^ #seed := by
    simpa only [Cardinal.lift_id] using Cardinal.mk_arrow seed carrier
  rw [hpow]
  calc #carrier ^ #seed ≤ 𝔠 ^ #seed := Cardinal.power_le_power_right hcar
    _ ≤ 𝔠 ^ ℵ₀ :=
      Cardinal.power_le_power_left
        (ne_of_gt (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_continuum)) hseed
    _ = 𝔠 := by
      rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]

/-- Under CH, `seed → carrier` admits an `OmegaOne`-indexed enumeration. -/
theorem exists_map_enumeration (hCH : continuum.{0} = aleph 1) :
    ∃ enumMap : OmegaOne → (seed → carrier), Function.Surjective enumMap := by
  have : Nonempty (seed → carrier) := ⟨fun _ ↦ p₀⟩
  have hc : #(seed → carrier) ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_seed_maps
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Predicate: `g : seed → carrier` has a limit along `seed` at `x ∈ carrier`. -/
def HasSeedLim (g : seed → carrier) (x : carrier) : Prop :=
  ∃ y : carrier, Tendsto g (Filter.comap (Subtype.val : seed → carrier) (𝓝 x)) (𝓝 y)

/-- Chosen limit of `g` at `x` when `HasSeedLim g x` holds. -/
def seedLim (g : seed → carrier) (x : carrier) : carrier := by
  classical
  exact if h : HasSeedLim g x then h.choose else p₀

theorem tendsto_seedLim {g : seed → carrier} {x : carrier} (h : HasSeedLim g x) :
    Tendsto g (Filter.comap (Subtype.val : seed → carrier) (𝓝 x)) (𝓝 (seedLim g x)) := by
  simp only [seedLim, h, ↓reduceDIte]
  exact h.choose_spec

theorem comap_seed_nhds_neBot (x : carrier) :
    (Filter.comap (Subtype.val : seed → carrier) (𝓝 x)).NeBot := by
  rw [Filter.comap_neBot_iff]
  intro t ht
  obtain ⟨U, hUt, hUo, hxU⟩ := mem_nhds_iff.mp ht
  obtain ⟨s, hsS, hsU⟩ := seed_dense.exists_mem_open hUo ⟨x, hxU⟩
  exact ⟨⟨s, hsS⟩, hUt hsU⟩

/-- Anti-homogeneity step: given `g : seed → carrier`, countable `history` and `D`, choose a
sequence `antiSeq : ℕ → carrier` outside `seed`, `history`, and `⋃ r ∈ D, composant r`, and an
optional `banned : Option carrier` outside `seed ∪ D ∪ range antiSeq`, witnessing that no
self-homeomorphism fixing `p₀ ↦ p₁` can extend `g`. -/
theorem exists_anti_hom_step {ι : Type*} [Countable ι]
    (g : seed → carrier) (history : ι → LocalCurve seedPlane)
    {D : Set carrier} (hD : D.Countable) :
    ∃ (antiSeq : ℕ → carrier) (banned : Option carrier),
      (∀ n, antiSeq n ∉ seed) ∧
      (∀ n i, (antiSeq n).val ∉ (history i).curve) ∧
      (∀ n, ∀ r ∈ D, antiSeq n ∉ composant r) ∧
      (∀ b, banned = some b → b ∉ seed ∧ b ∉ D ∧ ∀ n, b ≠ antiSeq n) ∧
      (¬HasSeedLim g (antiSeq 0) ∨
        (∃ b, banned = some b ∧ HasSeedLim g (antiSeq 0) ∧ seedLim g (antiSeq 0) = b) ∨
        (antiSeq 0 ≠ antiSeq 1 ∧ HasSeedLim g (antiSeq 0) ∧ HasSeedLim g (antiSeq 1) ∧
          seedLim g (antiSeq 0) = seedLim g (antiSeq 1)) ∨
        (∀ n, dist (antiSeq n) p₀ < 1 / (n + 1 : ℝ) ∧
          HasSeedLim g (antiSeq n) ∧ seedLim g (antiSeq n) = antiSeq n)) := by
  have : CompactSpace carrier := isCompact_iff_compactSpace.mp isCompact_carrier
  let Forbidden : Set carrier :=
    seed ∪ (⋃ i, (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (history i).curve) ∪ (⋃ r ∈ D, composant r)
  have hMseed : IsMeagre seed := by
    have : seed = ⋃ s ∈ seed, ({s} : Set carrier) := by ext x; simp
    rw [this]
    exact isMeagre_biUnion seed_countable fun s _ ↦ (isNowhereDense_singleton_carrier s).isMeagre
  have hMhist : IsMeagre (⋃ i, (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (history i).curve) :=
    isMeagre_iUnion fun i ↦ (isNowhereDense_localCurve (history i)).isMeagre
  have hMD : IsMeagre (⋃ r ∈ D, composant r) :=
    isMeagre_biUnion hD fun r _ ↦ indecomposable_carrier.isMeagre_composant r
  have hMF : IsMeagre Forbidden := (hMseed.union hMhist).union hMD
  have hnotF : ∀ {z}, z ∈ Forbiddenᶜ →
      z ∉ seed ∧ (∀ i, z.val ∉ (history i).curve) ∧ (∀ r ∈ D, z ∉ composant r) := by
    intro z hz
    refine ⟨fun hs ↦ hz (Or.inl (Or.inl hs)),
      fun i hi ↦ hz (Or.inl (Or.inr (mem_iUnion.mpr ⟨i, hi⟩))),
      fun r hr hrc ↦ hz (Or.inr (mem_biUnion hr hrc))⟩
  -- Case 1: some `z ∈ Forbiddenᶜ` has no limit for `g`.
  by_cases h1 : ∃ z ∈ Forbiddenᶜ, ¬HasSeedLim g z
  · obtain ⟨z, hz, hnolim⟩ := h1
    obtain ⟨hns, hnh, hnd⟩ := hnotF hz
    exact ⟨fun _ ↦ z, none, fun _ ↦ hns, fun _ ↦ hnh, fun _ ↦ hnd,
      (fun _ h ↦ by cases h), Or.inl hnolim⟩
  push Not at h1
  -- Case 2: some `z ∈ Forbiddenᶜ` maps outside `seed ∪ D ∪ {z}`.
  by_cases h2 : ∃ z ∈ Forbiddenᶜ, seedLim g z ∉ seed ∧ seedLim g z ∉ D ∧ seedLim g z ≠ z
  · obtain ⟨z, hz, hls, hld, hlz⟩ := h2
    obtain ⟨hns, hnh, hnd⟩ := hnotF hz
    exact ⟨fun _ ↦ z, some (seedLim g z), fun _ ↦ hns, fun _ ↦ hnh, fun _ ↦ hnd,
      fun b hb ↦ by cases hb; exact ⟨hls, hld, fun _ ↦ hlz⟩,
      Or.inr (Or.inl ⟨seedLim g z, rfl, h1 z hz, rfl⟩)⟩
  push Not at h2
  -- Case 3: `seedLim g` is not injective on `Forbiddenᶜ`.
  by_cases h3 : ∃ z₁ ∈ Forbiddenᶜ, ∃ z₂ ∈ Forbiddenᶜ, z₁ ≠ z₂ ∧ seedLim g z₁ = seedLim g z₂
  · obtain ⟨z₁, hz₁, z₂, hz₂, hne, heq⟩ := h3
    obtain ⟨hns₁, hnh₁, hnd₁⟩ := hnotF hz₁
    obtain ⟨hns₂, hnh₂, hnd₂⟩ := hnotF hz₂
    refine ⟨fun n ↦ if n = 0 then z₁ else z₂, none,
      fun n ↦ by dsimp only; split_ifs <;> assumption,
      fun n ↦ by dsimp only; split_ifs <;> assumption,
      fun n ↦ by dsimp only; split_ifs <;> assumption,
      (fun _ h ↦ by cases h),
      Or.inr (Or.inr (Or.inl ⟨by simp [hne], by simp [h1 z₁ hz₁], by simp [h1 z₂ hz₂],
        by simp [heq]⟩))⟩
  push Not at h3
  -- Case 4: `seedLim g` is injective on `Forbiddenᶜ`, so the preimage `E` of `seed ∪ D`
  -- is countable; outside `E` every `z ∈ Forbiddenᶜ` satisfies `seedLim g z = z`.
  let E : Set carrier := {z ∈ Forbiddenᶜ | seedLim g z ∈ seed ∪ D}
  have hEcnt : E.Countable := by
    have : Countable (seed ∪ D : Set carrier) := (seed_countable.union hD).to_subtype
    have hinj : Function.Injective
        (fun z : E ↦ (⟨seedLim g z.val, z.property.2⟩ : (seed ∪ D : Set carrier))) := by
      intro z₁ z₂ heq
      apply Subtype.ext
      by_contra hne
      exact h3 z₁.val z₁.property.1 z₂.val z₂.property.1 hne (congrArg Subtype.val heq)
    exact Set.countable_coe_iff.mp hinj.countable
  have hME : IsMeagre E := by
    have : E = ⋃ z ∈ E, ({z} : Set carrier) := by ext x; simp
    rw [this]
    exact isMeagre_biUnion hEcnt fun z _ ↦ (isNowhereDense_singleton_carrier z).isMeagre
  have hMFE : IsMeagre (Forbidden ∪ E) := hMF.union hME
  have hpick : ∀ n : ℕ, ∃ z : carrier, z ∈ (Forbidden ∪ E)ᶜ ∧ dist z p₀ < 1 / (n + 1 : ℝ) := by
    intro n
    have hpos : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
    obtain ⟨z, hznot, hzball⟩ := (dense_of_mem_residual hMFE).exists_mem_open
      Metric.isOpen_ball ⟨p₀, Metric.mem_ball_self hpos⟩
    exact ⟨z, hznot, Metric.mem_ball.mp hzball⟩
  choose antiSeq hantiNot hantiDist using hpick
  have hantiF : ∀ n, antiSeq n ∈ Forbiddenᶜ := fun n h ↦ hantiNot n (Or.inl h)
  have hantiFix : ∀ n, seedLim g (antiSeq n) = antiSeq n := fun n ↦ by
    by_contra hne
    have hmem : seedLim g (antiSeq n) ∈ seed ∪ D := by
      by_contra hnotSD
      rw [mem_union, not_or] at hnotSD
      exact hne (h2 (antiSeq n) (hantiF n) hnotSD.1 hnotSD.2)
    exact hantiNot n (Or.inr ⟨hantiF n, hmem⟩)
  refine ⟨antiSeq, none,
    fun n ↦ (hnotF (hantiF n)).1,
    fun n ↦ (hnotF (hantiF n)).2.1,
    fun n ↦ (hnotF (hantiF n)).2.2,
    (fun _ h ↦ by cases h),
    Or.inr (Or.inr (Or.inr fun n ↦ ⟨hantiDist n, h1 _ (hantiF n), hantiFix n⟩))⟩

/-- Output of one stage of the asymmetric Baire-Miller CH recursion. -/
structure AsymStage where
  /-- Fresh point chosen in the stage's separator. -/
  point : carrier
  /-- Fresh point chosen in the stage's Baire target. -/
  bairePoint : carrier
  /-- Countable anti-homogeneity sequence chosen for the stage's seed map. -/
  antiSeq : ℕ → carrier
  /-- Optional banned point (excluded from all future stages). -/
  banned : Option carrier
  /-- Local separating curve chosen for the stage's trace subset. -/
  curve : LocalCurve seedPlane
  /-- `point` lies outside the fixed seed. -/
  point_notMem_seed : point ∉ seed
  /-- `bairePoint` lies outside the fixed seed. -/
  bairePoint_notMem_seed : bairePoint ∉ seed
  /-- Every `antiSeq n` lies outside the fixed seed. -/
  antiSeq_notMem_seed : ∀ n, antiSeq n ∉ seed
  /-- `bairePoint` lies in a different composant from `point`. -/
  bairePoint_notMem_composant : bairePoint ∉ composant point

/-- All points contributed to the constructed set at a single stage. -/
def AsymStage.stagePts (s : AsymStage) : Set carrier :=
  insert s.point (insert s.bairePoint (range s.antiSeq))

theorem AsymStage.stagePts_countable (s : AsymStage) : s.stagePts.Countable :=
  ((countable_range s.antiSeq).insert s.bairePoint).insert s.point

theorem AsymStage.stagePts_disjoint_seed (s : AsymStage) : Disjoint s.stagePts seed := by
  rw [disjoint_left]
  rintro x (rfl | rfl | ⟨n, rfl⟩) hx
  · exact s.point_notMem_seed hx
  · exact s.bairePoint_notMem_seed hx
  · exact s.antiSeq_notMem_seed n hx

/-- All points whose composants are avoided by future stages (stage points plus optional banned
point). -/
def AsymStage.avoidPts (s : AsymStage) : Set carrier :=
  s.stagePts ∪ {b | s.banned = some b}

theorem AsymStage.avoidPts_countable (s : AsymStage) : s.avoidPts.Countable := by
  refine s.stagePts_countable.union ?_
  cases h : s.banned with
  | none =>
    have : {b | (none : Option carrier) = some b} = ∅ := by ext b; simp
    rw [this]; exact countable_empty
  | some b₀ =>
    have : {b | (some b₀ : Option carrier) = some b} = {b₀} := by ext b; simp [eq_comm]
    rw [this]; exact countable_singleton b₀

/-- One transfinite stage of the asymmetric Baire-Miller CH recursion. -/
theorem exists_asym_stage_step (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) (enumBaire : OmegaOne → BaireTarget)
    (enumMap : OmegaOne → (seed → carrier)) (a : OmegaOne)
    (old : ∀ b, b < a → AsymStage) :
    ∃ out : AsymStage,
      out.point.val ∈ (enumSep a).val ∧
      out.bairePoint ∈ (enumBaire a).val.1 ∧
      (∀ n, out.bairePoint ∈ (enumBaire a).val.2 n) ∧
      (∀ b (hb : b < a), ∀ x ∈ out.stagePts, x.val ∉ (old b hb).curve.curve) ∧
      (∀ b (hb : b < a), ∀ x ∈ out.stagePts, ∀ r ∈ (old b hb).avoidPts, x ∉ composant r) ∧
      (∀ c, out.banned = some c →
        c ∉ seed ∧ c ∉ out.stagePts ∧ ∀ b (hb : b < a), c ∉ (old b hb).stagePts) ∧
      (¬HasSeedLim (enumMap a) (out.antiSeq 0) ∨
        (∃ c, out.banned = some c ∧ HasSeedLim (enumMap a) (out.antiSeq 0) ∧
          seedLim (enumMap a) (out.antiSeq 0) = c) ∨
        (out.antiSeq 0 ≠ out.antiSeq 1 ∧ HasSeedLim (enumMap a) (out.antiSeq 0) ∧
          HasSeedLim (enumMap a) (out.antiSeq 1) ∧
          seedLim (enumMap a) (out.antiSeq 0) = seedLim (enumMap a) (out.antiSeq 1)) ∨
        (∀ n, dist (out.antiSeq n) p₀ < 1 / (n + 1 : ℝ) ∧
          HasSeedLim (enumMap a) (out.antiSeq n) ∧
          seedLim (enumMap a) (out.antiSeq n) = out.antiSeq n)) ∧
      Disjoint out.curve.curve
        ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (enumTrace a).val) ∪
          (Subtype.val : carrier → ℝ × ℝ) '' out.stagePts ∪
          ⋃ b : Iio a, (Subtype.val : carrier → ℝ × ℝ) '' (old b.val b.property).stagePts) := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let B := enumSep a
  let δ := enumTrace a
  let T := enumBaire a
  let g := enumMap a
  let history : Iio a → LocalCurve seedPlane := fun b ↦ (old b.val b.property).curve
  let D : Set carrier := ⋃ b : Iio a, (old b.val b.property).avoidPts
  have hD : D.Countable := countable_iUnion fun b ↦ (old b.val b.property).avoidPts_countable
  obtain ⟨p, hpB, hpJ, hpD⟩ :=
    exists_fresh_point_of_localCurves B.property.1 B.property.2.1 B.property.2.2.1 B.property.2.2.2
      history hD
  have hp_notMem_seed : p ∉ seed := fun hpS ↦
    B.property.2.2.2.notMem_of_mem_left hpB (mem_image_of_mem _ hpS)
  obtain ⟨q, hqO, hqW, hq_notMem_seed, hqJ, hqD⟩ :=
    exists_baire_fresh_point T history (hD.insert p)
  have hq_not_p : q ∉ composant p := hqD p (mem_insert p D)
  obtain ⟨antiSeq, banned, hantiSeed, hantiJ, hantiD, hbanSpec, hantiCase⟩ :=
    exists_anti_hom_step g history ((hD.insert p).insert q)
  have hδc : δ.val.Countable := seed_countable.mono δ.property.1
  have hδΔ : (Subtype.val : carrier → ℝ × ℝ) '' δ.val ⊆ seedPlane := image_mono δ.property.1
  let curPts : Set carrier := insert p (insert q (range antiSeq))
  have hcurPts_cnt : curPts.Countable := ((countable_range antiSeq).insert q).insert p
  let H : Set (ℝ × ℝ) :=
    (Subtype.val : carrier → ℝ × ℝ) '' (seed \ δ.val) ∪
      (Subtype.val : carrier → ℝ × ℝ) '' curPts ∪
      ⋃ b : Iio a, (Subtype.val : carrier → ℝ × ℝ) '' (old b.val b.property).stagePts
  have hH : H.Countable :=
    (((seed_countable.mono sdiff_subset).image _).union (hcurPts_cnt.image _)).union
      (countable_iUnion fun b ↦ (old b.val b.property).stagePts_countable.image _)
  have hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ.val) H := by
    rw [disjoint_left]
    rintro _ ⟨r, hrδ, rfl⟩ hmem
    rcases hmem with (⟨s, ⟨_, hsnot⟩, hseq⟩ | ⟨x, hxcur, hxeq⟩) | hprev
    · exact hsnot (Subtype.val_injective hseq ▸ hrδ)
    · have hrS : x ∈ seed := Subtype.val_injective hxeq ▸ δ.property.1 hrδ
      rcases hxcur with rfl | rfl | ⟨n, rfl⟩
      · exact hp_notMem_seed hrS
      · exact hq_notMem_seed hrS
      · exact hantiSeed n hrS
    · obtain ⟨_, ⟨b, rfl⟩, x, hxb, hxeq⟩ := hprev
      have hrS : x ∈ seed := Subtype.val_injective hxeq ▸ δ.property.1 hrδ
      exact (old b.val b.property).stagePts_disjoint_seed.notMem_of_mem_left hxb hrS
  obtain ⟨x, l, r, c, d, hl, hr, hc, hcd, hd, hδdense⟩ := δ.property.2
  obtain ⟨J, hJH, _⟩ := exists_localCurve hδc hH hδH x hl hr hc hcd hd hδdense
  let out : AsymStage :=
    ⟨p, q, antiSeq, banned, J.mono hδΔ, hp_notMem_seed, hq_notMem_seed, hantiSeed, hq_not_p⟩
  refine ⟨out, hpB, hqO, hqW, ?_, ?_, ?_, hantiCase,
    by simpa only [out, AsymStage.stagePts, curPts, LocalCurve.curve_mono, H] using hJH⟩
  · intro b hb x hx
    rcases hx with rfl | rfl | ⟨n, rfl⟩
    · exact hpJ ⟨b, hb⟩
    · exact hqJ ⟨b, hb⟩
    · exact hantiJ n ⟨b, hb⟩
  · intro b hb x hx r hr
    have hrD : r ∈ D := mem_iUnion.mpr ⟨⟨b, hb⟩, hr⟩
    rcases hx with rfl | rfl | ⟨n, rfl⟩
    · exact hpD r hrD
    · exact hqD r (Or.inr hrD)
    · exact hantiD n r (Or.inr (Or.inr hrD))
  · intro c hc
    obtain ⟨hcS, hcDpq, hcAnti⟩ := hbanSpec c hc
    refine ⟨hcS, ?_, fun b hb hcb ↦ hcDpq (Or.inr (Or.inr (mem_iUnion.mpr ⟨⟨b, hb⟩, Or.inl hcb⟩)))⟩
    rintro (rfl | rfl | ⟨n, rfl⟩)
    · exact hcDpq (Or.inr (Or.inl rfl))
    · exact hcDpq (Or.inl rfl)
    · exact hcAnti n rfl

/-- The transfinite sequence of asymmetric Baire-Miller stages. -/
def asymStages (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace)
    (enumBaire : OmegaOne → BaireTarget) (enumMap : OmegaOne → (seed → carrier)) :
    OmegaOne → AsymStage :=
  wellFounded_lt.fix fun a old ↦
    (exists_asym_stage_step enumSep enumTrace enumBaire enumMap a old).choose

/-- Specification of `asymStages`. -/
theorem asymStages_spec (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace)
    (enumBaire : OmegaOne → BaireTarget) (enumMap : OmegaOne → (seed → carrier)) (a : OmegaOne) :
    let s := asymStages enumSep enumTrace enumBaire enumMap
    (s a).point.val ∈ (enumSep a).val ∧
      (s a).bairePoint ∈ (enumBaire a).val.1 ∧
      (∀ n, (s a).bairePoint ∈ (enumBaire a).val.2 n) ∧
      (∀ b < a, ∀ x ∈ (s a).stagePts, x.val ∉ (s b).curve.curve) ∧
      (∀ b < a, ∀ x ∈ (s a).stagePts, ∀ r ∈ (s b).avoidPts, x ∉ composant r) ∧
      (∀ c, (s a).banned = some c →
        c ∉ seed ∧ c ∉ (s a).stagePts ∧ ∀ b < a, c ∉ (s b).stagePts) ∧
      (¬HasSeedLim (enumMap a) ((s a).antiSeq 0) ∨
        (∃ c, (s a).banned = some c ∧ HasSeedLim (enumMap a) ((s a).antiSeq 0) ∧
          seedLim (enumMap a) ((s a).antiSeq 0) = c) ∨
        ((s a).antiSeq 0 ≠ (s a).antiSeq 1 ∧ HasSeedLim (enumMap a) ((s a).antiSeq 0) ∧
          HasSeedLim (enumMap a) ((s a).antiSeq 1) ∧
          seedLim (enumMap a) ((s a).antiSeq 0) = seedLim (enumMap a) ((s a).antiSeq 1)) ∨
        (∀ n, dist ((s a).antiSeq n) p₀ < 1 / (n + 1 : ℝ) ∧
          HasSeedLim (enumMap a) ((s a).antiSeq n) ∧
          seedLim (enumMap a) ((s a).antiSeq n) = (s a).antiSeq n)) ∧
      Disjoint (s a).curve.curve
        ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (enumTrace a).val) ∪
          (Subtype.val : carrier → ℝ × ℝ) '' (s a).stagePts ∪
          ⋃ b : Iio a, (Subtype.val : carrier → ℝ × ℝ) '' (s b.val).stagePts) := by
  dsimp only
  rw [asymStages, WellFounded.fix_eq]
  exact (exists_asym_stage_step enumSep enumTrace enumBaire enumMap a
    (fun b _ ↦ asymStages enumSep enumTrace enumBaire enumMap b)).choose_spec

/-- Fixed CH enumeration of seed maps. -/
abbrev eMap (hCH : continuum.{0} = aleph 1) : OmegaOne → (seed → carrier) :=
  (exists_map_enumeration hCH).choose

/-- Under CH, the asymmetric Baire-Miller subset of `MillerPlane.carrier`. -/
def asymBaireMillerSet (hCH : continuum.{0} = aleph 1) : Set carrier :=
  seed ∪ ⋃ a : OmegaOne, (asymStages (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).stagePts

end TopologyByExample.AsymmetricBaireMiller

namespace TopologyByExample

open MillerPlane MillerCH BaireMiller AsymmetricBaireMiller

/-- The asymmetric Baire-Miller subset of `MillerPlane.carrier`, defaulting to `∅` when CH fails. -/
def asymmetricBaireMillerSet : Set carrier := by
  classical
  exact if h : continuum.{0} = aleph 1 then asymBaireMillerSet h else ∅

/-- Under CH, a separable, metrizable, Baire, non-completely-metrizable, non-homogeneous Lipham
space. -/
abbrev AsymmetricBaireMillerSet := asymmetricBaireMillerSet

namespace AsymmetricBaireMillerSet

theorem set_eq (hCH : continuum.{0} = aleph 1) :
    asymmetricBaireMillerSet = asymBaireMillerSet hCH := by
  unfold asymmetricBaireMillerSet
  exact dite_eq_left hCH

private abbrev stg (hCH : continuum.{0} = aleph 1) :=
  asymStages (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH)

theorem dense (hCH : continuum.{0} = aleph 1) : Dense asymmetricBaireMillerSet := by
  rw [set_eq hCH]
  exact seed_dense.mono subset_union_left

theorem countable_composant_inter (hCH : continuum.{0} = aleph 1) (q : carrier) :
    (asymmetricBaireMillerSet ∩ composant q).Countable := by
  rw [set_eq hCH]
  unfold asymBaireMillerSet
  rw [union_inter_distrib_right]
  refine (seed_countable.mono inter_subset_left).union ?_
  -- At most one stage `a` can meet `composant q`.
  by_cases hne : ∃ a : OmegaOne, ((stg hCH a).stagePts ∩ composant q).Nonempty
  · obtain ⟨a₀, x₀, hx₀s, hx₀q⟩ := hne
    have hsub : (⋃ a : OmegaOne, (stg hCH a).stagePts) ∩ composant q ⊆ (stg hCH a₀).stagePts := by
      rintro x ⟨hxU, hxq⟩
      obtain ⟨_, ⟨a, rfl⟩, hxa⟩ := hxU
      rcases lt_trichotomy a a₀ with hlt | rfl | hgt
      · exfalso
        exact (asymStages_spec _ _ _ _ a₀).2.2.2.2.1 a hlt x₀ hx₀s x (Or.inl hxa)
          (mem_composant_symm
            (indecomposable_carrier.mem_composant_trans (mem_composant_symm hx₀q) hxq))
      · exact hxa
      · exfalso
        exact (asymStages_spec _ _ _ _ a).2.2.2.2.1 a₀ hgt x hxa x₀ (Or.inl hx₀s)
          (indecomposable_carrier.mem_composant_trans (mem_composant_symm hx₀q) hxq)
    exact (stg hCH a₀).stagePts_countable.mono hsub
  · push Not at hne
    have hemp : (⋃ a : OmegaOne, (stg hCH a).stagePts) ∩ composant q = ∅ := by
      ext x
      simp only [mem_inter_iff, mem_iUnion, mem_empty_iff_false, iff_false, not_and]
      rintro ⟨a, hxa⟩ hxq
      exact Set.eq_empty_iff_forall_notMem.mp (hne a) x ⟨hxa, hxq⟩
    rw [hemp]; exact countable_empty

theorem isPreconnected (hCH : continuum.{0} = aleph 1) :
    IsPreconnected asymmetricBaireMillerSet := by
  rw [set_eq hCH]
  apply isPreconnected_of_inter_closed_connected_separators isCompact_carrier
  intro B hBc hBp hBs
  by_cases hdis : Disjoint B seedPlane
  · obtain ⟨a, ha⟩ := (exists_separator_enumeration hCH).choose_spec ⟨B, hBc, hBp, hBs, hdis⟩
    have hpB : (stg hCH a).point.val ∈ B := by
      have h := (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).1
      change (stg hCH a).point.val ∈ ((exists_separator_enumeration hCH).choose a).val at h
      rwa [ha] at h
    exact ⟨(stg hCH a).point, Or.inr (mem_iUnion.mpr ⟨a, Or.inl rfl⟩), hpB⟩
  · rw [not_disjoint_iff] at hdis
    obtain ⟨_, hpB, p, hpS, rfl⟩ := hdis
    exact ⟨p, Or.inl hpS, hpB⟩

theorem widelyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    WidelyConnectedSpace AsymmetricBaireMillerSet :=
  widelyConnectedSpace_of_countable_composant_intersections
    (isPreconnected hCH) (countable_composant_inter hCH)

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial AsymmetricBaireMillerSet := by
  have hp₀ : p₀ ∈ asymmetricBaireMillerSet := by
    rw [set_eq hCH]; exact Or.inl p₀_mem_seed
  have hp₁ : p₁ ∈ asymmetricBaireMillerSet := by
    rw [set_eq hCH]; exact Or.inl p₁_mem_seed
  exact ⟨⟨⟨p₀, hp₀⟩, ⟨p₁, hp₁⟩, fun h ↦ p₀_ne_p₁ (congrArg Subtype.val h)⟩⟩

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty AsymmetricBaireMillerSet := by
  have := nontrivial hCH; infer_instance

theorem metrizableSpace : MetrizableSpace AsymmetricBaireMillerSet := inferInstance

theorem secondCountableTopology : SecondCountableTopology AsymmetricBaireMillerSet := inferInstance

private theorem mem_trace_of_mem_curve (hCH : continuum.{0} = aleph 1) (a : OmegaOne) {p : carrier}
    (hpM : p ∈ asymmetricBaireMillerSet) (hpJ : p.val ∈ (stg hCH a).curve.curve) :
    p ∈ (eTr hCH a).val := by
  rw [set_eq hCH] at hpM
  have hdis := (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.2.2.2.2.2
  rcases hpM with hpS | hxU
  · by_contra hpnot
    exact hdis.notMem_of_mem_left hpJ (Or.inl (Or.inl (mem_image_of_mem _ ⟨hpS, hpnot⟩)))
  · obtain ⟨_, ⟨b, rfl⟩, hpb⟩ := hxU
    rcases lt_trichotomy b a with hlt | rfl | hgt
    · exact (hdis.notMem_of_mem_left hpJ
        (Or.inr (mem_iUnion.mpr ⟨⟨b, hlt⟩, mem_image_of_mem _ hpb⟩))).elim
    · exact (hdis.notMem_of_mem_left hpJ (Or.inl (Or.inr (mem_image_of_mem _ hpb)))).elim
    · exact ((asymStages_spec _ _ _ _ b).2.2.2.1 a hgt p hpb hpJ).elim

private theorem biconnected_and_no_dispersion (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace AsymmetricBaireMillerSet ∧ ¬HasDispersionPoint AsymmetricBaireMillerSet := by
  let _ : WidelyConnectedSpace AsymmetricBaireMillerSet := widelyConnectedSpace hCH
  let _ : Nontrivial AsymmetricBaireMillerSet := nontrivial hCH
  let sepFamily : Set (Set AsymmetricBaireMillerSet) :=
    range fun a : OmegaOne ↦
      (Subtype.val : AsymmetricBaireMillerSet → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stg hCH a).curve.curve)
  have hsep : ∀ S ∈ sepFamily, MillerTheory.SeparatingSet S := by
    rintro _ ⟨a, rfl⟩
    exact (stg hCH a).curve.separating_carrier.preimage_subtype (dense hCH)
  have hnotB : ¬MillerTheory.HasPropertyB sepFamily := by
    rintro ⟨Q, hQ⟩
    let D₁ : Set carrier :=
      {p : carrier | ∃ hp : p ∈ seed,
        (⟨p, by change p ∈ asymmetricBaireMillerSet; rw [set_eq hCH]; exact Or.inl hp⟩ :
          AsymmetricBaireMillerSet) ∈ Q}
    have hD₁ : D₁ ⊆ seed := fun _ ⟨hp, _⟩ ↦ hp
    rcases exists_locallyDense_of_seed_partition D₁ hD₁ with hloc₁ | hloc₂
    · obtain ⟨a, ha⟩ := (exists_trace_enumeration hCH).choose_spec ⟨D₁, hD₁, hloc₁⟩
      obtain ⟨z, hzS, hzQ⟩ := (hQ _ ⟨a, rfl⟩).2
      have hz_tr : z.val ∈ (eTr hCH a).val := mem_trace_of_mem_curve hCH a z.property hzS
      have hzD₁ : z.val ∈ D₁ := by
        change z.val ∈ ((exists_trace_enumeration hCH).choose a).val at hz_tr
        rwa [ha] at hz_tr
      obtain ⟨hpS, hpQ⟩ := hzD₁
      exact hzQ
        (show z ∈ Q from (Subtype.ext rfl : (⟨z.val, _⟩ : AsymmetricBaireMillerSet) = z) ▸ hpQ)
    · obtain ⟨a, ha⟩ := (exists_trace_enumeration hCH).choose_spec ⟨seed \ D₁, sdiff_subset, hloc₂⟩
      obtain ⟨z, hzS, hzQ⟩ := (hQ _ ⟨a, rfl⟩).1
      have hz_tr : z.val ∈ (eTr hCH a).val := mem_trace_of_mem_curve hCH a z.property hzS
      have hzD₂ : z.val ∈ seed \ D₁ := by
        change z.val ∈ ((exists_trace_enumeration hCH).choose a).val at hz_tr
        rwa [ha] at hz_tr
      exact hzD₂.2 ⟨hzD₂.1, by simpa using hzQ⟩
  exact MillerTheory.biconnected_no_dispersion sepFamily hsep hnotB

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace AsymmetricBaireMillerSet := (biconnected_and_no_dispersion hCH).1

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint AsymmetricBaireMillerSet := (biconnected_and_no_dispersion hCH).2

theorem not_isCompletelyMetrizableSpace (hCH : continuum.{0} = aleph 1) :
    ¬IsCompletelyMetrizableSpace AsymmetricBaireMillerSet :=
  not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
    (dense hCH) (countable_composant_inter hCH)

theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet AsymmetricBaireMillerSet := by
  let D : Set AsymmetricBaireMillerSet :=
    (Subtype.val : AsymmetricBaireMillerSet → carrier) ⁻¹' seed
  refine ⟨D, seed_countable.preimage Subtype.val_injective, fun C hCsub hCconn ↦ ?_⟩
  by_contra hnot
  have hwide := widelyConnectedSpace hCH
  have hCdense : Dense C := hwide.dense_of_preconnected C hCconn hnot
  have hsep : MillerTheory.SeparatingSet
      ((Subtype.val : AsymmetricBaireMillerSet → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stg hCH ⊥).curve.curve)) :=
    (stg hCH ⊥).curve.separating_carrier.preimage_subtype (dense hCH)
  obtain ⟨x, hxS, hxC⟩ := hsep.inter_nonempty hCconn hCdense
  have hxSeed : x.val ∈ seed :=
    (eTr hCH ⊥).property.1 (mem_trace_of_mem_curve hCH ⊥ x.property hxS)
  exact hCsub hxC hxSeed

theorem baireSpace (hCH : continuum.{0} = aleph 1) : BaireSpace AsymmetricBaireMillerSet := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo ⟨v₀, hv₀⟩
  obtain ⟨O, hOo, hOV⟩ := isOpen_induced_iff.mp hVo
  have hOne : O.Nonempty := ⟨v₀.val, (Set.ext_iff.mp hOV v₀).mpr hv₀⟩
  choose W hWo hWU using fun n ↦ isOpen_induced_iff.mp (hUo n)
  have hWd : ∀ n, Dense (W n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro G hGo hGne
    obtain ⟨m, hmM, hmG⟩ := (dense hCH).exists_mem_open hGo hGne
    have hGm_open : IsOpen ((Subtype.val : AsymmetricBaireMillerSet → carrier) ⁻¹' G) :=
      hGo.preimage continuous_subtypeVal
    obtain ⟨u, huG, huU⟩ := dense_iff_inter_open.mp (hUd n) _ hGm_open ⟨⟨m, hmM⟩, hmG⟩
    exact ⟨u.val, huG, (Set.ext_iff.mp (hWU n) u).mpr huU⟩
  let T : BaireTarget := ⟨(O, W), hOo, hOne, fun n ↦ ⟨hWo n, hWd n⟩⟩
  obtain ⟨a, ha⟩ := (exists_baire_enumeration hCH).choose_spec T
  let q := (stg hCH a).bairePoint
  have hqO : q ∈ O := by
    have h := (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.1
    change q ∈ ((exists_baire_enumeration hCH).choose a).val.1 at h
    rwa [ha] at h
  have hqW : ∀ n, q ∈ W n := fun n ↦ by
    have h := (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.1 n
    change q ∈ ((exists_baire_enumeration hCH).choose a).val.2 n at h
    rwa [ha] at h
  let q' : AsymmetricBaireMillerSet :=
    ⟨q, by
      change q ∈ asymmetricBaireMillerSet
      rw [set_eq hCH]; exact Or.inr (mem_iUnion.mpr ⟨a, Or.inr (Or.inl rfl)⟩)⟩
  refine ⟨q', (Set.ext_iff.mp hOV q').mp hqO,
    mem_iInter.mpr fun n ↦ (Set.ext_iff.mp (hWU n) q').mp (hqW n)⟩

/-- Under CH, `AsymmetricBaireMillerSet` is not homogeneous: no self-homeomorphism carries
`p₀` to `p₁`. -/
theorem not_homogeneousSpace (hCH : continuum.{0} = aleph 1) :
    ¬HomogeneousSpace AsymmetricBaireMillerSet := by
  intro hhom
  have hp₀M : p₀ ∈ asymmetricBaireMillerSet := by rw [set_eq hCH]; exact Or.inl p₀_mem_seed
  have hp₁M : p₁ ∈ asymmetricBaireMillerSet := by rw [set_eq hCH]; exact Or.inl p₁_mem_seed
  obtain ⟨h, hh⟩ := hhom.out ⟨p₀, hp₀M⟩ ⟨p₁, hp₁M⟩
  let incl : seed → AsymmetricBaireMillerSet :=
    fun s ↦
      ⟨s.val, by change s.val ∈ asymmetricBaireMillerSet; rw [set_eq hCH]; exact Or.inl s.property⟩
  let g : seed → carrier := fun s ↦ (h (incl s)).val
  obtain ⟨a, ha⟩ := (exists_map_enumeration hCH).choose_spec g
  have ha_eq : eMap hCH a = g := ha
  -- For every `z ∈ AsymmetricBaireMillerSet`, `g` converges along `seed` at `z` to `(h z).val`.
  have hlim_eq : ∀ z : AsymmetricBaireMillerSet,
      HasSeedLim g z.val ∧ seedLim g z.val = (h z).val := by
    intro z
    have ht : Tendsto g (Filter.comap (Subtype.val : seed → carrier) (𝓝 z.val)) (𝓝 (h z).val) := by
      have hcont : Tendsto (fun x : AsymmetricBaireMillerSet ↦ (h x).val) (𝓝 z) (𝓝 (h z).val) :=
        (continuous_subtypeVal.comp h.continuous).continuousAt.tendsto
      have hcomap : Filter.comap (Subtype.val : seed → carrier) (𝓝 z.val) =
          Filter.comap incl (𝓝 z) := by
        symm
        rw [nhds_subtype_eq_comap, Filter.comap_comap]
        rfl
      rw [hcomap]
      exact hcont.comp Filter.tendsto_comap
    have hhas : HasSeedLim g z.val := ⟨(h z).val, ht⟩
    have : (Filter.comap (Subtype.val : seed → carrier) (𝓝 z.val)).NeBot :=
      comap_seed_nhds_neBot z.val
    exact ⟨hhas, tendsto_nhds_unique (tendsto_seedLim hhas) ht⟩
  have hspec := (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.2.2.2.2.1
  rw [ha_eq] at hspec
  have hantiM : ∀ n, (stg hCH a).antiSeq n ∈ asymmetricBaireMillerSet := fun n ↦ by
    rw [set_eq hCH]
    exact Or.inr (mem_iUnion.mpr ⟨a, Or.inr (Or.inr ⟨n, rfl⟩)⟩)
  rcases hspec with h1 | ⟨c, hban, _, hceq⟩ | ⟨hne, _, _, heq⟩ | h4
  · exact h1 (hlim_eq ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).1
  · -- Case 2: `c = (h ⟨antiSeq 0, _⟩).val` lies in `M`, contradicting `banned = some c`.
    have hcM : c ∈ asymmetricBaireMillerSet := by
      rw [← hceq, (hlim_eq ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).2]
      exact (h ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).property
    rw [set_eq hCH] at hcM
    have hbanSpec :=
      (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.2.2.2.1 c hban
    rcases hcM with hcS | hxU
    · exact hbanSpec.1 hcS
    · obtain ⟨_, ⟨b, rfl⟩, hcb⟩ := hxU
      rcases lt_trichotomy b a with hlt | rfl | hgt
      · exact hbanSpec.2.2 b hlt hcb
      · exact hbanSpec.2.1 hcb
      · exact (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) b).2.2.2.2.1
          a hgt c hcb c (Or.inr hban) (mem_composant_self c)
  · -- Case 3: `h` maps two distinct points `antiSeq 0 ≠ antiSeq 1` to the same point.
    have h0 := (hlim_eq ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).2
    have h1 := (hlim_eq ⟨(stg hCH a).antiSeq 1, hantiM 1⟩).2
    have heq_val : (h ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).val =
        (h ⟨(stg hCH a).antiSeq 1, hantiM 1⟩).val := h0.symm.trans (heq.trans h1)
    exact hne (congrArg Subtype.val (h.injective (Subtype.ext heq_val)))
  · -- Case 4: `antiSeq n → p₀` while `(h ⟨antiSeq n, _⟩).val = antiSeq n → p₀ ≠ p₁ = (h p₀).val`.
    have hconv :
        Tendsto (fun n : ℕ ↦ (⟨(stg hCH a).antiSeq n, hantiM n⟩ : AsymmetricBaireMillerSet))
          atTop (𝓝 ⟨p₀, hp₀M⟩) := by
      rw [tendsto_subtype_rng, Metric.tendsto_atTop]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N, fun n hn ↦ (h4 n).1.trans (lt_of_le_of_lt ?_ hN)⟩
      exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
    have h1 : Tendsto (fun n : ℕ ↦ (h ⟨(stg hCH a).antiSeq n, hantiM n⟩).val) atTop (𝓝 p₁) := by
      have := (continuous_subtypeVal.comp h.continuous).continuousAt.tendsto.comp hconv
      simpa only [Function.comp_def, hh] using this
    have h2 : Tendsto (fun n : ℕ ↦ (h ⟨(stg hCH a).antiSeq n, hantiM n⟩).val) atTop (𝓝 p₀) := by
      have heq_fn : (fun n : ℕ ↦ (h ⟨(stg hCH a).antiSeq n, hantiM n⟩).val) =
          (fun n : ℕ ↦ (stg hCH a).antiSeq n) := funext fun n ↦
        ((hlim_eq ⟨(stg hCH a).antiSeq n, hantiM n⟩).2.symm.trans (h4 n).2.2)
      rw [heq_fn]
      exact tendsto_subtype_rng.mp hconv
    exact p₀_ne_p₁ (tendsto_nhds_unique h2 h1)

end AsymmetricBaireMillerSet

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.MillerBiconnectedSet
section _Consolidated_006

/-!
# Miller's planar biconnected set without a dispersion point

Under the continuum hypothesis, `MillerBiconnectedSet` is the planar subspace of
`MillerPlane.carrier` produced by the simultaneous transfinite recursion in
`A3MillerCHRecursion`. It is metrizable, second countable, nontrivial, widely
connected, biconnected, has no dispersion point, and is not completely metrizable.
If the continuum hypothesis fails, the carrier defaults to the empty set.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- The subset of `MillerPlane.carrier` produced by Miller's CH construction,
defaulting to the empty set when CH fails. -/
def millerBiconnectedSet : Set MillerPlane.carrier := by
  classical
  exact if h : continuum.{0} = aleph 1 then MillerCH.constructedSet h else ∅

/-- Miller's planar biconnected set without a dispersion point. -/
abbrev MillerBiconnectedSet := millerBiconnectedSet

namespace MillerBiconnectedSet

/-- Under CH, the underlying set is the transfinite recursion output. -/
theorem millerBiconnectedSet_eq (hCH : continuum.{0} = aleph 1) :
    millerBiconnectedSet = MillerCH.constructedSet hCH := by
  unfold millerBiconnectedSet
  exact dite_eq_left hCH

/-- Under CH, Miller's space is dense in the planar bucket-handle carrier. -/
theorem dense (hCH : continuum.{0} = aleph 1) : Dense millerBiconnectedSet := by
  rw [millerBiconnectedSet_eq hCH]
  exact MillerCH.dense_constructedSet hCH

/-- Under CH, Miller's space meets every composant of the carrier in a countable set. -/
theorem countable_composant_inter (hCH : continuum.{0} = aleph 1) (q : MillerPlane.carrier) :
    (millerBiconnectedSet ∩ composant q).Countable := by
  rw [millerBiconnectedSet_eq hCH]
  exact MillerCH.countable_composant_inter_constructedSet hCH q

/-- Under CH, Miller's space has at least two points. -/
theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial MillerBiconnectedSet := by
  change Nontrivial millerBiconnectedSet
  rw [millerBiconnectedSet_eq hCH]
  exact MillerCH.nontrivial_constructedSet hCH

/-- Under CH, Miller's space is nonempty. -/
theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty MillerBiconnectedSet := by
  have := nontrivial hCH
  infer_instance

/-- As a subspace of the Euclidean plane, Miller's space is metrizable. -/
theorem metrizableSpace : MetrizableSpace MillerBiconnectedSet := inferInstance

/-- As a subspace of the Euclidean plane, Miller's space is second countable. -/
theorem secondCountableTopology : SecondCountableTopology MillerBiconnectedSet := inferInstance

/-- Under CH, Miller's space is widely connected. -/
theorem widelyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    WidelyConnectedSpace MillerBiconnectedSet := by
  change WidelyConnectedSpace millerBiconnectedSet
  rw [millerBiconnectedSet_eq hCH]
  exact MillerCH.widelyConnectedSpace_constructedSet hCH

/-- Under CH, Miller's space is connected. -/
theorem connectedSpace (hCH : continuum.{0} = aleph 1) :
    ConnectedSpace MillerBiconnectedSet := by
  have := (widelyConnectedSpace hCH).toPreconnectedSpace
  exact ⟨nonempty hCH⟩

/-- Under CH, Miller's space is biconnected. -/
theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace MillerBiconnectedSet := by
  change BiconnectedSpace millerBiconnectedSet
  rw [millerBiconnectedSet_eq hCH]
  exact (MillerCH.biconnected_no_dispersion_constructedSet hCH).1

/-- Under CH, Miller's space has no dispersion point. -/
theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint MillerBiconnectedSet := by
  change ¬HasDispersionPoint millerBiconnectedSet
  rw [millerBiconnectedSet_eq hCH]
  exact (MillerCH.biconnected_no_dispersion_constructedSet hCH).2

/-- Under CH, Miller's space is not completely metrizable. -/
theorem not_isCompletelyMetrizableSpace (hCH : continuum.{0} = aleph 1) :
    ¬IsCompletelyMetrizableSpace MillerBiconnectedSet := by
  change ¬IsCompletelyMetrizableSpace millerBiconnectedSet
  rw [millerBiconnectedSet_eq hCH]
  exact MillerCH.not_isCompletelyMetrizableSpace_constructedSet hCH

end MillerBiconnectedSet
end TopologyByExample

end
end

end _Consolidated_006
