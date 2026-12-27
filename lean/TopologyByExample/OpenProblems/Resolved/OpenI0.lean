/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.OpenI0.Interpolation

/-!
# Interpolation sets of integers and open subsets of the circle

Identify the characters of the integers with circle points and apply
the local interpolation theorem. Absolute convergence implies the required
bound on all the partial sums of the absolute coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.OpenI0

open TopologyByExample.OpenI0

/-- Every I₀ set of integers is I₀ on every nonempty open part of the circle (TBE-OP-2838). -/
theorem proved : Opit2Ch38To55.GrahamHareKornerEveryI0SetIsI0OfOpen := by
  intro E U h hu hn f hf
  have hr : Raw E := by
    intro g hg ε hε
    obtain ⟨m, c, χ, he⟩ := h g ⟨1, hg⟩ ε hε
    refine ⟨m, c, fun i ↦ (χ i).val 1, fun n ↦ ?_⟩
    have eq (i) : (χ i).val n.val = (χ i).val 1 ^ n.val :=
      integer_character _ (χ i).property _
    simpa only [tuple, Trig.eval, wave, eq] using! (he n).le
  obtain ⟨c, z, hz, hc, he⟩ := hr.interpolate hu hn f hf
  refine ⟨c, z, hz, ⟨∑' i, ‖c i‖, fun m ↦ ?_⟩, fun n ↦ (he n).tendsto_sum_nat⟩
  exact hc.sum_le_tsum _ (fun i _ ↦ norm_nonneg _)

end TopologyByExample.OpenProblems.Solutions.OpenI0
