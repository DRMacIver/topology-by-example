/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.CookUniversal
import TopologyByExample.Theorems.RigidHI.Example

/-!
# TBE-OP-2522. Rogers's second question on higher-dimensional HI continua

The example in dimension two is rigid. We transfer the nesting
property and the sharp dimension bounds to their catalogue forms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open PearlTopologyProceedings2

/-- Rogers's Question 2, Oxford 2000. -/
public theorem oxfordRogers2HigherDimRigidHiContinuum :
    OxfordRogers2HigherDimRigidHiContinuum := by
  obtain ⟨X, t, ht, hk, hm, he, hn, hu, hl, hr⟩ := RigidHI.rigid_two
  have hc : IsContinuum X := ⟨ht, hk, he, inferInstance⟩
  exact ⟨X, t, 2, by decide, ⟨hc, hm⟩, (Solutions.hereditarilyIndecomposable_iff_nested hc).mpr hn,
    DimBasic.coveringDimLe_iff.mpr hu, fun h ↦ hl (DimBasic.coveringDimLe_iff.mp h), hr⟩

end TopologyByExample.OpenProblems.Resolved
