/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinSelection
public import Mathlib.Data.Nat.Pairing

/-!
# Common projected limits of closed sets

Repetition of the terms of a sequence of closed sets turns a
selection into a point of their intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins.Data

open Set Filter Topology TwinPatches

variable (D : Data)

theorem common (h : D.Selective) {F : ℕ → Set D.Space}
    (hf : ∀ n, IsClosed (F n)) (he : ⋂ n, F n = ∅) :
    (⋂ n, closure (D.code '' F n)).Countable := by
  by_contra hn
  have hu : ¬(⋂ n : ℕ, closure (D.code '' F n.unpair.1)).Countable := by
    exact fun hc ↦ hn (hc.mono (subset_iInter fun n : ℕ ↦ iInter_subset _ n.unpair.1))
  obtain ⟨u, hm, z, hz, -⟩ := h _ hu
  have hh : z ∈ ⋂ n, F n := by
    refine mem_iInter.mpr fun m ↦ ?_
    have ht : StrictMono (Nat.pair m) := fun _ _ hi ↦ Nat.pair_lt_pair_right m hi
    refine (hf m).mem_of_tendsto (hz.comp ht.tendsto_atTop) (Eventually.of_forall fun n ↦ ?_)
    simpa only [Nat.unpair_pair, Function.comp_apply] using hm (Nat.pair m n)
  exact notMem_empty z (he ▸ hh)

theorem overlap (h : D.Selective) {F G : Set D.Space} (hf : IsClosed F)
    (hg : IsClosed G) (hd : Disjoint F G) :
    (D.code '' F ∩ D.code '' G).Countable := by
  let A := fun n : ℕ ↦ if n = 0 then F else G
  have hc (n : ℕ) : IsClosed (A n) := by unfold A; split <;> assumption
  have he : ⋂ n, A n = ∅ := eq_empty_of_forall_notMem fun _ hx ↦
    disjoint_left.mp hd (mem_iInter.mp hx 0) (mem_iInter.mp hx 1)
  refine (D.common h hc he).mono (subset_iInter fun n x hx ↦ subset_closure ?_)
  by_cases hh : n = 0
  · exact (show A n = F from ite_eq_left hh).symm ▸ hx.1
  exact (show A n = G from ite_eq_right hh).symm ▸ hx.2

end TopologyByExample.IsolatedTwins.Data
