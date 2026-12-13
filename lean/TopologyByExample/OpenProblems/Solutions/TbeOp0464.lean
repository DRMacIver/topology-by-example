/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Assembly
public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Evaluation

/-!
# A discrete MAP group whose evaluation image is not dense in its Chu quasi-dual

Poguntke's question appears as Question 3 in Chapter 42 of *Open Problems in Topology II*
(Galindo, Hernández and Wu). The group consists of null-homotopic self-maps of the unit
quaternions, with pointwise multiplication and the discrete topology. The quasi-representation
constructed from moving local modifications of the identity restricts to the identity on the
family of point evaluations. In contrast, the restriction of any group element sends at least
one point to its antipode, and that condition is closed for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Opit2Ch38To55

/-- On the compact family of point evaluations, the patched quasi-representation
recovers the identity of the three-sphere. -/
theorem traceMap_patch : traceMap patch = ContinuousMap.id ThreeSphere := by
  ext x : 1
  rw [traceMap_apply, patch_eval (rho x) x quat (rho_apply x), firstRow_quat]
  rfl

/-- **TBE-OP-0464**. Even for discrete maximally almost periodic groups the evaluation
image can fail to be dense in the Chu quasi-dual. -/
theorem not_poguntkeEvaluationDenseInChuQuasiDual :
    ¬ PoguntkeEvaluationDenseInChuQuasiDual := by
  intro h
  exact not_dense_of_trace_id patch traceMap_patch
    (h G inferInstance inferInstance inferInstance isMAP)

end TopologyByExample.OpenProblems.Solutions.TbeOp0464
