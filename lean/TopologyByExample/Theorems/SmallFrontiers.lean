/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Connected

/-!
# Recognising boundary points by small frontiers

In real dimension greater than one, a countable set cannot separate a
normed space. In particular a point of a proper subset with a basis of
ambient neighbourhoods whose frontiers meet the subset countably must
be a boundary point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A set with points in both its interior and its exterior has a
frontier that separates the ambient space. -/
theorem not_isPreconnected_compl_frontier {U : Set X} (hi : (interior U).Nonempty)
    (he : closure U ≠ univ) : ¬ IsPreconnected (frontier U)ᶜ := by
  obtain ⟨x, hx⟩ := hi
  obtain ⟨y, hy⟩ := (ne_univ_iff_exists_notMem _).mp he
  intro h
  have hsub : (frontier U)ᶜ ⊆ interior U := by
    apply h.subset_of_closure_inter_subset isOpen_interior ⟨x, fun hf ↦ hf.2 hx, hx⟩
    exact fun _ hz ↦ Classical.byContradiction fun hn ↦ hz.2 ⟨closure_mono interior_subset hz.1, hn⟩
  exact hy (subset_closure (interior_subset (hsub (show y ∈ (frontier U)ᶜ from
    fun hf ↦ hy hf.1))))

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {U K : Set E} {x : E}

/-- A separating frontier in real dimension greater than one is uncountable. -/
theorem not_countable_frontier (hr : 1 < Module.rank ℝ E) (hi : (interior U).Nonempty)
    (he : closure U ≠ univ) : ¬ (frontier U).Countable :=
  fun h ↦ not_isPreconnected_compl_frontier hi he
    (h.isConnected_compl_of_one_lt_rank hr).isPreconnected

/-- Small neighbourhoods with countable intersections of their frontiers
with the set detect points on its boundary. -/
theorem mem_frontier_of_countable_inter_frontier (hr : 1 < Module.rank ℝ E)
    (hk : K ≠ univ) (hx : x ∈ K)
    (h : ∀ V ∈ 𝓝 x, ∃ U ∈ 𝓝 x, closure U ⊆ V ∧ (K ∩ frontier U).Countable) :
    x ∈ frontier K := by
  refine ⟨subset_closure hx, fun hi ↦ ?_⟩
  obtain ⟨U, hu, hsub, hcount⟩ := h K (mem_interior_iff_mem_nhds.mp hi)
  refine not_countable_frontier (U := U) hr ⟨x, mem_interior_iff_mem_nhds.mpr hu⟩ ?_
    (Set.Countable.mono (show frontier U ⊆ K ∩ frontier U from fun _ hf ↦ ⟨hsub hf.1, hf⟩) hcount)
  exact fun e ↦ hk (eq_univ_of_univ_subset (e.ge.trans hsub))

end TopologyByExample
