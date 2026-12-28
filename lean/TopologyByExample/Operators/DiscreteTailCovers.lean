/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteTailExtension
public import TopologyByExample.Theorems.DiscreteCoversUnions
public import TopologyByExample.Theorems.WeaklySigmaDiscreteSum
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.ClosedCoverRefinements
import TopologyByExample.Theorems.BingRefinements
import TopologyByExample.Theorems.Subspaces.Refinements
import TopologyByExample.Theorems.LeafBundle020

/-!
# Countable covers of discrete tail extensions

The root space and each leaf level are closed. Each leaf level is
discrete, and the projection to the roots has countable fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DiscreteTailExtension

variable {X : Type*} [TopologicalSpace X]

private def part : ℕ → Set (DiscreteTailExtension X)
  | 0 => range root
  | n + 1 => range fun x ↦ leaf x n

private theorem closed_part : ∀ n, IsClosed (part (X := X) n)
  | 0 => embedding.isClosed_range
  | n + 1 => closed_row_subset n Subset.rfl

private theorem leaf_discrete (n : ℕ) : DiscreteTopology (part (X := X) (n+1)) := by
  apply isDiscrete_iff_discreteTopology.mp
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨x, rfl⟩
  exact ⟨_, open_leaf x n, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self x))⟩

omit [TopologicalSpace X] in
private theorem cover_parts : (⋃ n, part (X := X) n) = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  induction z using induction with
  | root x => exact mem_iUnion.mpr ⟨0, mem_range_self x⟩
  | leaf x n => exact mem_iUnion.mpr ⟨n+1, mem_range_self x⟩

theorem everySubsetGDelta_iff :
    EverySubsetGDelta (DiscreteTailExtension X) ↔ EverySubsetGDelta X := by
  refine ⟨EverySubsetGDelta.of_injective embedding.continuous embedding.injective,
    fun h ↦ EverySubsetGDelta.of_closed_iUnion part closed_part ?_ cover_parts⟩
  rintro (_ | n)
  · exact (EverySubsetGDelta.invariant embedding.isEmbedding.toHomeomorph).mp h
  have := leaf_discrete (X := X) n
  exact fun _ ↦ (isOpen_discrete _).isGδ

theorem sigmaDiscrete_iff :
    SigmaDiscreteSpace (DiscreteTailExtension X) ↔ SigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ SigmaDiscreteSpace.of_injective embedding.continuous embedding.injective,
    fun h ↦ SigmaDiscreteSpace.of_iUnion part ?_ cover_parts⟩
  rintro (_ | n)
  · exact (SigmaDiscreteSpace.invariant embedding.isEmbedding.toHomeomorph).mp h
  have := leaf_discrete (X := X) n
  have : SigmaClosedDiscreteSpace (part (X := X) (n+1)) := SigmaClosedDiscreteSpace.of_discrete
  exact SigmaClosedDiscreteSpace.sigmaDiscrete

theorem sigmaClosedDiscrete_iff :
    SigmaClosedDiscreteSpace (DiscreteTailExtension X) ↔ SigmaClosedDiscreteSpace X := by
  refine ⟨fun _ ↦ SigmaClosedDiscreteSpace.of_injective embedding.continuous embedding.injective,
    fun h ↦ SigmaClosedDiscreteSpace.of_closed_iUnion part closed_part ?_ cover_parts⟩
  rintro (_ | n)
  · exact (SigmaClosedDiscreteSpace.invariant embedding.isEmbedding.toHomeomorph).mp h
  have := leaf_discrete (X := X) n
  exact SigmaClosedDiscreteSpace.of_discrete

theorem weaklySigmaDiscrete_iff :
    WeaklySigmaDiscreteSpace (DiscreteTailExtension X) ↔ WeaklySigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ WeaklySigmaDiscreteSpace.of_injective embedding.continuous embedding.injective,
    fun h ↦ WeaklySigmaDiscreteSpace.of_closed_iUnion part closed_part ?_ cover_parts⟩
  rintro (_ | n)
  · exact (WeaklySigmaDiscreteSpace.invariant embedding.isEmbedding.toHomeomorph).mp h
  have := leaf_discrete (X := X) n
  have : SigmaClosedDiscreteSpace (part (X := X) (n+1)) := SigmaClosedDiscreteSpace.of_discrete
  exact SigmaClosedDiscreteSpace.weaklySigmaDiscrete

theorem countableDimensional_iff :
    CountableDimensionalSpace (DiscreteTailExtension X) ↔ CountableDimensionalSpace X := by
  refine countableDimensional_iff_of_discrete_remainder embedding.isEmbedding
    (S := (range root)ᶜ) (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_) (fun _ ↦ (em _).symm)
  exact fun x hx ↦ ⟨_, open_off_root x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

theorem compactSetsCountable_iff :
    CompactSetsCountable (DiscreteTailExtension X) ↔ CompactSetsCountable X := by
  refine ⟨fun h ↦ h.of_injective embedding.continuous embedding.injective, fun h K hk ↦ ?_⟩
  have hc := h _ (hk.image continuous_proj)
  refine ((hc.image root).union (hc.biUnion fun x _ ↦ countable_range (leaf x))).mono ?_
  intro z hz
  induction z using induction with
  | root x => exact .inl (mem_image_of_mem _ (mem_image_of_mem proj hz))
  | leaf x n => exact .inr (mem_iUnion₂.mpr ⟨x, mem_image_of_mem proj hz, mem_range_self n⟩)

private theorem subpara_leaves (n : ℕ) : SubparacompactSpace (part (X := X) (n+1)) := by
  have := leaf_discrete (X := X) n
  exact subparacompact_of_closed_discrete_cover (fun _ ↦ univ) (fun _ ↦ isClosed_univ)
    (fun _ ↦ IsDiscrete.univ) (iUnion_const _)

theorem subparacompact_iff :
    SubparacompactSpace (DiscreteTailExtension X) ↔ SubparacompactSpace X := by
  refine ⟨Subspaces.subparacompact embedding, fun h ↦
    SubparacompactSpace.of_closed_cover part closed_part cover_parts ?_⟩
  rintro (_ | n)
  · exact (Homeomorph.subpara_iff embedding.isEmbedding.toHomeomorph).mp h
  exact subpara_leaves n

theorem submetacompact_iff :
    SubmetacompactSpace (DiscreteTailExtension X) ↔ SubmetacompactSpace X := by
  refine ⟨Subspaces.submetacompact embedding, fun h ↦
    SubmetacompactSpace.of_closed_cover part closed_part cover_parts ?_⟩
  rintro (_ | n)
  · exact (Homeomorph.submeta_iff embedding.isEmbedding.toHomeomorph).mp h
  exact submeta_of_subpara (h := subpara_leaves n)

end TopologyByExample.DiscreteTailExtension
