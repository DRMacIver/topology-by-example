/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceStandard
public import TopologyByExample.Spaces.MooreTraceIntegers

/-!
# Compact remainders of the integers

A nonempty compact Hausdorff space of weight at most ℵ₁ occurs as the
remainder of a compact Hausdorff space with a countably infinite dense
discrete subspace. The two compact spaces have the same infinite weight.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace Topology Cardinals Data.Space

theorem remainder {X : Type} [TopologicalSpace X] [Nonempty X] [CompactSpace X] [T2Space X]
    (h : weight X ≤ ℵ₁) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y), CompactSpace Y ∧ T2Space Y ∧
      weight Y = weight X ∧ IsClosedEmbedding e ∧
      (range e)ᶜ.Countable ∧ (range e)ᶜ.Infinite ∧ Dense (range e)ᶜ ∧ IsDiscrete (range e)ᶜ := by
  let M := standard h
  refine ⟨M.Space, inferInstance, old, standard_compact h, inferInstance,
    M.weight, M.embedding, ?_⟩
  rw [M.complement]
  exact ⟨countable_range _, infinite_range_of_injective (fun _ _ he ↦ added.inj he),
    M.integers_dense, M.discrete⟩

end TopologyByExample.MooreTraces
