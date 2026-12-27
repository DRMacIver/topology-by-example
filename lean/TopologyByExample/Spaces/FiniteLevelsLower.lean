/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsPoint
public import Mathlib.Topology.GDelta.Basic

/-!
# Large local character below the top level

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} {k n : ℕ}

/-- Every allowed size occurs. -/
theorem exists_size [Infinite D] (j : ℕ) (h : k ≤ j) (h' : j ≤ n) :
    ∃ x : Point D k n, x.val.card = j := by
  obtain ⟨s, _, he⟩ := (infinite_univ (α := D)).exists_subset_card_eq j
  exact ⟨⟨s, h.trans_eq he.symm, he.le.trans h'⟩, he⟩

/-- A point below the top cannot be specified by countably many open tests. -/
theorem not_gdelta_at [Uncountable D] (x : Point D k n) (hx : x.val.card < n) :
    ¬IsGδ ({x} : Set (Point D k n)) := by
  classical
  intro hg
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hm (j) : x ∈ U j := mem_iInter.mp (he ▸ mem_singleton x) j
  choose F hf using fun j ↦ control ((ho j).mem_nhds (hm j))
  obtain ⟨i, _, hi⟩ := not_subset.mp fun h ↦ not_countable_univ
    ((x.val.countable_toSet.union (countable_iUnion fun j ↦ (F j).countable_toSet)).mono h)
  obtain ⟨hy, hz⟩ := not_or.mp hi
  have ha := Finset.card_insert_of_notMem (show i ∉ x.val from hy)
  let y : Point D k n := ⟨insert i x.val, x.lower.trans (Finset.card_le_card
    (Finset.subset_insert _ _)), ha.le.trans hx⟩
  have hmem : y ∈ ⋂ j, U j := by
    refine mem_iInter.mpr fun j ↦ hf j y ?_
    intro d hd
    exact Finset.mem_insert.trans (or_iff_right
      (ne_of_mem_of_not_mem (mem_iUnion.mpr ⟨j, hd⟩) hz))
  rw [← he, mem_singleton_iff] at hmem
  have hne : y.val.card ≠ x.val.card := ha.trans_ne (Nat.succ_ne_self _)
  exact hne (congrArg (fun z ↦ z.val.card) hmem)

theorem not_gdelta [Uncountable D] (h : k < n) :
    ¬∀ x : Point D k n, IsGδ ({x} : Set (Point D k n)) := by
  obtain ⟨x, hx⟩ := exists_size (D := D) k le_rfl h.le
  exact fun hg ↦ not_gdelta_at x (hx.trans_lt h) (hg x)

end Point

end TopologyByExample.FiniteLevels
