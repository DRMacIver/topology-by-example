/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphOrdered
public import TopologyByExample.Spaces.MooreGraphLocalCompact

/-!
# The graph of sums on the natural numbers

The level of each edge is the sum of the labels at its endpoints.
All stars are compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Sums

open Set Data.Space

/-- The common endpoint level is the sum. -/
def graph : Data ℕ := ordered (· + ·)

theorem compact_star (x k : ℕ) : IsCompact (graph.star x k) := by
  apply (graph.compact_star_iff x k).mpr
  intro n
  have h := finite_Iio n
  refine (h.prod (h.prod (h.prod h))).of_injOn ?_ graph.code_injective.injOn
  rintro (y | e) ⟨hp, hn⟩
  · exact (hn (Data.vertex_mem_star.mpr (Data.vertex_mem_star.mp hp))).elim
  obtain ⟨_, hl, hr⟩ := ordered_edge (· + ·) e
  have hs : e.left + e.right < n := by
    by_contra! h
    apply hn
    rcases Data.edge_mem_star.mp hp with ⟨hx, _⟩ | ⟨hx, _⟩
    · exact Data.edge_mem_star.mpr (.inl ⟨hx, h.trans_eq hl.symm⟩)
    exact Data.edge_mem_star.mpr (.inr ⟨hx, h.trans_eq hr.symm⟩)
  exact ⟨(Nat.le_add_right _ _).trans_lt hs, (Nat.le_add_left _ _).trans_lt hs,
    hl.trans_lt hs, hr.trans_lt hs⟩

theorem finiteLayers : graph.FiniteLayers := fun x ↦
  ⟨0, (graph.compact_star_iff x 0).mp (compact_star x 0)⟩

end TopologyByExample.MooreGraphs.Sums
