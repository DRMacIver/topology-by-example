/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.LinearHomeomorphisms

/-!
# TBE-OP-5708: the countable direct sum of real lines is not metrizable

We prove `¬ FrontierMined.PartialMatchRealDirectSumHasMetrizable`: the direct sum `ℝ^(∞)` of
countably many real lines, with the inductive-limit topology, is not first countable at `0`, so
it is not metrizable. Given neighbourhoods `U₀, U₁, …` of `0`, continuity of `t ↦ t eₙ` gives
`tₙ > 0` with `tₙ eₙ ∈ Uₙ`. The box `{x : |x k| < t k for all k}` is open, since its trace on
each finite-dimensional stage is open, and it contains `0`; but it contains no `Uₙ`, since
`tₙ eₙ` lies outside it. So no countable family of neighbourhoods is a base at `0`. The
classical diagonal argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5708

open TopologyByExample TopologyByExample.OpenProblems Filter Topology

/-- The countable direct sum of real lines is not first countable at `0`. -/
theorem not_isCountablyGenerated_nhds_zero : ¬ (𝓝 (0 : RealDirectSum)).IsCountablyGenerated := by
  intro hcg
  obtain ⟨u, hu⟩ := (𝓝 (0 : RealDirectSum)).exists_antitone_basis
  have ht : ∀ n : ℕ, ∃ t : ℝ, 0 < t ∧ t • RealDirectSum.single n 1 ∈ u n := by
    intro n
    have hc : Tendsto (fun t : ℝ ↦ t • RealDirectSum.single n 1) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous (fun t : ℝ ↦ t • RealDirectSum.single n 1) :=
        continuous_id.smul continuous_const
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    obtain ⟨t, ht1, ht2⟩ := ((hc.eventually (hu.mem n)).and self_mem_nhdsWithin).exists
    exact ⟨t, ht2, ht1⟩
  choose t htpos htmem using ht
  have hbox : RealDirectSum.openBox 0 t ∈ 𝓝 (0 : RealDirectSum) :=
    (RealDirectSum.isOpen_openBox 0 t).mem_nhds (RealDirectSum.mem_openBox_self 0 htpos)
  obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.mp hbox
  have := hn (htmem n) n
  simp [RealDirectSum.smul_apply, RealDirectSum.single_apply, RealDirectSum.zero_apply,
    abs_of_pos (htpos n)] at this

/-- TBE-OP-5708 fails: the countable direct sum of real lines is not first countable, hence not
metrizable. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealDirectSumHasMetrizable := by
  intro (_ : TopologicalSpace.MetrizableSpace RealDirectSum)
  exact not_isCountablyGenerated_nhds_zero inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5708
