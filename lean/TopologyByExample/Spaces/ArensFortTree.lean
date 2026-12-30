/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchRows
public import TopologyByExample.Theorems.DeltaPytkeev
import Mathlib.Data.Nat.Pairing

/-!
# Infinite subsets witnessing closure at a branch tip

At each external closure point, countably many tails of intersections
with single rows witness the Pytkeev property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.BranchRows

open Space

instance : PytkeevSpace Space where
  out T z hz hn := by
    cases z with
    | dot a =>
      obtain ⟨b, hb, hb'⟩ := mem_closure_iff.mp hz _ (isOpen_dot a) rfl
      exact (hn ((mem_singleton_iff.mp hb) ▸ hb')).elim
    | tip x =>
      choose m hge hinf using (tip_mem_closure_iff hn).mp hz
      let B (i j : ℕ) := row x (m i) '' (hits x T (m i) \ Iio j)
      have good (i j : ℕ) : B i j ⊆ T ∧ (B i j).Infinite := by
        refine ⟨image_subset_iff.mpr (fun _ hk ↦ hk.1), ?_⟩
        exact (infinite_image_iff (row_injective x _).injOn).mpr
          ((hinf i).sdiff (finite_Iio _))
      refine ⟨fun k ↦ B (Nat.unpair k).1 (Nat.unpair k).2, fun _ ↦ good _ _, ?_⟩
      intro U ho hu
      obtain ⟨i, hi⟩ := eventually_atTop.mp ((isOpen_iff _).mp ho x hu)
      obtain ⟨j, hj⟩ := eventually_atTop.mp (hi _ (hge i))
      refine ⟨Nat.pair i j, ?_⟩
      simp only [Nat.unpair_pair]
      exact image_subset_iff.mpr fun k hk ↦ hj _ (le_of_not_gt hk.2)

end TopologyByExample.BranchRows
