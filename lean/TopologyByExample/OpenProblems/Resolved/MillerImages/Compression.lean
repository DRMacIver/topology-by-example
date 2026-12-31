/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerUltrafilters

/-!
# Compressing ultrafilters in the Miller model

The common partition from grouping and reaping gives a small family that refines
all members of a given free ultrafilter after enlarging sets to unions of intervals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.MillerUltrafilters

public section

open SelectionPrinciples

/-- For a fixed free ultrafilter there are common cuts and a family of at most ℵ₁
infinite sets such that every member of the ultrafilter meets all the intervals
met by some set in the family. -/
theorem exists_compression (hr : MillerReaping) (hg : MillerGrouping)
    {U : Ultrafilter ℕ} (hU : (U : Filter ℕ) ≤ cofinite) :
    ∃ c : Set ℕ, c.Infinite ∧ ∃ B : Set (Set ℕ), #B ≤ ℵ₁ ∧ (∀ b ∈ B, b.Infinite) ∧
      ∀ A ∈ U, ∃ b ∈ B, b ⊆ {n | ∃ m ∈ A, Near c m n} := by
  obtain ⟨B, hB, hi, hr'⟩ := hr
  obtain ⟨c, hc, h⟩ := exists_common hg hU hB hi
  refine ⟨c, hc, B, hB, hi, fun A hA ↦ ?_⟩
  obtain ⟨b, hb, hcase⟩ := hr' {n | ∃ m ∈ A, Near c m n}
  refine ⟨b, hb, hcase.resolve_right fun hd ↦ ?_⟩
  obtain ⟨D, hD, hmeet⟩ := h b hb
  obtain ⟨m, hm, hm'⟩ := U.nonempty_of_mem (inter_mem hA hD)
  obtain ⟨n, hn, hmn⟩ := hmeet m hm'
  exact disjoint_left.mp hd hn ⟨m, hm, hmn⟩

end

end TopologyByExample.OpenProblems.Resolved.MillerUltrafilters
