/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.CofinitePowerArcs
import TopologyByExample.Theorems.CpTargetProducts
import TopologyByExample.Theorems.TinyBundle029
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A locally arc connected prespectral space of uncountable tightness

Take the power of the cofinite real line indexed by the real numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.CofinitePower

open FrontierMined Cardinal

/-- TBE-OP-11465. Compact open boxes give prespectrality and contain arcs
between any two distinct points. Uncountably many coordinates rule out
the Fréchet–Urysohn property. -/
public theorem op11465 : RankedTriple0849 := by
  refine ⟨ℝ → CofiniteTopology ℝ, inferInstance, prespectralSpace_pi_of_compact,
    fun _ ↦ ?_, TopologyByExample.CofinitePower.locallyArcConnected mk_real.ge⟩
  exact PointwiseFunctionSpace.not_countablyTight_power (ι := ℝ) (X := CofiniteTopology ℝ)
    CompactHausdorff.sequential_countablyTight

assert_standard_axioms op11465

end TopologyByExample.OpenProblems.Resolved.CofinitePower
