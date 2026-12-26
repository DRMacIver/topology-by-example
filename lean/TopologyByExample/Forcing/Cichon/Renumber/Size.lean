/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.LevyResult
public import TopologyByExample.Forcing.Cichon.Renumber.Countable
public import TopologyByExample.Forcing.Cichon.Reflection.Ordered
import TopologyByExample.Forcing.Layer025

/-!
# The size of the collapse to a successor

For an infinite cardinal μ, the bounded partial maps on μ⁺ have graphs
of size at most μ. If the size bound θ for the target satisfies θ > μ
and θ raised to μ is θ, the entire forcing injects into θ in the ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.Levy

universe u

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A θ μ : ZFSet.{u}}

theorem size_successor (hm : μ ∈ M) (hu : IsCardinalIn M μ) (hw : omega ⊆ μ)
    (ht : θ ∈ M) (hc : IsCardinalIn M θ) (hl : μ ∈ θ)
    (hp : HasInjectionIn M (funsIn M μ θ) θ) (ha : A ∈ M) (hi : HasInjectionIn M A θ) :
    HasInjectionIn M (conditions M (cardSuccIn M μ) A) θ := by
  have hk := cardSuccIn_mem hm
  have hω : omega ⊆ θ := fun _ h => hc.1.isTransitive _ hl (hw h)
  have hj := hasInjectionIn_of_subset hk (successor_subset hm hc hl)
  refine family_size_at hm hu hw ht hc hω hp (conditions_mem hk ha) (prod_mem hk ha)
    (hasInjectionIn_prod_of_bounds ht hc hω hk ha hj hi)
    (fun _ he => ((mem_conditions hk ha).mp he).2.1) (fun p he => ?_)
  obtain ⟨hpm, hs, hf, β, hb, hd⟩ := (mem_conditions hk ha).mp he
  have hdom : dom p ⊆ β := by
    intro i hi
    obtain ⟨a, ha⟩ := mem_dom.mp hi
    obtain ⟨hi', ha'⟩ := pair_mem_prod.mp (hs ha)
    exact hd _ hi' _ ha' ha
  exact hasInjectionIn_trans hpm (dom_mem hpm) hm (graph_injection hpm hf)
    (hasInjectionIn_trans (dom_mem hpm) (trans hk hb) hm
      (hasInjectionIn_of_subset (dom_mem hpm) hdom) (hasInjectionIn_of_mem_cardSuccIn hm hb))

end TopologyByExample.Forcing.Reflection.Levy
