/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.LemniscateBounds
import Mathlib.Topology.Algebra.Polynomial

/-!
# Leading coefficient bounds on decreasing intersections

A sequence of compact neighbourhoods controlling monic lemniscates
gives a sharp lower bound for each polynomial on the limiting set.
Only one compact stage is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Polynomial Set

namespace TopologyByExample

/-- If each member of a closed decreasing sequence, compact
at the first stage, contains a monic unit lemniscate, then the
intersection controls the leading coefficient of every polynomial. -/
theorem exists_norm_leadingCoeff_le_of_iInter {K : ℕ → Set ℂ} (hk : IsCompact (K 0))
    (hc : ∀ n, IsClosed (K n)) (hs : ∀ n, K (n + 1) ⊆ K n)
    (hf : ∀ n, ∃ F : ℂ[X], F.Monic ∧ F.natDegree ≠ 0 ∧
      ∀ z, ‖F.eval z‖ = 1 → z ∈ K n)
    (P : ℂ[X]) : ∃ z ∈ ⋂ n, K n, ‖P.leadingCoeff‖ ≤ ‖P.eval z‖ := by
  let S := {z : ℂ | ‖P.leadingCoeff‖ ≤ ‖P.eval z‖}
  have hS : IsClosed S := isClosed_le continuous_const P.continuous.norm
  have hn (n : ℕ) : (K n ∩ S).Nonempty := by
    obtain ⟨F, hm, hd, he⟩ := hf n
    by_cases hp : P = 0
    · obtain ⟨z, hz, -⟩ := exists_one_le_norm_eval_of_monic hm hd monic_one
      exact ⟨z, he z hz, by simp [S, hp]⟩
    obtain ⟨z, hz, h⟩ := exists_leadingCoeff_le_norm_eval hm hd hp
    exact ⟨z, he z hz, h⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ K n ∩ S) (fun n ↦ inter_subset_inter (hs n) Subset.rfl)
    hn (hk.inter_right hS) (fun n ↦ (hc n).inter hS)
  exact ⟨z, mem_iInter.mpr fun n ↦ (mem_iInter.mp hz n).1, (mem_iInter.mp hz 0).2⟩

end TopologyByExample
