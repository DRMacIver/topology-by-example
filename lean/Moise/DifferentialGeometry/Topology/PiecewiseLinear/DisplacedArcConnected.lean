/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep only the lemmas about arcs on a PL circle.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.BallFrontier
public import DifferentialGeometry.Topology.PiecewiseLinear.PLArcTopology
public import DifferentialGeometry.Topology.PiecewiseLinear.PolyhedralManifoldTopology
public import DifferentialGeometry.Topology.Connected.Interval

@[expose] public section

open Set

namespace DifferentialGeometry.Topology.PiecewiseLinear

section Circle

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

theorem IsPLSphere.isPLBall_one_of_isClosed_of_isConnected_of_ssubset {S C : Set E}
    (hS : IsPLSphere 1 S) (hclosed : IsClosed C) (hconn : IsConnected C)
    (hne : C.Nontrivial) (hCS : C ⊂ S) : IsPLBall 1 C := by
  obtain ⟨A, hA, hCA, -⟩ := hS.exists_isPLBall_one_superset_of_ssubset hclosed hCS
  exact hA.isPLBall_one_of_isCompact_of_isConnected
    (hS.isPolyhedron.isCompact.of_isClosed_subset hclosed hCS.1) hconn hne hCA

theorem IsPLSphere.isPLBall_one_closure_of_isConnected_of_ssubset {S W : Set E}
    (hS : IsPLSphere 1 S) (hconn : IsConnected W) (hne : W.Nontrivial)
    (hproper : closure W ⊂ S) : IsPLBall 1 (closure W) :=
  hS.isPLBall_one_of_isClosed_of_isConnected_of_ssubset isClosed_closure hconn.closure
    (hne.mono subset_closure) hproper

theorem IsPLSphere.exists_isPLHomeomorphOn_Icc_closure_of_isConnected_of_ssubset {S W : Set E}
    (hS : IsPLSphere 1 S) (hconn : IsConnected W) (hne : W.Nontrivial)
    (hproper : closure W ⊂ S) :
    ∃ θ : ℝ → E, IsPLHomeomorphOn θ (Icc (0 : ℝ) 1) (closure W) :=
  exists_isPLHomeomorphOn_Icc_of_isPLBall_one
    (hS.isPLBall_one_closure_of_isConnected_of_ssubset hconn hne hproper)

theorem sdiff_subset_endpoints_of_isConnected_of_closure_eq {J W : Set E} {θ : ℝ → E}
    (hθ : IsPLHomeomorphOn θ (Icc (0 : ℝ) 1) J) (hconn : IsConnected W)
    (hcl : closure W = J) : J \ W ⊆ {θ 0, θ 1} := by
  exact
    DifferentialGeometry.Topology.sdiff_subset_endpoints_of_isConnected_of_closure_eq_of_isHomeomorphOn
      ⟨hθ.homeomorph, fun x => rfl⟩ hconn hcl

end Circle

end DifferentialGeometry.Topology.PiecewiseLinear
