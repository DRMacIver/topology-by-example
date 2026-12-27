/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.BranchBoxNonnormal

/-!
# A proximal uniformity with a nonnormal uniform box power

Nyikos, Problem 3, p. 83, TBE-OP-2586. This concerns the specified uniformity.
The underlying discrete space admits other compatible proximal uniformities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace TopologyByExample.BranchBox
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Resolved.BranchBox

/-- The catalogue topology agrees with the uniform topology on functions. -/
theorem uniform_eq (X : Type) [UniformSpace X] :
    uniformBoxPowerTopology X = (inferInstance : TopologicalSpace (UniformFun ℕ X)) := by
  refine le_antisymm ?_ (le_generateFrom_iff_subset_isOpen.mpr ?_)
  · intro S ho
    refine GenerateOpen.basic S ?_
    intro x hx
    exact (UniformFun.hasBasis_nhds ℕ X (UniformFun.ofFun x)).mem_iff.mp
      (IsOpen.mem_nhds (show IsOpen (X := UniformFun ℕ X) S from ho) hx)
  intro S h
  change IsOpen (X := UniformFun ℕ X) S
  exact isOpen_iff_mem_nhds.mpr fun x hx ↦
    (UniformFun.hasBasis_nhds ℕ X x).mem_iff.mpr (h x hx)

/-- The strategy ignores the play and increases the level bound each turn. -/
theorem wins (A : Set Branch) : IsProximalUniformSpace (Letter A) :=
  ⟨inferInstance, fun n _ ↦ Letter.pairSet n ∅, fun n _ ↦ Letter.basic n finite_empty,
    fun x hx ↦ Or.inr (Letter.stabilizes x hx)⟩

/-- The counterexample already has a countable discrete alphabet. -/
theorem counterexample : ¬NyikosProximalUniformBoxPowerNormal := by
  intro h
  have hn := h (Letter univ) (wins univ)
  rw [uniform_eq] at hn
  exact full hn

end TopologyByExample.OpenProblems.Resolved.BranchBox
