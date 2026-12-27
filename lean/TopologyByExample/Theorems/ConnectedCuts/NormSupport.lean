/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.NormHull
public import TopologyByExample.Theorems.ConnectedCuts.Restriction

/-!
# Finite supports in the norm hull

Forbidding all the nonzero differences from a given support point leaves
a coset isolating that point. Its zero sum forces the value there to vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

theorem fullHull_finFree : FinFree fullHull := by
  classical
  intro f hf hfin
  funext a
  let D := (fun b : V ↦ b - a) '' (support f \ {a})
  have h0 : (0 : V) ∉ D := by
    rintro ⟨b, ⟨_, hb⟩, he⟩
    exact hb (sub_eq_zero.mp he)
  obtain ⟨W, hd, hw⟩ := mem_fullHull.mp hf D (hfin.sdiff.image _) h0
  have hsum : W.norm f a = f a := by
    rw [Window.norm_apply, Finset.sum_eq_single_of_mem 0
      (W.property.mem_toFinset.mpr W.val.zero_mem)]
    · rw [add_zero]
    · intro w hm hn
      by_contra he
      apply disjoint_left.mp hd (W.property.mem_toFinset.mp hm)
      refine ⟨a + w, ⟨he, ?_⟩, add_sub_cancel_left a w⟩
      exact fun h ↦ hn (add_eq_left.mp h)
  exact hsum.symm.trans (congrFun hw a)

theorem hull_finFree : FinFree hull := fullHull_finFree.restrict

theorem hull_restriction_injective : Set.InjOn restriction (fullHull : Set Full) :=
  fullHull_finFree.injective

end TopologyByExample.ConnectedCuts.Boolean
