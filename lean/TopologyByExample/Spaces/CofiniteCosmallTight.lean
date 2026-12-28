/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteCosmall
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Spaces.CofiniteCosmall

/-!
# Tightness in the space with finite and small complements

Both parts are dense. One is countable, while every countable
subset of the other is closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Function
open Cardinal hiding univ

namespace TopologyByExample.CofiniteCosmall

open Space

/-- The cofinite part is countable and dense. -/
theorem separable : SeparableSpace Space := by
  refine ⟨range core, countable_range _, dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (hu hn).1
  exact ⟨core n, hn, mem_range_self n⟩

/-- Countable tightness fails at any point of the cofinite part. -/
theorem not_countablyTight : ¬ CountablyTightSpace Space := by
  intro ht
  have hd : Dense (range outer) := by
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (hu hn).2
    exact ⟨outer n, hn, mem_range_self n⟩
  obtain ⟨C, hs, hc, hx⟩ := ht.out _ _ (hd (core 0))
  have ho : IsClosed C := by
    refine isOpen_compl_iff.mp fun _ ↦ ⟨mem_of_superset univ_mem ?_, ?_⟩
    · rintro n _ h
      obtain ⟨_, he⟩ := hs h
      cases he
    rw [preimage_compl]
    have hi : Injective outer := fun _ _ ↦ outer.inj
    exact compl_mem_cocardinal_of_card_lt
      (Order.lt_succ_iff.mpr ((hc.preimage hi).le_aleph0.trans aleph0_le_continuum))
  obtain ⟨_, he⟩ := hs (ho.closure_subset hx)
  cases he

end TopologyByExample.CofiniteCosmall
