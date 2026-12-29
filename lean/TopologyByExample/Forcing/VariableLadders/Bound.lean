/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.ChainCondition
public import TopologyByExample.Forcing.Cardinals.SmallSets
import TopologyByExample.Forcing.Cardinals.Regular

/-!
# Bounding the strips of a small set of conditions

The union of ℵ₁ countable sets of entries mentions fewer than ℵ₂
coordinates. There is no compatibility requirement for this bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

namespace Edges

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {B b a H p : ZFSet.{u}}

theorem Legal.within (hp : D.Legal V B b p) (hs : strips p ⊆ a) : D.Legal V B a p := by
  refine ⟨hp.mem, ?_, hp.count, hp.fn, fun c _ _ he ↦ hp.obeys_all c he⟩
  intro z hz
  obtain ⟨u, hu, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hp.sub hz)
  obtain ⟨_, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
  exact mem_entries.mpr ⟨⟨hs (mem_strips.mpr ⟨y, k, hz⟩), hy⟩, hk⟩

theorem bounded (hH : H ∈ V) (hs : SmallIn V H)
    (hl : ∀ p ∈ H, D.Legal V B (aleph2In V) p) :
    ∃ a ∈ aleph2In V, ∀ p ∈ H, D.Legal V B a p := by
  have hU := sUnion_mem hH
  have hm := strips_mem hU
  have hn := hasInjectionIn_sUnion_of_aleph1 hH hs
    fun _ hp ↦ smallIn_of_isCountableIn (trans hH hp) (hl _ hp).count
  have hi := hasInjectionIn_trans hm (dom_mem hU) aleph1In_mem
    (hasInjectionIn_domain (dom_mem hU))
    (hasInjectionIn_trans (dom_mem hU) hU aleph1In_mem (hasInjectionIn_domain hU) hn)
  have ht : strips (ZFSet.sUnion H) ⊆ aleph2In V := by
    intro c hc
    obtain ⟨_, _, hu⟩ := mem_strips.mp hc
    obtain ⟨_, hp, hx⟩ := ZFSet.mem_sUnion.mp hu
    exact ((hl _ hp).mark hx).1
  obtain ⟨a, ha, hsub⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hm ht hi
  refine ⟨a, ha, fun p hp ↦ (hl _ hp).within (fun c hc ↦ hsub ?_)⟩
  obtain ⟨y, k, hm⟩ := mem_strips.mp hc
  exact mem_strips.mpr ⟨y, k, ZFSet.mem_sUnion.mpr ⟨p, hp, hm⟩⟩

end Edges

end TopologyByExample.Forcing.VariableLadders
