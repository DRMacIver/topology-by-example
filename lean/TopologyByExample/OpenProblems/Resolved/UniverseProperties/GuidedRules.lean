/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.Theorems.FanGuessing.Guided
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FanGuessingRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.FanGuessing.GuidedCapture
import TopologyByExample.Theorems.FanGuessing.Splitting

/-!
# Topological consequences of prediction along paths

The capturing principle follows from prediction with finite initial errors. Its compactum
simultaneously witnesses the failures of A and B.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty Capturing.Guided OpenProblems.FanGuessing

/-- Under prediction along paths a compact Hausdorff space can have countable tightness
and fail to be sequential. -/
theorem GF_imp_not_A (h : Principle) : ¬A := fun hA ↦
  A_iff_catalogue.mp hA (op1340_of_capturing h.capturingPrinciple)

/-- Under prediction along paths a completely normal compact Hausdorff space can fail
to be sequentially compact. -/
theorem GF_imp_not_B (h : Principle) : ¬B := fun hB ↦
  B_iff_catalogue.mp hB (op1343_of_capturing h.capturingPrinciple)

/-- Prediction along paths gives a splitting family of size ℵ₁. -/
theorem GF_imp_D (h : Principle) : D := D_iff.mpr h.capturingPrinciple.splittingNumber_eq

end TopologyByExample.UniverseRules
