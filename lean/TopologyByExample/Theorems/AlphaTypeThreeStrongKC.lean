/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeThreeFrechet
public import TopologyByExample.Theorems.AlphaCompactTests
import all TopologyByExample.Theorems.AlphaCompactTests

/-!
# Pointwise countable type in completely normal strongly KC spaces

The strong KC condition supplies T₁ separation. Compact tests therefore
detect closed sets and give Fréchet selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X] [StronglyKCSpace X]

/-- Compact tests are Fréchet–Urysohn under complete normality and strong KC. -/
theorem frechet_of_stronglyKC_type (h : PointwiseCountableType X) : FrechetUrysohnSpace X := by
  have : T1Space X := ⟨fun _ ↦ StronglyKCSpace.out _ isCompact_singleton.isCountablyCompact⟩
  have := h.coherent
  exact frechet_of_pointwise_compact h fun _ hk ↦ frechet_compact_test hk

end TopologyByExample.Alpha
