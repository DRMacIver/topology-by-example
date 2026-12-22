/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Sequences

/-!
# Intervals in compact first countable lines

Approaching the two endpoints of the closure by sequences gives a countable
cover of the interval by compact intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.WindowCone

variable {L : Type} [LinearOrder L] [TopologicalSpace L] [OrderTopology L]
  [CompactSpace L] [FirstCountableTopology L] {U : Set L}

private theorem cofinal (hne : U.Nonempty) :
    ∃ a : ℕ → L, (∀ n, a n ∈ U) ∧ ∀ x ∈ U, ∃ n, x ≤ a n := by
  obtain ⟨b, hb, hmax⟩ := isClosed_closure.isCompact.exists_isGreatest
    (hne.mono subset_closure)
  by_cases hu : b ∈ U
  · exact ⟨fun _ ↦ b, fun _ ↦ hu, fun _ h ↦ ⟨0, hmax (subset_closure h)⟩⟩
  obtain ⟨a, ha, ht⟩ := mem_closure_iff_seq_limit.mp hb
  refine ⟨a, ha, fun x hx ↦ ?_⟩
  have hxb : x < b := (hmax (subset_closure hx)).lt_of_ne fun he ↦ hu (he ▸ hx)
  exact ((ht.eventually (lt_mem_nhds hxb)).mono fun _ h ↦ le_of_lt h).exists

/-- Every order-convex set in a compact first countable line is σ-compact. -/
theorem sigmaCompact_interval (hc : U.OrdConnected) : IsSigmaCompact U := by
  rcases U.eq_empty_or_nonempty with rfl | hne
  · exact isSigmaCompact_empty
  obtain ⟨b, hb, hu⟩ := cofinal hne
  let : CompactSpace Lᵒᵈ := inferInstanceAs (CompactSpace L)
  let : FirstCountableTopology Lᵒᵈ := inferInstanceAs (FirstCountableTopology L)
  obtain ⟨a, ha, hl⟩ := cofinal (L := Lᵒᵈ) (U := U) hne
  let K (p : ℕ × ℕ) : Set L := Icc (OrderDual.ofDual (a p.1)) (b p.2)
  have he : (⋃ p, K p) = U := by
    refine (iUnion_subset (s := K) fun p ↦ hc.out (ha p.1) (hb p.2)).antisymm fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := hl x hx
    obtain ⟨j, hj⟩ := hu x hx
    exact mem_iUnion.mpr ⟨(i, j), hi, hj⟩
  exact he ▸ isSigmaCompact_iUnion_of_isCompact K (fun _ ↦ isClosed_Icc.isCompact)

end TopologyByExample.WindowCone
