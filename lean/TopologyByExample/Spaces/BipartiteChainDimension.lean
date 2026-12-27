/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BipartiteChain
public import TopologyByExample.Theorems.ArtinianProductDimension
import Mathlib.Tactic.TypeStar

/-!
# Unbounded dimension in a chain of bipartite orders

The closed points below each maximal point force unbounded multiplicities
in shrinkings of finite open covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BipartiteChain

open Space

/-- The closure of a maximal point contains arbitrarily many closed points
as the block index grows. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace Space := by
  rintro ⟨n, hn⟩
  have h := hn.closed_bound (high n) (fun i ↦ {low n i}) (closed_low n)
    (fun i j hij ↦ disjoint_singleton.mpr (fun h ↦ hij (by simpa using h)))
    (fun i ↦ ⟨low n i, rfl, Topology.IsUpperSet.specializes_iff_le.mpr (Or.inr (Or.inl rfl))⟩)
  rw [Fintype.card_fin] at h
  omega

end TopologyByExample.BipartiteChain
