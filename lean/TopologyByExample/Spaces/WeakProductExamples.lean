/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductCovers
public import TopologyByExample.Theorems.WeakProductCriteria
public import TopologyByExample.Spaces.WeakProductHSpace
public import TopologyByExample.Spaces.WeakProductHomotopyGroups
public import TopologyByExample.Theorems.WeakProductKappa
public import TopologyByExample.Theorems.WeakProductMarkerGame
public import TopologyByExample.Theorems.WeakProductMetricKernels
public import TopologyByExample.Theorems.WeakProductMixedNormality
public import TopologyByExample.Spaces.WeakProductProfiles
public import TopologyByExample.Spaces.WeakProductReal
public import TopologyByExample.Theorems.WeakProductSigmaGroups
public import TopologyByExample.Spaces.WeakProductSymmetry

/-!
# Mixed weak powers with finite, intermediate and full sets of active coordinates

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

open Cardinal

section

variable {I G : Type} [One G] {L : Set I} [TopologicalSpace G] [MetrizableSpace G]

theorem mixed_hereditary : ∀ S : Set (Mixed G L), MetaLindelofSpace S ∧ VanDouwenDSpace S := by
  have := factor_metrizable (G := G)
  exact (metric_networks (b := base G L)).2.2.2

theorem mixed_d : VanDouwenDSpace (Mixed G L) := by
  have := factor_metrizable (G := G)
  exact (metric_networks (b := base G L)).2.2.1.vanDouwen

end

variable {I G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {L : Set I}

omit [IsTopologicalGroup G] in
theorem nonconstant_path [Nonempty I] [Nontrivial G] [PathConnectedSpace G] :
    ¬ TotallyPathDisconnectedSpace (Mixed G L) := by
  intro h
  obtain ⟨a, b, hn⟩ := exists_pair_ne G
  obtain ⟨i⟩ := ‹Nonempty I›
  exact hn (line_injective (L := L) i (TotallyPathDisconnectedSpace.eq_of_joined _ _
    ((PathConnectedSpace.joined a b).map (line_continuous i))))

variable [Infinite I] [PreconnectedSpace G] [Nontrivial G]

theorem homogeneous (h : L.Infinite) : HomogeneousSpace (Mixed G L) :=
  homogeneous_iff.mpr h

theorem not_bihomogeneous (h : L.Finite) : ¬ BihomogeneousSpace (Mixed G L) :=
  fun hh ↦ bihomogeneous_iff.mp hh h

theorem not_group [MetrizableSpace G] (h : #L < #I) :
    ¬ AdmitsTopologicalGroupStructure (Mixed G L) := fun hg ↦ h.ne (group_iff.mp hg)

end Switch

end TopologyByExample.WeakProduct
