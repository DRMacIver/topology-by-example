/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UnstablePoint
import TopologyByExample.Spaces.GateSpace.Counterexample

/-!
# Two metric characterisations of homotopical instability fail

The gate space admits arbitrarily small pushes off its apex, while
an instantaneous push would contradict the crossing obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved

open Gate GateSpace GateRigid
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-- A metrizable space with an unstable point that cannot be avoided for
all positive times disproves the homotopy characterisation. -/
theorem not_kuperbergUnstableHomotopy :
    ¬ KuperbergHomotopicallyUnstableHomotopyCharacterizationMetric := by
  let := metrizableSpaceMetric Model
  intro h
  exact counterexample.2 ((h Model (apex projection)).mp ⟨continuous_id, counterexample.1⟩)

/-- The corresponding retraction characterisation also fails. -/
theorem not_kuperbergUnstableRetraction :
    ¬ KuperbergHomotopicallyUnstableRetractionCharacterizationMetric :=
  mt kuperbergUnstableRetraction_iff_homotopy.mp not_kuperbergUnstableHomotopy

end TopologyByExample.OpenProblems.Resolved
