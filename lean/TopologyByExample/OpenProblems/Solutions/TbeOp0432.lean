/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Solutions.TbeOp0688

/-!
# TBE-OP-0432: no Lindelöf `C_p(X)` contains a closed Sorgenfrey line

We prove `disproved : ¬ SorgenfreyLineClosedInLindelofCp`. Under pointwise addition `C_p(X)` is a
Hausdorff topological group, so a closed copy of the Sorgenfrey line in a Lindelöf `C_p(X)` would
contradict `TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf
topological group). No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0432

/-- A closed embedding of the Sorgenfrey line into a Lindelöf `C_p(X)` would be a closed embedding
into a Lindelöf Hausdorff topological group (the additive group of `C_p(X)`). -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ CpTheoryAndFunctionSpaces.SorgenfreyLineClosedInLindelofCp := by
  rintro ⟨X, t, f, -, hL, hf⟩
  let A : AddSubgroup (X → ℝ) :=
    { carrier := {g | Continuous g}
      zero_mem' := continuous_const
      add_mem' := fun hx hy => hx.add hy
      neg_mem' := fun hx => hx.neg }
  let G := Multiplicative A
  have hL' : LindelofSpace G := hL
  have ht : IsTopologicalGroup G :=
    { continuous_mul := (continuous_add : Continuous fun p : A × A => p.1 + p.2)
      continuous_inv := (continuous_neg : Continuous fun x : A => -x) }
  have hT : T2Space G := inferInstanceAs (T2Space A)
  exact noGroup ⟨G, inferInstance, inferInstance, ht, hT, hL', f, hf⟩

/-- No Tychonoff space `X` has a Lindelöf `C_p(X)` containing a closed copy of the Sorgenfrey
line. -/
theorem disproved :
    ¬ CpTheoryAndFunctionSpaces.SorgenfreyLineClosedInLindelofCp :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp0432
