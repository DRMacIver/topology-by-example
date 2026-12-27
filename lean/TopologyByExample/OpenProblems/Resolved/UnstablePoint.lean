/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Theorems.UnstablePoint

/-!
# The homotopy and retraction criteria for homotopical instability

The retraction condition is precisely the positive-time condition on the same map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologyByExample.UnstablePoint
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Resolved

/-- Kuperberg's two criteria for points of arbitrary metric spaces are equivalent. -/
theorem kuperbergUnstableRetraction_iff_homotopy :
    KuperbergHomotopicallyUnstableRetractionCharacterizationMetric ↔
    KuperbergHomotopicallyUnstableHomotopyCharacterizationMetric :=
  ⟨fun h X _ a ↦ (h X a).trans (instantPush_iff_retraction a).symm,
    fun h X _ a ↦ (h X a).trans (instantPush_iff_retraction a)⟩

end TopologyByExample.OpenProblems.Resolved
