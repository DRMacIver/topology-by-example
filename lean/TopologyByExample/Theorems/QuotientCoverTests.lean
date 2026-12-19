/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.Category
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.SparseTwin044
import TopologyByExample.Theorems.SparseTwin054
import TopologyByExample.Theorems.SparseTwin058

/-!
# Cover tests on the Kolmogorov quotient

The quotient and a section act inversely on open sets. This transports winning
strategies for cover games in both directions, and also the finite subcover test
for core-compactness. Passing to the quotient reduces several covering questions
on R₀ and R₁ spaces to their T₁ and Hausdorff versions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.QuotientCoverTests

open CompactTests CoverGames KolmogorovQuotient

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem target_image {k : Kind} {f : X → Y} (hf : Continuous f)
    {K : Set X} (h : k.target K) : k.target (f '' K) := by
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := h
    exact ⟨f x, image_singleton⟩
  | omega => exact Set.Finite.image f h
  | compact => exact IsCompact.image h hf

/-- A player can pull the opponent's covers back along one map, then pull the
responses back along the other, provided the composite fixes all open sets. -/
theorem wins_of_maps {k : Kind} {r : Size} {m : Memory} {f : X → Y} {g : Y → X}
    (hf : Continuous f) (hg : Continuous g)
    (he : ∀ U : Set Y, IsOpen U → g ⁻¹' (f ⁻¹' U) = U)
    (h : Wins k r m X) : Wins k r m Y := by
  have legal (U : Set (Set Y)) (hu : Legal k U) : Legal k (preimage f '' U) := by
    refine ⟨hu.1.image _, ?_, ?_, ?_⟩
    · rintro _ ⟨u, hmem, rfl⟩
      exact (hu.2.1 u hmem).preimage hf
    · rintro hk ⟨u, hmem, hu'⟩
      apply hu.2.2.1 hk
      have htop := he u (hu.2.1 u hmem)
      rw [hu', preimage_univ] at htop
      exact htop.symm ▸ hmem
    · intro K hK
      obtain ⟨u, hmem, hs⟩ := hu.2.2.2 _ (target_image hf hK)
      exact ⟨_, mem_image_of_mem _ hmem, image_subset_iff.mp hs⟩
  obtain ⟨F, hm, hw⟩ := h.out
  let pull (U : ℕ → Set (Set Y)) := fun n ↦ preimage f '' U n
  refine ⟨fun U n ↦ preimage g '' F (pull U) n, ?_, ?_⟩
  · intro U V n huv
    exact congrArg _ (hm _ _ n fun i hi ↦ congrArg (Set.image (preimage f)) (huv i hi))
  intro U hu
  obtain ⟨hs, hc⟩ := hw (pull U) fun n ↦ legal _ (hu n)
  refine ⟨fun n ↦ ⟨?_, CoverGames.push_size _ (hs n).2⟩, ?_⟩
  · rintro _ ⟨u, hmem, rfl⟩
    obtain ⟨v, hv, rfl⟩ := (hs n).1 hmem
    rwa [he v ((hu n).2.1 v hv)]
  · intro K hK
    obtain ⟨u, hmem, hsub⟩ := hc _ (target_image hg hK)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, image_subset_iff.mp hsub⟩

private theorem mk_section (U : Set (SeparationQuotient X)) (_ : IsOpen U) :
    mkSection ⁻¹' (SeparationQuotient.mk ⁻¹' U) = U := by
  ext a
  simp only [mem_preimage, mk_mkSection]

private theorem section_mk (U : Set X) (h : IsOpen U) :
    SeparationQuotient.mk ⁻¹' (mkSection ⁻¹' U) = U := by
  rw [preimage_mkSection_open h, SeparationQuotient.preimage_image_mk_open h]

/-- The Kolmogorov quotient preserves the cover games, with any of the
target, response size and memory conditions. -/
theorem wins_iff {k : Kind} {r : Size} {m : Memory} :
    Wins k r m (SeparationQuotient X) ↔ Wins k r m X :=
  ⟨wins_of_maps continuous_mkSection SeparationQuotient.continuous_mk section_mk,
   wins_of_maps SeparationQuotient.continuous_mk continuous_mkSection mk_section⟩

/-- The selection principle for finite choices from k-covers passes both ways. -/
theorem kMenger_iff :
    Wins .compact .fin .sequence (SeparationQuotient X) ↔ Wins .compact .fin .sequence X :=
  wins_iff

/-- A cofinal sequence of compact sets passes both ways across the quotient map. -/
theorem hemicompact_iff : Hemicompact (SeparationQuotient X) ↔ Hemicompact X := by
  constructor
  · intro h
    obtain ⟨K, hk, hco⟩ := h.out
    refine ⟨⟨fun n ↦ SeparationQuotient.mk ⁻¹' K n,
      fun n ↦ isCompact_preimage_mk_iff.mpr (hk n), fun A ha ↦ ?_⟩⟩
    obtain ⟨n, hn⟩ := hco _ (isCompact_image_mk_iff.mpr ha)
    exact ⟨n, image_subset_iff.mp hn⟩
  · intro h
    obtain ⟨K, hk, hco⟩ := h.out
    refine ⟨⟨fun n ↦ SeparationQuotient.mk '' K n,
      fun n ↦ isCompact_image_mk_iff.mpr (hk n), fun A ha ↦ ?_⟩⟩
    obtain ⟨n, hn⟩ := hco _ (isCompact_preimage_mk_iff.mpr ha)
    exact ⟨n, (image_preimage_eq A SeparationQuotient.surjective_mk).symm.subset.trans
      (image_mono hn)⟩

/-- First-countable R₀ k-Menger spaces are hemicompact. -/
theorem hemicompact [FirstCountableTopology X] [R0Space X]
    (h : Wins .compact .fin .sequence X) : Hemicompact X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : FirstCountableTopology (SeparationQuotient X) := firstCountableTopology_iff.mpr
    inferInstance
  exact hemicompact_iff.mp (hemi_of_first_kMenger (kMenger_iff.mpr h))

/-- In an R₁ space a σ-compact cover induces a σ-compact cover of the
Hausdorff quotient, where every open cover has a point-finite refinement. -/
theorem metacompact [R1Space X] [SigmaCompactSpace X] : MetacompactSpace X := by
  have : SigmaCompactSpace (SeparationQuotient X) := sigmaCompactSpace_iff.mpr inferInstance
  exact KolmogorovQuotient.metacompactSpace_iff.mp
    metacompactSpace_of_sigmaCompactSpace_of_t2Space

/-- A compact set in an R₁ space has compact closure. Thus a countable
compact cover is a countable union of nowhere dense sets in this case. -/
theorem meagre [R1Space X] [SigmaCompactSpace X] [NowhereLocallyCompactSpace X] :
    IsMeagre (univ : Set X) := by
  rw [← iUnion_compactCovering]
  exact isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre
    (NowhereLocallyCompactSpace.out _ (isCompact_compactCovering X n).closure)

/-- In the Baire case there are no points. -/
theorem empty [R1Space X] [SigmaCompactSpace X] [NowhereLocallyCompactSpace X]
    [BaireSpace X] : IsEmpty X :=
  isEmpty_of_baireSpace_of_isMeagre_univ meagre

/-- In particular the topology is indiscrete. -/
theorem indiscrete [R1Space X] [SigmaCompactSpace X] [NowhereLocallyCompactSpace X]
    [BaireSpace X] : IndiscreteTopology X := by
  have := empty (X := X)
  infer_instance

private theorem core_of_maps {f : X → Y} {g : Y → X} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ U : Set Y, IsOpen U → g ⁻¹' (f ⁻¹' U) = U) [CoreCompactSpace X] :
    CoreCompactSpace Y where
  exists_wayBelowOpen U ho y hy := by
    have hmem : y ∈ g ⁻¹' (f ⁻¹' U) := by rwa [he U ho]
    obtain ⟨V, hv, hvy, hw⟩ :=
      CoreCompactSpace.exists_wayBelowOpen _ (ho.preimage hf) (g y) hmem
    refine ⟨_, hv.preimage hg, hvy, (preimage_mono hw.1).trans (he U ho).subset, ?_⟩
    intro W hW hcov
    have hc : f ⁻¹' U ⊆ ⋃₀ (preimage f '' W) := by
      intro x hx
      obtain ⟨w, hw', hfx⟩ := hcov hx
      exact ⟨_, mem_image_of_mem _ hw', hfx⟩
    have hfin := hw.2 _ (by rintro _ ⟨w, hw', rfl⟩; exact (hW w hw').preimage hf) hc
    obtain ⟨F, hF, hfinite, hcover⟩ :=
      (exists_subset_image_finite_and (p := fun t ↦ V ⊆ ⋃₀ t)).mp hfin
    refine ⟨F, hF, hfinite, fun z hz ↦ ?_⟩
    obtain ⟨_, ⟨w, hw', rfl⟩, hzw⟩ := hcover hz
    exact ⟨w, hw', (he w (hW w (hF hw'))).subset hzw⟩

/-- Core-compactness depends only on the open-set lattice. -/
theorem coreCompact_iff : CoreCompactSpace (SeparationQuotient X) ↔ CoreCompactSpace X :=
  ⟨fun _ ↦ core_of_maps continuous_mkSection SeparationQuotient.continuous_mk section_mk,
   fun _ ↦ core_of_maps SeparationQuotient.continuous_mk continuous_mkSection mk_section⟩

/-- The P-space property passes back along the quotient and along a section. -/
theorem pSpace_iff : PSpace (SeparationQuotient X) ↔ PSpace X :=
  ⟨fun _ ↦ PSpace.of_isInducing SeparationQuotient.isInducing_mk,
   fun _ ↦ PSpace.of_isInducing isInducing_mkSection⟩

/-- Every open set is closed precisely when the Kolmogorov quotient is discrete. -/
theorem partition_iff : PartitionTopologySpace X ↔ DiscreteTopology (SeparationQuotient X) := by
  constructor
  · intro h
    have : PartitionTopologySpace (SeparationQuotient X) :=
      PartitionTopologySpace.of_inducing isInducing_mkSection
    have := PartitionTopologySpace.alexandrov (X := SeparationQuotient X)
    have := PartitionTopologySpace.regular (X := SeparationQuotient X)
    infer_instance
  · intro h
    have := PartitionTopologySpace.of_discrete (X := SeparationQuotient X)
    exact PartitionTopologySpace.of_inducing SeparationQuotient.isInducing_mk

/-- The two transfer directions for partition topologies. -/
theorem partition_clauses :
    (PartitionTopologySpace X → DiscreteTopology (SeparationQuotient X)) ∧
    (DiscreteTopology (SeparationQuotient X) → PartitionTopologySpace X) :=
  ⟨partition_iff.mp, partition_iff.mpr⟩

variable [R0Space X] [PSpace X]

/-- Core-compact R₀ P-spaces have partition topologies. -/
theorem partition_of_core [CoreCompactSpace X] : PartitionTopologySpace X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : PSpace (SeparationQuotient X) := pSpace_iff.mpr inferInstance
  have : CoreCompactSpace (SeparationQuotient X) := coreCompact_iff.mpr inferInstance
  exact partition_iff.mpr PSpace.discreteTopology_of_coreCompactSpace

/-- Weakly locally compact R₀ P-spaces have partition topologies. -/
theorem partition_of_weak [WeaklyLocallyCompactSpace X] : PartitionTopologySpace X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : PSpace (SeparationQuotient X) := pSpace_iff.mpr inferInstance
  have : WeaklyLocallyCompactSpace (SeparationQuotient X) :=
    weaklyLocallyCompactSpace_iff.mpr inferInstance
  exact partition_iff.mpr PSpace.discreteTopology_of_weaklyLocallyCompactSpace

end TopologyByExample.QuotientCoverTests
