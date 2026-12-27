/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointCompactObstructions
public import TopologyByExample.Spaces.IdealPointOriginalPanel
public import TopologyByExample.Spaces.IdealPointExamples
public import TopologyByExample.Spaces.LeafBundle027
public import TopologyByExample.Theorems.LindelofProper

/-!
# Compact-cover obstructions in products and pointwise function spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

open CoverGames TopologyByExample.IdealPoint.Ranked.Tree

/-- The complementary row cover also works with the original rule. -/
theorem original_not_k : ¬CountableSubcover .compact RankedSupports.Space := by
  obtain ⟨P⟩ := panel
  exact P.not_k_of continuous_inspect P.original P.inspect_original P.original_transversal

/-- A Michael modification witnesses failure of productive Lindelöfness. -/
theorem original_not_productive : ¬ProductivelyLindelof RankedSupports.Space := by
  obtain ⟨P⟩ := panel
  exact P.not_productive_of continuous_inspect P.original P.inspect_original

theorem rule_not_k (b : Bool) : ¬CountableSubcover .compact ↥(rows (rule b)) := by
  cases b
  · exact original_not_k
  exact fun h ↦ not_k_bits (kLindelof_closed homeomorph.symm.isClosedEmbedding h)

theorem rule_not_productive (b : Bool) : ¬ProductivelyLindelof ↥(rows (rule b)) := by
  cases b
  · exact original_not_productive
  exact fun h ↦ not_productive_bits (h.preimage homeomorph.symm.isClosedEmbedding.isProperMap)

variable {J : Type} [Nonempty J] (k : J → Bool)

/-- Closed copies of the factors give the obstruction in every mixed product. -/
theorem mixed_not_k : ¬CountableSubcover .compact (RankedSupports.Mixed k) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  exact fun h ↦ rule_not_k (k j) (kLindelof_closed (RankedSupports.Mixed.factor k j) h)

theorem mixed_not_productive : ¬ProductivelyLindelof (RankedSupports.Mixed k) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  exact fun h ↦ rule_not_productive (k j) (h.preimage (RankedSupports.Mixed.factor k j).isProperMap)

variable (Y : Type) [TopologicalSpace Y] [T2Space Y] [Nontrivial Y]

theorem binary_copy :
    ∃ e : family.bits → family.Functions Y, IsClosedEmbedding e := by
  obtain ⟨a, b, hne⟩ := exists_pair_ne Y
  let e : Bool → Y := fun i ↦ if i then b else a
  refine ⟨_, family.isClosedEmbedding_indicator e ?_⟩
  intro i j
  cases i <;> cases j <;> simp [e, hne, Ne.symm hne]

theorem function_not_k : ¬CountableSubcover .compact (family.Functions Y) := by
  obtain ⟨_, he⟩ := binary_copy Y
  exact fun h ↦ not_k_bits (kLindelof_closed he h)

theorem function_not_productive : ¬ProductivelyLindelof (family.Functions Y) := by
  obtain ⟨_, he⟩ := binary_copy Y
  exact fun h ↦ not_productive_bits (h.preimage he.isProperMap)

end Ranked

end TopologyByExample.IdealPoint
