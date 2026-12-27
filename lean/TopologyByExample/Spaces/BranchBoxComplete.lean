/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxBasis
public import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Completeness and a countable collection of tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

variable {A : Set Branch}

/-- Every Cauchy filter on the alphabet concentrates on one level, then on
one letter at that level. -/
instance : CompleteSpace (Letter A) where
  complete := by
    intro f hf
    obtain ⟨hne, h⟩ := cauchy_iff.mp hf
    obtain ⟨s, hs, he⟩ := h _ (Letter.basic 0 (F := ∅) finite_empty)
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hs
    obtain ⟨t, ht, hg⟩ := h _ (Letter.basic (x.level + 1) (F := ∅) finite_empty)
    obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem hs ht)
    have hl : z.level = x.level := (he (show (z, x) ∈ s ×ˢ s from ⟨hz, hx⟩)).1
    refine ⟨z, ?_⟩
    rw [nhds_discrete, le_pure_iff]
    refine mem_of_superset ht fun y hy ↦ ?_
    have hd := hg (show (z, y) ∈ t ×ˢ t from ⟨hz', hy⟩)
    exact (hd.2.1 (show z.level < x.level + 1 by omega)).symm

/-- The pairs of a bound and a finite collection of branches index a base. -/
theorem Letter.hasBasis (A : Set Branch) :
    (uniformity (Letter A)).HasBasis (fun _ : ℕ × Finset A ↦ True)
      (fun p ↦ Letter.pairSet p.1 p.2) := by
  refine Filter.hasBasis_iff.mpr fun t ↦ ⟨fun ht ↦ ?_, ?_⟩
  · obtain ⟨N, F, hf, he⟩ := Letter.mem_iff.mp ht
    exact ⟨(N, hf.toFinset), trivial, by simpa using he⟩
  rintro ⟨⟨N, F⟩, _, he⟩
  exact Letter.mem_iff.mpr ⟨N, F, F.finite_toSet, he⟩

/-- With countably many tests, the complete uniformity of the power
has a countable base. -/
theorem complete (h : A.Countable) : IsCompletelyMetrizableSpace (Space A) := by
  have := h.to_subtype
  have := (UniformFun.hasBasis_uniformity_of_basis ℕ (Letter A)
    (Letter.hasBasis A)).isCountablyGenerated
  infer_instance

end TopologyByExample.BranchBox
