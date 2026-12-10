/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.TbeOp0688
public import Mathlib.GroupTheory.FreeGroup.Basic

/-!
# TBE-OP-1520: no Lindelöf group topology on `F_a(S)` with `S` closed

We prove `disproved : ¬ FreeGroupSorgenfreyLindelofTopologyClosed`. Mathlib's `FreeGroup` on the
Sorgenfrey line `S` satisfies the universal property of the abstract free group; a Lindelöf
Hausdorff group topology on it in which `S` is closed would contradict `TbeOp0688.disproved`
(the Sorgenfrey line is not a closed subspace of any Lindelöf topological group). The same
argument answers the abelian case (`A_a(S)`) negatively. No published source recording this
answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1520

/-- A Lindelöf Hausdorff group topology on the free group over the Sorgenfrey line in which the
line is closed would give a closed embedding into a Lindelöf Hausdorff topological group. -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ ArhangelskiiTkachenkoGroups2.FreeGroupSorgenfreyLindelofTopologyClosed := by
  intro h
  have hf : ArhangelskiiTkachenkoGroups2.IsAbstractFreeGroup SorgenfreyLine
      (FreeGroup SorgenfreyLine) FreeGroup.of := by
    intro H _ f
    exact ⟨FreeGroup.lift f, fun _ => FreeGroup.lift_apply_of, fun g hg =>
      MonoidHom.ext fun x => FreeGroup.lift_unique g hg⟩
  obtain ⟨t, hG, hT, hL, he⟩ := h _ _ hf
  exact noGroup ⟨FreeGroup SorgenfreyLine, inferInstance, t, hG, hT, hL, FreeGroup.of, he⟩

/-- The abstract free group over the Sorgenfrey line admits no Lindelöf Hausdorff group topology
in which the line is a closed subspace. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.FreeGroupSorgenfreyLindelofTopologyClosed :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp1520
