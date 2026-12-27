/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionTruncations
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Complete metrizability for open orbits

When all orbits are open, meeting each of countably many orbits infinitely
often cuts out a Gδ subspace of the countable power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X]

/-- Open orbits give open coordinate tests for each orbit label. -/
theorem isOpen_orbit (h : OpenOrbitsSpace X) (q : Orbit X) :
    IsOpen (orbit ⁻¹' {q}) := by
  obtain ⟨a, rfl⟩ := Quotient.exists_rep q
  have he : orbit ⁻¹' {orbit a} = {b | ∃ e : X ≃ₜ X, e a = b} := by
    ext b
    exact eq_comm.trans orbit_eq_iff
  exact he.symm ▸ h.out a

/-- The repeated-orbit condition is Gδ when there are countably many open orbits. -/
theorem isGdelta [Countable (Orbit X)] (h : OpenOrbitsSpace X) :
    IsGδ {x : ℕ → X | Repeats x} := by
  let tests (q : Orbit X) (n : ℕ) :=
    ⋃ i > n, (fun x : ℕ → X ↦ x i) ⁻¹' (orbit ⁻¹' {q})
  have he : {x : ℕ → X | Repeats x} = ⋂ q, ⋂ n, tests q n := by
    ext x
    simp only [mem_ofPred_eq, Repeats, infinite_iff_exists_gt, mem_iInter,
      tests, mem_iUnion, mem_preimage, mem_singleton_iff, exists_prop, gt_iff_lt]
    exact forall_congr' fun q ↦ forall_congr' fun n ↦ exists_congr fun i ↦ and_comm
  rw [he]
  exact IsGδ.iInter fun q ↦ IsGδ.iInter_of_isOpen fun _ ↦
    isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
      (isOpen_orbit h q).preimage (continuous_apply i)

/-- Complete metrizability passes to the Gδ subspace. -/
theorem completelyMetrizable [Countable (Orbit X)] [IsCompletelyMetrizableSpace X]
    (h : OpenOrbitsSpace X) : IsCompletelyMetrizableSpace (Space X) :=
  (isGdelta h).isCompletelyMetrizableSpace

/-- In particular open orbits preserve Polishness. -/
theorem polish [Countable (Orbit X)] [PolishSpace X] (h : OpenOrbitsSpace X) :
    PolishSpace (Space X) :=
  (isGdelta h).polishSpace

end TopologyByExample.OrbitRepetition
