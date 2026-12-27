/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxComplete
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.TinyBundle013

/-!
# Separation, compression and complete uniformity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

variable (A : Set Branch)

theorem zero : ZeroDimensionalSpace (Space A) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx ho
  obtain ⟨N, F, hf, he⟩ := Space.basis.mp (ho.mem_nhds hx)
  exact ⟨_, Space.clopen x N hf, Space.agree.refl _ _ _, fun y hy ↦ he y hy⟩

/-- Remembering the letters individually gives the ordinary product topology. -/
theorem compression : SeparableCompression (Space A) := by
  let T : TopologicalSpace (ℕ → Letter A) := inferInstance
  have hc : Continuous (UniformFun.toFun : Space A → (ℕ → Letter A)) :=
    continuous_pi Space.continuous_coord
  have h : SecondCountableTopology (Letter A) := inferInstance
  have : MetrizableSpace (Letter A) := inferInstance
  exact ⟨T, fun _ hs ↦ hs.preimage hc, inferInstanceAs (MetrizableSpace (ℕ → Letter A)),
    inferInstanceAs (SeparableSpace (ℕ → Letter A))⟩

/-- Completeness holds without a countability hypothesis on the tests. -/
theorem dieudonne : DieudonneCompleteSpace (Space A) :=
  ⟨inferInstance, rfl, inferInstance⟩

end TopologyByExample.BranchBox
