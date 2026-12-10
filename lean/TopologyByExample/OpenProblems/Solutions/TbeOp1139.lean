/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.TbeOp0688
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.FreeGroup.Basic

/-!
# TBE-OP-1139: no Lindelöf group topology on `A_a(S)` with `S` closed

We prove `disproved : ¬ FreeAbelianGroupSorgenfreyLindelofTopologyClosed`. The abelianization of
the free group on the Sorgenfrey line `S` satisfies the universal property of the abstract free
abelian group; a Lindelöf Hausdorff group topology on it in which `S` is closed would contradict
`TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf topological
group). No published source recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1139

/-- The abelianization of the free group on `X` is an abstract free abelian group on `X`. -/
theorem isAbstractFreeAbelianGroup_abelianization_freeGroup (X : Type) :
    ArhangelskiiTkachenkoGroups2.IsAbstractFreeAbelianGroup X (Group.Abelianization (FreeGroup X))
      (fun x => Group.Abelianization.of (FreeGroup.of x)) := by
  intro H _ f
  refine ⟨Group.Abelianization.lift (FreeGroup.lift f), fun x => by simp, fun g hg => ?_⟩
  refine Group.Abelianization.hom_ext _ _ (FreeGroup.ext_hom _ _ fun x => ?_)
  simp [hg]

/-- A Lindelöf Hausdorff group topology on the free abelian group over the Sorgenfrey line in
which the line is closed would give a closed embedding into a Lindelöf Hausdorff topological
group. -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ ArhangelskiiTkachenkoGroups2.FreeAbelianGroupSorgenfreyLindelofTopologyClosed := by
  intro h
  obtain ⟨t, hG, hT, hL, he⟩ := h _ _ (isAbstractFreeAbelianGroup_abelianization_freeGroup _)
  exact noGroup
    ⟨Group.Abelianization (FreeGroup SorgenfreyLine), inferInstance, t, hG, hT, hL, _, he⟩

/-- The abstract free abelian group over the Sorgenfrey line admits no Lindelöf Hausdorff group
topology in which the line is a closed subspace. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.FreeAbelianGroupSorgenfreyLindelofTopologyClosed :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp1139
