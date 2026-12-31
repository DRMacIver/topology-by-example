/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.ExchangePairs
import Mathlib.Order.Filter.Curry

/-!
# Three-arm cycles approaching the identity

An order-three permutation of the moving arms approaches
the identity when the indices are taken in order. Its square
moves the first tip to the end of the fixed branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- The compact-open topology on the homeomorphism group of the hedgehog. -/
local instance cyclesTopology : TopologicalSpace (Space ≃ₜ Space) :=
  compactOpenHomeoTopology Space

namespace Exchanges

/-- Cycle the source, intermediate and target arms in this order. -/
def cycle (j : Indices) := (second j).trans (first j)

theorem distinct : ∀ᶠ j in F,
    source j ≠ via j ∧ source j ≠ target j ∧ via j ≠ target j := by
  simp only [F, eventually_curry_iff]
  refine Eventually.of_forall fun i ↦ ?_
  filter_upwards [eventually_gt_atTop 1] with k hk
  filter_upwards [eventually_gt_atTop k] with n hn
  exact ⟨fun he ↦ hk.ne (by simpa [source, via] using congrArg List.length he),
    fun he ↦ (hk.trans hn).ne (by simpa [source, target] using congrArg List.length he),
    fun he ↦ hn.ne (by simpa [via, target] using congrArg List.length he)⟩

theorem cycle_limit : Tendsto cycle F (𝓝 (Homeomorph.refl Space)) := by
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hk U hu hs
  have h : K ⊆ U := fun _ hx ↦ hs hx
  filter_upwards [distinct, transfer_tips source_leaves via_tips K U hk hu h,
    to_target K U hk hu h, transfer_tips target_leaves source_tips K U hk hu h] with j hd ha hb hc
  intro x hx
  change cycle j x ∈ U
  obtain ⟨u, t, rfl⟩ := exists_arm x
  rw [cycle, Homeomorph.trans_apply, first, second, exchange_arm, exchange_arm]
  by_cases he : u = source j
  · subst u
    rw [Equiv.swap_apply_of_ne_of_ne hd.1 hd.2.1, Equiv.swap_apply_left]
    exact ha t hx
  by_cases he' : u = via j
  · subst u
    rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hd.2.1.symm hd.2.2.symm]
    exact hb t hx
  by_cases he'' : u = target j
  · subst u
    rw [Equiv.swap_apply_right, Equiv.swap_apply_right]
    exact hc t hx
  rw [Equiv.swap_apply_of_ne_of_ne he' he'', Equiv.swap_apply_of_ne_of_ne he he']
  exact h hx

theorem twice :
    ∀ᶠ j in F, cycle j (cycle j (tip (source j))) = tip (target j) := by
  filter_upwards [distinct] with j hd
  simp only [cycle, first, second, Homeomorph.trans_apply, tip, exchange_arm]
  rw [Equiv.swap_apply_of_ne_of_ne hd.1 hd.2.1, Equiv.swap_apply_left,
    Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hd.2.1.symm hd.2.2.symm]

end Exchanges

end TopologyByExample.BranchHedgehog
