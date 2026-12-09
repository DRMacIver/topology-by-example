/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# Extension from countable subspaces of a pseudocompact space

An infinite Hausdorff space contains a copy of the natural numbers. The unbounded
real-valued function on this copy given by its enumeration cannot extend to a continuous
function on a pseudocompact space. This proves the unbounded-domain catalogue statements
TBE-OP-1900 and TBE-OP-2318. The bounded-domain variants in Tkachuk's original problem
are settled by Mykhaylyuk, *Continuous extension of functions from countable sets* (2017).

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1900

open Set Topology TkachukCpOpenProblems

/-- All real functions on countable subspaces can extend over a pseudocompact
Hausdorff space only if it is finite. -/
theorem proved : PseudocompactCountableContinuousExtenderImpliesFinite := by
  intro X _ hX hPC hExt
  classical
  by_contra hfin
  let : Infinite X := not_finite_iff_infinite.mp hfin
  obtain ⟨u, hu⟩ := exists_topology_isEmbedding_nat X
  let e := hu.toHomeomorph
  let f : CpSpace (range u) :=
    ⟨fun a ↦ (e.symm a : ℝ), (continuous_of_discreteTopology.comp e.symm.continuous)⟩
  obtain ⟨φ, hφ⟩ := hExt (range u) (countable_range u)
  obtain ⟨b, hb⟩ := (hPC.bddAbove_and_bddBelow_range ⟨(φ f).val, (φ f).property⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have heq := hφ.2 f (e n)
  have hle := hb (mem_range_self (f := (φ f).val) (e n).val)
  rw [heq] at hle
  exact hn.not_ge (by simpa [f] using hle)

/-- The same obstruction applies to linear continuous extenders. -/
theorem proved_linear : PseudocompactCountableLinearExtenderImpliesFinite := by
  intro X _ hX hPC hExt
  apply proved X hX hPC
  intro A hA
  obtain ⟨φ, hφ⟩ := hExt A hA
  exact ⟨φ, hφ.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1900
