/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle004
public import TopologyByExample.Theorems.CompactlyAnalyticGroupable
import TopologyByExample.Theorems.CompactlyAnalyticMeasure

/-!
# The tower of free ultrafilters is not K-analytic

Its compact sets are finite, but it has a continuous real-valued map whose image contains an
interval.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set MeasureTheory

namespace TopologyByExample.UltrafilterLevels

/-- The tower of free ultrafilters is not K-analytic. -/
theorem not_compactlyAnalytic : ¬CompactlyAnalytic Space := by
  intro h
  obtain ⟨f, hf, hr⟩ := interval
  have h₀ := measure_mono_null hr
    (h.volume_range_eq_zero (fun C hC ↦ (anticompact.finite_of_isCompact C hC).countable) hf)
  norm_num at h₀

end TopologyByExample.UltrafilterLevels
