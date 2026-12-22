/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceChain
public import TopologyByExample.Theorems.Disconnectedness

/-!
# The three discrete layers of the incidence chain

The leaves are isolated, then the vertices are isolated in the complement of the
leaves, and the remaining two ends are separated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.IncidenceChain

open Space

/-- Every nonempty subset has an isolated point in its first occupied layer. -/
theorem scattered : ScatteredSpace Space := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro S hS
  by_cases hl : ∃ p, leaf p ∈ S
  · obtain ⟨p, hp⟩ := hl
    have ho : IsOpen ({leaf p} : Set Space) := show Open _ from ⟨by simp, by simp⟩
    exact ⟨_, hp, _, ho.mem_nhds rfl, inter_subset_left⟩
  push Not at hl
  by_cases hv : ∃ x, vertex x ∈ S
  · obtain ⟨x, hx⟩ := hv
    let U := insert (vertex x) (range leaf)
    have ho : IsOpen U := by
      change Open U
      constructor
      · intro y hy
        have he : y = x := by simpa [U] using hy
        refine ⟨0, ∅, ∅, finite_empty, by simp, countable_empty, ?_⟩
        rintro (z | p | e) h
        · exact Or.inl (congrArg vertex ((show z = y from h).trans he))
        · exact Or.inr (mem_range_self p)
        exact False.elim h
      simp [U]
    refine ⟨_, hx, U, ho.mem_nhds (mem_insert _ _), ?_⟩
    rintro _ ⟨h | ⟨p, rfl⟩, hs⟩
    · exact h
    exact (hl p hs).elim
  push Not at hv
  obtain ⟨x | p | e, h⟩ := hS
  · exact (hv x h).elim
  · exact (hl p h).elim
  refine ⟨_, h, {pole (!e)}ᶜ, isOpen_compl_singleton.mem_nhds (by simp), ?_⟩
  rintro (x | p | d) ⟨hd, hs⟩
  · exact (hv x hs).elim
  · exact (hl p hs).elim
  cases e <;> cases d <;> simp_all

end TopologyByExample.IncidenceChain
