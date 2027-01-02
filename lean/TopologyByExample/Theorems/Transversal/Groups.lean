/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Cube
public import TopologyByExample.Theorems.AlphaTwoUpgradeRules
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Detecting the two dichotomies by a cube in a group

Compact groups are controlled by their dyadic sections. The result
extends to groups of pointwise countable type via a compact subgroup
and to ω-bounded groups by reflection on separable subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal

open CardinalCharacteristics Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

open CompactGroup

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- For a compact group the cube detects weight at least the
bounding number, with no separation hypothesis. -/
theorem OmitsCube.compact_group [CompactSpace G] (h : OmitsCube G) :
    weight G < Cardinal.lift.{u} boundingNumber := by
  obtain ⟨hd, hw, s, -, hs, -⟩ := dyadic_reflection (G := G)
  rw [hw]
  exact (h.subspace hs).dyadic

/-- A compact subgroup of countable outer character bounds the
character of the whole group. -/
theorem OmitsCube.group_character (h : OmitsCube G) (ht : PointwiseCountableType G) :
    character G < Cardinal.lift.{u} boundingNumber := by
  obtain ⟨K, hc, hb⟩ := compact_subgroup ht
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  exact (character_le K hb).trans_lt (h.subspace IsEmbedding.subtypeVal).compact_group

/-- Separable subsets of an ω-bounded group lie in compact subgroups. -/
theorem OmitsCube.group_omega (h : OmitsCube G)
    (hb : ∀ S : Set G, S.Countable → IsCompact (closure S)) : Space .one G := by
  apply closed_separable_iff.mpr
  intro C _ _
  obtain ⟨K, hK, hCK⟩ := compact_hull hb C
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : Space .one K := one_of_small_weight (h.subspace IsEmbedding.subtypeVal).compact_group
  exact of_embedding (IsEmbedding.inclusion hCK)

variable [AdmitsTopologicalGroupStructure X]

/-- In a group of pointwise countable type, both dichotomies have
exactly the character threshold of the α-properties. -/
theorem group_criterion (ht : PointwiseCountableType X) :
    (FullTransversalDichotomy X ↔ character X < Cardinal.lift.{u} boundingNumber) ∧
    (PartialTransversalDichotomy X ↔ character X < Cardinal.lift.{u} boundingNumber) ∧
    (OmitsCube X ↔ character X < Cardinal.lift.{u} boundingNumber) := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  obtain ⟨ha, hb, hc⟩ := cube_criterion (X := X) fun h ↦ one_of_character (h.group_character ht)
  have hw := hc.symm.trans (character_iff ht .one)
  exact ⟨ha.trans hw, hb.trans hw, hw⟩

/-- The same cube is a complete obstruction for ω-bounded groups. -/
theorem omega_criterion (hb : ∀ S : Set X, S.Countable → IsCompact (closure S)) :
    (FullTransversalDichotomy X ↔ OmitsCube X) ∧
    (PartialTransversalDichotomy X ↔ OmitsCube X) ∧
    (Space .one X ↔ OmitsCube X) := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact cube_criterion fun h ↦ h.group_omega hb

/-- Either dichotomy implies α₁ in these two classes of groups. -/
theorem one_of_group (h : FullTransversalDichotomy X ∨ PartialTransversalDichotomy X)
    (ht : PointwiseCountableType X ∨ ∀ S : Set X, S.Countable → IsCompact (closure S)) :
    Space .one X := by
  rcases ht with ht | ht
  · exact (character_iff ht .one).mpr ((group_criterion ht).2.2.mp (omitsCube h))
  exact (omega_criterion ht).2.2.mpr (omitsCube h)

end TopologyByExample.Alpha.Transversal
