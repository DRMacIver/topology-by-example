/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# The filter of final segments of a countable linear order is not an ultrafilter

In a countable nonempty linear order without a largest element, some set and its complement both
fail to contain a final segment.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample

/-- In a countable nonempty linear order without a largest element, some set and its complement
both fail to contain a final segment: take the union of the intervals `[v (2 n), v (2 n + 1))`
along a strictly increasing cofinal sequence `v`. -/
theorem not_ultra_atTop {S : Type*} [LinearOrder S] [Countable S] [Nonempty S] [NoMaxOrder S] :
    ∃ B : Set S, B ∉ (atTop : Filter S) ∧ Bᶜ ∉ (atTop : Filter S) := by
  obtain ⟨u, hu⟩ := exists_seq_tendsto (atTop : Filter S)
  obtain ⟨φ, hφ, hv⟩ := strictMono_subseq_of_tendsto_atTop hu
  set v := u ∘ φ
  have hvt : Tendsto v atTop atTop := hu.comp hφ.tendsto_atTop
  set B : Set S := ⋃ n, Ico (v (2 * n)) (v (2 * n + 1))
  have hev (n : ℕ) : v (2 * n) ∈ B := mem_iUnion.2 ⟨n, le_rfl, hv (by omega)⟩
  have hodd (n : ℕ) : v (2 * n + 1) ∉ B := by
    intro h
    obtain ⟨m, h1, h2⟩ := mem_iUnion.1 h
    have h3 : 2 * m ≤ 2 * n + 1 := hv.le_iff_le.1 h1
    have h4 : 2 * n + 1 < 2 * m + 1 := hv.lt_iff_lt.1 h2
    omega
  refine ⟨B, fun hB ↦ ?_, fun hB ↦ ?_⟩
  · obtain ⟨a, ha⟩ := mem_atTop_sets.1 hB
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hvt.eventually (eventually_ge_atTop a))
    exact hodd N (ha _ (hN _ (by omega)))
  · obtain ⟨a, ha⟩ := mem_atTop_sets.1 hB
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hvt.eventually (eventually_ge_atTop a))
    exact ha _ (hN _ (by omega)) (hev N)

end TopologyByExample
