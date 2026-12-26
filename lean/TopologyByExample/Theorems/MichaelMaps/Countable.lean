/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.FiniteTests

/-!
# Compact lifts for countable compact subsets

A finite search gives a clopen horizontal row at every positive isolated
height. Put the remaining points at height zero and keep the limit height
above the entire plane. The resulting graph is closed over the chosen set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

open scoped OnePoint

/-- Closed rows from a list of finite search bounds. -/
def selected (h : ℕ → ℕ) : ℕ → Set Bits
  | 0 => (⋃ i, hit i (h i))ᶜ
  | i + 1 => hit i (h i)

theorem selected_closed (h : ℕ → ℕ) : IsClosed (region (selected h)) := by
  apply region_closed
  intro n
  cases n
  · exact (isOpen_iUnion fun i ↦ (hit_clopen i (h i)).isOpen).isClosed_compl
  · exact (hit_clopen _ _).isClosed

theorem selected_nonempty (h : ℕ → ℕ) (x : Bits) :
    ∃ z, (x, z) ∈ region (selected h) := by
  by_cases hx : x ∈ ⋃ i, hit i (h i)
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact ⟨((i + 1 : ℕ) : Height), at_height.mpr ⟨(hit_iff.mp hi).2.1, hi⟩⟩
  · exact ⟨((0 : ℕ) : Height), at_height.mpr ⟨bounded_zero x, hx⟩⟩

theorem selected_allowed {K : Set Bits} {h : ℕ → ℕ}
    (hh : K ∩ (plane ∩ frequent) ⊆ ⋃ i, hit i (h i)) :
    Prod.fst ⁻¹' K ∩ region (selected h) ⊆ exampleGraph := by
  rintro p ⟨hp, hx, hn⟩
  refine ⟨hx, fun n he ↦ ?_⟩
  cases n with
  | zero => exact fun ha ↦ hn 0 he (hh ⟨hp, ha⟩)
  | succ i => exact hit_subset (hn (i + 1) he)

/-- The projection of the graph is countable-compact-covering. -/
theorem countable_lifts : CountableLifts exampleGraph := by
  intro K hk hc
  obtain ⟨h, hh⟩ := exists_windows hc
  refine ⟨_, ((hk.isClosed.preimage continuous_fst).inter (selected_closed h)).isCompact,
    selected_allowed hh, Set.Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact hp.1
  · intro x hx
    obtain ⟨z, hz⟩ := selected_nonempty h x
    exact ⟨(x, z), ⟨hx, hz⟩, rfl⟩

end TopologyByExample.MichaelMaps
