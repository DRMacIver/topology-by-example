/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupPowers
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CompactCharacterGroups
import TopologyByExample.Theorems.PathToArc

/-!
# Arcs in locally compact Hausdorff groups

Either some compact subgroup already contains an arc, or all compact subgroups
are totally disconnected and rescaling powers gives a nonconstant path.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.LocalGroup

/-- A locally compact Hausdorff group which is not totally disconnected contains an arc
starting at the identity. -/
public theorem exists_arc {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [LocallyCompactSpace G] (hnt : ¬TotallyDisconnectedSpace G) :
    ∃ f : C(unitInterval, G), f 0 = 1 ∧ IsClosedEmbedding f := by
  by_cases ht : ∀ H : Subgroup G, IsCompact (H : Set G) → TotallyDisconnectedSpace H
  · obtain ⟨f, h0, h1⟩ := exists_path_of_escaping ht hnt
    obtain ⟨p, hp, _⟩ := PathLoopErasure.path_contains_injective
      (show Path 1 (f 1) from ⟨f, h0, rfl⟩) h1.symm
    exact ⟨p.toContinuousMap, p.source, p.continuous.isClosedEmbedding hp⟩
  push Not at ht
  obtain ⟨H, hc, hn⟩ := ht
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc
  obtain ⟨f, h0, hf⟩ := CompactGroup.exists_arc hn
  exact ⟨⟨fun t ↦ (f t).val, f.continuous.subtypeVal⟩, congrArg Subtype.val h0,
    f.continuous.subtypeVal.isClosedEmbedding (Subtype.val_injective.comp hf.injective)⟩

/-- In a locally compact Hausdorff space with a compatible group law, total path
disconnectedness implies total disconnectedness. -/
public theorem totallyDisconnected_of_totallyPathDisconnected
    {X : Type*} [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
    [AdmitsTopologicalGroupStructure X] [TotallyPathDisconnectedSpace X] :
    TotallyDisconnectedSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  by_contra h
  obtain ⟨f, _, hi⟩ := exists_arc h
  exact zero_ne_one (hi.injective (TotallyPathDisconnectedSpace.eq_of_joined (f 0) (f 1)
    ⟨⟨f, rfl, rfl⟩⟩))

end TopologyByExample.LocalGroup
