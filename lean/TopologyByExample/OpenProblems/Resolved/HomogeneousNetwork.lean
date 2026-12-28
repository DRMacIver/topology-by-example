/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.TopologicalGroupsPart02
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0316
import TopologyByExample.Theorems.Networks

/-!
# A homogeneous space with a countable network and different dimensions

There is a Hausdorff topological group `G` with a countable network for which the bounds
`ind G ≤ n` and `dim G ≤ n` are not equivalent for some `n`. The group is regular, `T₁`, and
homogeneous under its translations, and it is its own quotient by the trivial subgroup. A regular
space with a countable network is Lindelöf, hence normal, so the covering dimension of `G`
is that of its Stone–Čech compactification. So `G` answers the questions of Kozlov, Reznichenko and
Sipacheva on topologically homogeneous and on algebraically homogeneous spaces with a countable
network.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.HomogeneousNetwork

/-- There is a Hausdorff group with a countable network whose small inductive dimension and
covering dimension, taken in the Stone–Čech compactification, are different. -/
theorem exists_group : ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (n : ℕ),
    IsTopologicalGroup G ∧ T2Space G ∧ HasCountableNetwork G ∧
    (CozeroCoveringDimLe n G ∧ ¬ SmallInductiveDimLe n G ∨
     SmallInductiveDimLe n G ∧ ¬ CozeroCoveringDimLe n G) := by
  have h := TierS.Op0081.not_arhangelskiiCountableNetworkGroupIndEqDim
  rw [TopologicalGroups.ArhangelskiiCountableNetworkGroupIndEqDim] at h
  push Not at h
  obtain ⟨G, _, _, hG, hT, ⟨N, hN, hNet⟩, n, hn⟩ := h
  have : CountableNetwork G := ⟨N, hN, by
    intro x U hU hx
    obtain ⟨A, hA, h1, h2⟩ := hNet U hU x hx
    exact ⟨A, hA, h1, h2⟩⟩
  have : HereditarilyLindelofSpace G := CountableNetwork.hereditarilyLindelof
  have : NormalSpace G := inferInstance
  refine ⟨G, inferInstance, inferInstance, n, hG, hT, ⟨N, hN, hNet⟩, ?_⟩
  rw [Solutions.TbeOp0316.cozero_iff]
  tauto

/-- There is a regular `T₁` homogeneous space with a countable network whose small inductive and
covering dimensions differ. -/
theorem op2505 : Opit2Ch57To70.MoscowHomogeneousCountableNetworkIndNeqDim := by
  obtain ⟨G, _, _, n, hG, hT, hN, hn⟩ := exists_group
  exact ⟨G, inferInstance, n, inferInstance, inferInstance, hN,
    fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩, hn⟩

/-- There is a regular `T₁` quotient space of a Hausdorff topological group by a closed subgroup
which has a countable network and whose small inductive and covering dimensions differ. -/
theorem op1980 : Opit2Ch57To70.MoscowAlgebraicallyHomogeneousCountableNetworkIndNeqDim := by
  obtain ⟨G, _, _, n, hG, hT, hN, hn⟩ := exists_group
  refine ⟨G, inferInstance, n, inferInstance, inferInstance, hN,
    ⟨G, inferInstance, inferInstance, ⊥, hG, hT, ?_, id, continuous_id, IsOpenMap.id,
      Function.surjective_id, fun a b ↦ ?_⟩, hn⟩
  · simp
  · simp [inv_mul_eq_one]

end TopologyByExample.OpenProblems.Resolved.HomogeneousNetwork
