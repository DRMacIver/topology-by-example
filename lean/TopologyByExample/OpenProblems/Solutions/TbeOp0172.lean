/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Example
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Corollaries
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Dimension

/-!
# A homogeneous indecomposable curve with two independent circle maps

Form a tower of finite connected graphs and connected epimorphisms as in
Panagiotopoulos and Solecki, *A combinatorial model for the Menger curve*.
At each stage take a connected finite cover so that the resulting tower
eventually dominates every prescribed pointed finite cover. The example
is the quotient of its vertex inverse limit by coordinatewise adjacency.

The pointed extension property after contracting an adjacency class, together
with an approximate lifting argument, yields homogeneity. A two-sheeted cover
splitting away from one vertex forces every proper subcontinuum to have empty
interior. Two disjoint cycles in a finite test graph obstruct arbitrarily fine
maps to the circle and yield two independent circle maps.

The first conclusion, `disproved` in `Example`, answers Lewis's Question 10.
For the three versions of Rogers's question, the obstruction is that an open and
closed map to a solenoid with tree-like fibers would force a nontrivial integral
relation between every pair of circle maps up to maps with real lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- The same example refutes the three solenoid decomposition assertions. -/
theorem three_consequences :
    (¬Opit1GeneralContinuaAlgCp.RogersHomogeneousIndecomposableCurveSolenoidDecomposition) ∧
    (¬PearlTopologyProceedings2.Lewis91RogersCyclicIndecomposableHomogeneousCurveSolenoidQuotient) ∧
    (¬PearlTopologyProceedings1.PearlF21IndecompCyclicHomogCurveSolenoidDecomp) := by
  obtain ⟨T, hT, h0⟩ := Tower.exists_generic
  obtain ⟨C, hc⟩ := CoverTower.exists_cofinal T
  have hi := C.indecomp hT hc (C.adj_trans hT)
  obtain ⟨h1, hz⟩ := C.dim_one hT hc (C.adj_trans hT)
  exact C.no_solenoid_decompositions hT h0 (C.seq.q (C.adj_trans hT)) (C.seq.isQuotientMap_q _)
    (fun _ _ ↦ C.seq.q_eq_iff _) ⟨hi.1, inferInstance⟩ (C.homogeneous hT h0 hc) hi h1 hz

/-- The essential-map version of Rogers's question. -/
theorem disproved0339 :
    ¬ Opit1GeneralContinuaAlgCp.RogersHomogeneousIndecomposableCurveSolenoidDecomposition :=
  three_consequences.1

/-- The cyclic curve version in Lewis's list. -/
theorem disproved0721 :
    ¬ PearlTopologyProceedings2.Lewis91RogersCyclicIndecomposableHomogeneousCurveSolenoidQuotient :=
  three_consequences.2.1

/-- The solenoid decomposition statement in Problem F21. -/
theorem disproved1225 :
    ¬ PearlTopologyProceedings1.PearlF21IndecompCyclicHomogCurveSolenoidDecomp :=
  three_consequences.2.2

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
