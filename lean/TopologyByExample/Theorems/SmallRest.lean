/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallPaths
public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.PathPieces
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Path components of the small envelope

Every subbasic open set has clopen trace on the remainder. A connected
subset of the remainder is therefore indiscrete and contractible. Paths
starting in the original copy stay there, so adding the remainder preserves
asphericity and reflects torsion-freeness of the fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SmallEnvelope

variable {X : Type} [TopologicalSpace X]

private theorem clopen_trace {S : Set (SmallEnvelope X)} (hs : S ⊆ rest X)
    {U : Set (SmallEnvelope X)} (hu : Subbasic U) :
    IsClopen ((Subtype.val : S → SmallEnvelope X) ⁻¹' U) := by
  have empty (V : Set X) : (Subtype.val : S → SmallEnvelope X) ⁻¹' (old '' V) = ∅ :=
    eq_empty_of_forall_notMem fun z hz ↦ hs z.property (image_subset_range _ _ hz)
  have test {A : Set X} (ha : Small A) :
      IsClopen ((Subtype.val : S → SmallEnvelope X) ⁻¹' hat A) := by
    have hi : Continuous (Subtype.val : S → SmallEnvelope X) := continuous_subtypeVal
    constructor
    · have h := (subbasic_open (.neg A ha)).preimage hi
      rw [minus, preimage_compl, preimage_union, empty, empty_union] at h
      exact isOpen_compl_iff.mp h
    · have h := (subbasic_open (.pos A ha univ isOpen_univ (subset_univ _))).preimage hi
      rwa [plus, preimage_union, empty, empty_union] at h
  cases hu with
  | orig V _ => rw [empty]; exact isClopen_empty
  | avoid K _ _ => rw [preimage_compl, empty, compl_empty]; exact isClopen_univ
  | neg A ha =>
    rw [minus, preimage_compl, preimage_union, empty, empty_union]
    exact (test ha).compl
  | pos A ha V _ _ =>
    rw [plus, preimage_union, empty, empty_union]
    exact test ha

/-- A connected subset of the remainder has no distinguishable pair of points. -/
theorem contractible_of_connected_rest {S : Set (SmallEnvelope X)}
    (hs : S ⊆ rest X) (hc : IsConnected S) : ContractibleSpace S := by
  have := isConnected_iff_connectedSpace.mp hc
  obtain ⟨y⟩ := (inferInstance : Nonempty S)
  refine SpecializationContractions.contractible_of_extremum y
    (Or.inl fun z ↦ (subtype_specializes_iff _ _).mpr ?_)
  rw [specializes_iff_pure, nhds_generateFrom]
  refine le_iInf₂ fun U hU ↦ le_principal_iff.mpr ?_
  obtain ⟨hy, hU⟩ := hU
  change Subbasic U at hU
  change z ∈ (Subtype.val : S → SmallEnvelope X) ⁻¹' U
  rw [(clopen_trace hs hU).eq_univ ⟨y, hy⟩]
  exact mem_univ _

variable [T2Space X] [SequentialSpace X]

/-- Each based cube stays in the original copy or in a contractible path component
of the remainder. -/
theorem aspherical [AsphericalSpace X] : AsphericalSpace (SmallEnvelope X) := by
  constructor
  intro y n hn
  by_cases hy : y ∈ range old
  · have : AsphericalSpace (range (old : X → SmallEnvelope X)) :=
      asphericalSpace_of_homeomorph old_embedding.isEmbedding.toHomeomorph
    exact PathPieces.subsingleton_at hy (fun _ h ↦ (path_mem h).mp hy) n hn
  have hs : pathComponent y ⊆ rest X := fun _ h ↦ mt (path_mem h).mpr hy
  have := contractible_of_connected_rest hs isPathConnected_pathComponent.isConnected
  have : AsphericalSpace (pathComponent y) := CWComplexes.contractible_aspherical
  exact PathPieces.subsingleton_at (mem_pathComponent_self y) (fun _ h ↦ h) n hn

/-- The original copy is a union of path components, so torsion-freeness is reflected. -/
theorem torsionFree [TorsionFreeFundamentalGroupSpace (SmallEnvelope X)] :
    TorsionFreeFundamentalGroupSpace X :=
  PathPieces.torsionFree old_embedding.isEmbedding (fun _ _ ↦ path_mem)

end TopologyByExample.SmallEnvelope
