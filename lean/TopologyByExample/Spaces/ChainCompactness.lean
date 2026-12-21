/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidPunctured
public import TopologyByExample.Spaces.RigidCountableBouquet
import all TopologyByExample.Spaces.RigidLocal
import all TopologyByExample.Theorems.RigidRetraction
import Mathlib.Tactic.TypeStar

/-!
# Compactness and Baire category after attaching finite chains

The collapse map has compact preimages of compact sets. At each point of
the original space the preimages of compact neighbourhoods yield compact
neighbourhoods upstairs. At the added nodes the least open neighbourhood
is finite. The isolated chain tops belong to every dense subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace RigidRetraction

open Space

variable {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]

/-- An open cover of the preimage covers it as soon as it covers the base copy. -/
theorem compact_preimage {K : Set X} (hk : IsCompact K) : IsCompact (retract ⁻¹' K) := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  have h : includeBase '' K ⊆ retract ⁻¹' K := by
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  obtain ⟨F, hf⟩ := (hk.image continuous_includeBase).elim_finite_subcover U ho (h.trans hcov)
  refine ⟨F, fun z hz ↦ ?_⟩
  exact (specializes_retract z).mem_open (isOpen_biUnion fun i _ ↦ ho i)
    (hf (mem_image_of_mem _ hz))

/-- A countable compact cover lifts under collapse and restricts to the closed base. -/
theorem sigmaCompact_iff : SigmaCompactSpace (Space X) ↔ SigmaCompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_includeBase.sigmaCompactSpace, fun _ ↦ ?_⟩
  refine ⟨⟨fun n ↦ retract ⁻¹' compactCovering X n,
    fun n ↦ compact_preimage (isCompact_compactCovering X n), ?_⟩⟩
  rw [← preimage_iUnion, iUnion_compactCovering, preimage_univ]

/-- At a base point compact neighbourhoods lift, and at a node the least
open neighbourhood is already compact. -/
theorem locallyCompact_iff : LocallyCompactSpace (Space X) ↔ LocallyCompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_includeBase.locallyCompactSpace, fun _ ↦ ⟨?_⟩⟩
  intro z U hU
  obtain ⟨V, hv, ho, hz⟩ := mem_nhds_iff.mp hU
  cases z with
  | base x =>
    obtain ⟨K, hk, hsub, hc⟩ := LocallyCompactSpace.local_compact_nhds x _
      (ho.1.mem_nhds (show x ∈ includeBase ⁻¹' V from hz))
    exact ⟨_, continuous_retract.continuousAt.preimage_mem_nhds hk,
      fun p hp ↦ hv ((specializes_retract p).mem_open ho (hsub hp)), compact_preimage hc⟩
  | node n i =>
    exact ⟨_, (open_tail n i).mem_nhds ⟨i, mem_Ici.mpr le_rfl, rfl⟩,
      fun _ h ↦ hv ((specializes_node.mpr h).mem_open ho hz),
      ((toFinite (Ici i)).image (node n)).isCompact⟩

/-- The isolated tops of the chains are dense and belong to every dense set. -/
theorem baire : BaireSpace (Space X) := by
  refine ⟨fun _ _ hd ↦ dense_iff_inter_open.mpr fun U ho hu ↦ ?_⟩
  have hit : ∃ n, node n ⊤ ∈ U := by
    obtain ⟨p, hp⟩ := hu
    cases p with
    | base x =>
      obtain ⟨n, hn⟩ := (denseRange_denseSeq X).exists_mem_open ho.1 ⟨x, hp⟩
      exact ⟨n, ho.2.2 n hn ⊤⟩
    | node n i => exact ⟨n, ho.2.1 n i ⊤ le_top hp⟩
  obtain ⟨n, hn⟩ := hit
  have ht : IsOpen ({node n ⊤} : Set (Space X)) := by
    simpa only [Ici_top, image_singleton] using open_tail (X := X) n ⊤
  exact ⟨_, hn, mem_iInter.mpr fun i ↦ (hd i).mem_of_isOpen_singleton ht⟩

end RigidRetraction

namespace RigidPunctured

/-- The punctured plane is open in the plane and locally compact. -/
theorem locallyCompact : LocallyCompactSpace Space :=
  RigidRetraction.locallyCompact_iff.mpr IntegerPuncturedPlane.isOpen_region.locallyCompactSpace

/-- Every dense subset contains the isolated chain tops. -/
theorem baire : BaireSpace Space := RigidRetraction.baire (X := IntegerPuncturedPlane.Space)

end RigidPunctured

namespace RigidCountableBouquet

/-- The countable compact cover of the bouquet lifts under collapse. -/
theorem sigmaCompact : SigmaCompactSpace Space :=
  RigidRetraction.sigmaCompact_iff.mpr inferInstance

/-- Every dense subset contains the isolated chain tops. -/
theorem baire : BaireSpace Space := RigidRetraction.baire

end RigidCountableBouquet

end TopologyByExample
