/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinProductBasic

/-!
# No point of an uncountable product is a Gδ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BernsteinCross

open BernsteinAction

variable (A : Set Index) [Uncountable A]

/-- A countable list of basic neighbourhoods restricts only countably
many coordinates. -/
theorem not_gdelta_at (x : Product A) : ¬IsGδ ({x} : Set (Product A)) := by
  classical
  intro hg
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hm (j) : x ∈ U j := mem_iInter.mp (he ▸ mem_singleton x) j
  choose F s hs hF using fun j ↦ isOpen_pi_iff.mp (ho j) x (hm j)
  obtain ⟨i, -, hi⟩ := not_subset.mp fun h ↦ not_countable_univ
    ((countable_iUnion fun j ↦ (F j).countable_toSet).mono h)
  have := nontrivial i.val
  obtain ⟨a, ha⟩ := exists_ne (x i)
  have hy : update x i a ∈ ⋂ j, U j := by
    refine mem_iInter.mpr fun j ↦ hF j ?_
    intro k hk
    have hn : k ≠ i := fun h ↦ hi (mem_iUnion.mpr ⟨j, h ▸ hk⟩)
    rw [update_of_ne hn]
    exact (hs j k hk).2
  rw [← he, mem_singleton_iff] at hy
  exact ha ((update_self i a x).symm.trans (congrFun hy i))

theorem not_gdelta_points : ¬∀ x : Product A, IsGδ ({x} : Set (Product A)) :=
  fun h ↦ not_gdelta_at A 0 (h 0)

end TopologyByExample.BernsteinCross
