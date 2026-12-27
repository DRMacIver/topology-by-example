/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanAll
public import TopologyByExample.Spaces.TransversalFanWeakCut

/-!
# All countable partial transversals obstruct weak uniformity

The low transversal produced by diagonalisation yields two different
nodes with infinitely many common retained tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set

variable {K : Type} {M : Data K}

theorem IncludesCountable.not_weak [Infinite K] (h : M.IncludesCountable) : ¬ M.HasWeak := by
  intro hw
  obtain ⟨f, hf⟩ := M.pairCuts_of_weak hw
  obtain ⟨n, g, hg, ht, hl⟩ := low_transversal f
  obtain ⟨A, ha, hc, hi⟩ := (infinite_range_of_injective hg).exists_subset_countable_infinite
  obtain ⟨x, hx⟩ := hi.nonempty
  let B := A \ {x}
  have hb : B ⊆ A := sdiff_subset
  let u : M.Node := ⟨n, A, h _ _ (Set.Pairwise.mono ha ht) hc⟩
  let v : M.Node := ⟨n, B, h _ _ (Set.Pairwise.mono (hb.trans ha) ht) (hc.mono hb)⟩
  have hne : u ≠ v := by
    intro he
    have hv : x ∈ v.points := he ▸ (show x ∈ u.points from hx)
    exact hv.2 rfl
  refine (hi.sdiff (finite_singleton x)) ((hf u v hne).subset ?_)
  intro y hy
  exact ⟨⟨hl _ (ha hy.1), hy.1⟩, ⟨hl _ (ha hy.1), hy⟩⟩

end TopologyByExample.TransversalFans.Data
