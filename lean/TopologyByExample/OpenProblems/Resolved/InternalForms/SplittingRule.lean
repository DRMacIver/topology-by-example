/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SplittingRules
import all TopologyByExample.OpenProblems.Conditional.EfimovSplittingAleph

/-!
# The principle `SL` from a small splitting number

If the splitting number is smaller than the continuum and smaller than `ℵ_ω`, it is one of the
cardinals `ℵ_n`, and each of these has a cofinal set of countable subsets of the same size. Hence
the principle `SL` holds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open Cardinal CardinalCharacteristics

/-- The inequalities `𝔰 < 𝔠` and `𝔰 < ℵ_ω` imply the principle `SL`. -/
theorem SL_of_splittingNumber_lt (hc : splittingNumber < 𝔠)
    (h : splittingNumber < ℵ_ Ordinal.omega0) : SL := by
  obtain ⟨n, hn⟩ : ∃ n : ℕ, splittingNumber = ℵ_ n := by
    obtain ⟨o, ho⟩ := mem_range_aleph_iff.mpr
      (aleph0_lt_aleph_one.le.trans aleph_one_le_splittingNumber)
    rw [← ho, aleph_lt_aleph] at h
    obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp h
    exact ⟨n, ho.symm⟩
  exact ⟨_, le_rfl, hc, hn ▸ EfimovSplitting.cofinalCountable_aleph n⟩

end TopologyByExample.UniversePrinciple
