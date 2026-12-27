/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Banach.Asplund.Binary
public import TopologyByExample.Theorems.Banach.Asplund.Cantor

/-!
# The Asplund property of continuous function spaces forces scatteredness

If a compact Hausdorff space fails to be scattered, point evaluations
realize every finite binary pattern on a sequence in the unit ball
of its continuous function space. This contradicts the Asplund property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Banach

/-- If C(K) is Asplund then K is scattered. -/
theorem IsAsplund.scatteredSpace {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (h : IsAsplund C(K, ℝ)) : ScatteredSpace K := by
  constructor
  intro s hs
  by_contra hn
  obtain ⟨f, hf, hpat⟩ := exists_binary_coordinates (Set.ne_empty_iff_nonempty.mp hn) hs
  refine not_isAsplund_of_binary_interpolation f hf 1 ?_ h
  intro a ha F
  obtain ⟨n, hn⟩ := F.exists_nat_subset_range
  obtain ⟨x, _, hx⟩ := hpat (fun i ↦ decide (a i = 1)) n
  refine ⟨ContinuousMap.evalCLM ℝ x, ?_, fun i hi ↦ ?_⟩
  · exact ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun g ↦ by
      rw [one_mul]
      exact g.norm_coe_le_norm x
  · change f i x = a i
    rw [hx i (Finset.mem_range.mp (hn hi))]
    rcases ha i with h₀ | h₁
    · simp [h₀]
    · simp [h₁]

end TopologyByExample.Banach
