/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsCuts
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# The PFA theorem on compact subspaces of pointwise function spaces

Arhangel'skii, Topological Function Spaces, Theorem IV.11.14.
Here we deduce the result by Dow–Juhász selection and the cube obstruction.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SelectCp

open TkachukCpOpenProblems

/-- Evaluation at a point is continuous. -/
theorem eval {X : Type} [TopologicalSpace X] (x : X) :
    Continuous fun f : CpSpace X ↦ f.val x := by
  unfold CpSpace
  exact (continuous_apply x).comp continuous_subtypeVal

/-- Under PFA compact subspaces over any Lindelöf domain are countably tight. -/
theorem op0156 : SetTheory.PFA →
    CpTheoryAndFunctionSpaces.CompactSubspaceOfCpLindelofCountableTightness := by
  intro h X _ _ _ K hk
  have : T2Space (CpSpace X) := by unfold CpSpace; infer_instance
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact tight h (fun z : K ↦ z.val.val) (fun z ↦ z.val.prop)
    (fun x ↦ (eval x).comp continuous_subtypeVal)
    (fun _ _ he ↦ Subtype.ext (Subtype.ext he))

/-- The same conclusion holds with the additional ω-stability hypothesis. -/
theorem op1466 : SetTheory.PFA → LindelofOmegaStableCpCompactaCountablyTight :=
  fun h X _ ht hl _ ↦ op0156 h X ht hl

end TopologyByExample.OpenProblems.Resolved.SelectCp
