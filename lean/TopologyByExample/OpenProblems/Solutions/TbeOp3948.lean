/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Solutions.TbeOp3948.Construction

/-!
# A quasigroup whose divisions are separately but not jointly continuous

van Douwen asked (Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas 2003,
Contributed Problems L5(2)) whether there is a quasigroup carrying a topology in which the
multiplication is jointly continuous and the divisions `/` and `\` are separately continuous
but not jointly continuous. The answer is yes: on `G = ℤ^ℕ × V`, with `V` the finitely
supported real sequences under the sup norm, a multiplication twisted by coordinate
contractions is jointly continuous, its right division is jointly continuous, and its left
division is separately but not jointly continuous (see the construction file for details).
The compact case asked for as preferable cannot occur: for a compact Hausdorff quasigroup with
continuous multiplication, both divisions have closed graphs and so are continuous. The printed
"are not jointly continuous" is read here as "not both jointly continuous"; the stronger reading,
that neither division is jointly continuous, is
`TopologyByExample.OpenProblems.Solutions.TbeOp3948.neither_div_jointly_continuous`, for the
product of this quasigroup with its opposite. No published source recording this answer was
found.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3948

open TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-- There is a Hausdorff quasigroup with jointly continuous multiplication and separately
continuous divisions, whose divisions are not both jointly continuous. -/
theorem proved : PearlL05CompactQuasigroupJointMulSeparateDiv :=
  ⟨G, inferInstance, mul, ldiv, rdiv, inferInstance, continuous_mul',
    fun a => ⟨continuous_ldiv_right a, continuous_ldiv_left a⟩,
    fun a => ⟨continuous_rdiv.comp (Continuous.prodMk_right a),
      continuous_rdiv.comp (Continuous.prodMk_left a)⟩,
    fun a b => ⟨mul_rdiv a b, fun _ h => eq_rdiv_of_mul_eq h⟩,
    fun a b => ⟨mul_ldiv a b, fun _ h => eq_ldiv_of_mul_eq h⟩,
    fun h => not_continuous_ldiv h.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3948
