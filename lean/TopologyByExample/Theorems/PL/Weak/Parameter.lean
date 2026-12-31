/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Basic
public import Mathlib.Topology.CompactOpen

/-!
# Products with a weak realization

The weak topology allows continuity to be checked separately on each
closed simplex. This remains true with a locally compact parameter,
by taking the adjoint into the space of continuous parameter tracks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL.WeakRealization

variable {V T Y : Type*} [TopologicalSpace T] [LocallyCompactSpace T]
  [TopologicalSpace Y] {K : PreAbstractSimplicialComplex V}

/-- A parametrized map on a weak realization is continuous if it is
continuous in both variables over each closed simplex. -/
theorem continuous_param {f : T → WeakRealization K → Y}
    (h : ∀ s ∈ K, Continuous fun p : T × ProductFace K s ↦ f p.1 (faceInclusion K s p.2)) :
    Continuous fun p : T × WeakRealization K ↦ f p.1 p.2 := by
  have ht (x : WeakRealization K) : Continuous fun t ↦ f t x := by
    let a : ProductFace K x.support := ⟨x.coordinates, Finset.Subset.refl _⟩
    exact (h _ x.support_mem).comp (continuous_id.prodMk (continuous_const (y := a)))
  let g : WeakRealization K → C(T, Y) := fun x ↦ ⟨_, ht x⟩
  have hg : Continuous g := by
    refine continuous_iff.mpr fun s hs ↦ ContinuousMap.continuous_of_continuous_uncurry _ ?_
    exact (h s hs).comp continuous_swap
  exact (ContinuousMap.continuous_uncurry_of_continuous ⟨g, hg⟩).comp continuous_swap

end TopologyByExample.PL.WeakRealization
