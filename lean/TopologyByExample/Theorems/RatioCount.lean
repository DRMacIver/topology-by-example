/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RatioCover
public import TopologyByExample.Theorems.BlockCount

/-!
# Orbits of block words with bounded ratios

The total space inherits countability and a countable basis from the
unrestricted block words. Its constant tails still supply common
specialisations in the orbit space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.RatioBlocks

variable {G : Type*} [Group G] [Countable G]

/-- The orbits form a quotient of a subset of a countable space. -/
theorem countable : Countable (Space G) := by
  have : Countable (CompactBlocks.Total G) := CompactBlocks.total_countable
  exact quotient_covering.surjective.countable

/-- The orbit map takes a countable basis of the subspace to a countable basis. -/
theorem secondCountable : SecondCountableTopology (Space G) := by
  have : SecondCountableTopology (CompactBlocks.Total G) := CompactBlocks.total_secondCountable
  exact quotient_covering.isOpenQuotientMap.secondCountableTopology

/-- The positive tests distinguish different words on each covering chart. -/
theorem t0 : T0Space (Space G) := by
  have : T0Space (Total G) := by
    refine ⟨fun x y h ↦ Subtype.ext (Subtype.ext (funext fun n ↦ funext fun i ↦
      Option.ext fun g ↦ ?_))⟩
    exact h.mem_open_iff (open_slice n i g)
  apply T0Space.of_open_cover
  intro x
  obtain ⟨y, rfl⟩ := quotient_covering.surjective x
  obtain ⟨e, hy, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph y
  exact ⟨e.target, he.symm ▸ e.map_source hy, e.open_target, e.toHomeomorphSourceTarget.t0Space⟩

private theorem specializes_tail (x : Total G) :
    ∃ N, ∀ m ≥ N, project x ⤳ project (point m (1 : G)) := by
  obtain ⟨g, N, hg, -⟩ := CompactBlocks.constant_tail x.val
  refine ⟨N, fun m hm ↦ ?_⟩
  rw [← project_smul g⁻¹ x]
  refine Specializes.map ?_ quotient_covering.continuous
  apply (subtype_specializes_iff _ _).mpr
  rw [smul_total, point_val]
  apply CompactBlocks.specializes_iff.mpr
  intro n i a ha
  rw [CompactBlocks.point_val] at ha
  split at ha
  · rw [CompactBlocks.smul_val, hg n (hm.trans ‹m ≤ n›), ← ha]
    by_cases hi : i = 0 <;> simp [CompactBlocks.single, hi]
  · cases ha

/-- Translate the eventual labels to the identity and keep their common tail. -/
theorem ultraconnected : UltraconnectedSpace (Space G) := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  obtain ⟨u, rfl⟩ := quotient_covering.surjective x
  obtain ⟨v, rfl⟩ := quotient_covering.surjective y
  obtain ⟨m, hm⟩ := specializes_tail u
  obtain ⟨n, hn⟩ := specializes_tail v
  exact ⟨_, hm _ (le_max_left m n), hn _ (le_max_right m n)⟩

end TopologyByExample.RatioBlocks
