/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Plane continua and nested circles

We compare two formulations each of Hagopian's fixed point question and
Cook's question on span.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.PlaneContinuumEquivalences

/-- A null homotopy determines the constant value of its final slice by evaluation at one. -/
theorem hagopian :
    Opit2Ch18To37.HagopianSimplyConnectedPlaneProductArcFpp ↔
      PearlTopologyProceedings1.PearlF42SimplyConnectedPlaneContinuumTimesArcFPP := by
  constructor
  · intro h M hc hp hloop
    refine h M ⟨hc, inferInstance, ?_⟩
    intro γ hγ
    obtain ⟨x, H, hH, h0, h1⟩ := hloop γ hγ
    exact ⟨H, hH, h0, fun z w => (h1 z).trans (h1 w).symm⟩
  · rintro h M ⟨hc, hp, hloop⟩
    have : Nontrivial M := hc.1.1
    refine h M hc PathPreconnectedSpace.pathConnectedSpace ?_
    intro γ hγ
    obtain ⟨H, hH, h0, h1⟩ := hloop γ hγ
    exact ⟨H (1, 1), H, hH, h0, fun z => h1 z 1⟩

/-- In the plane each component of the complement of a simple closed curve is open.
Thus the two maximality tests and boundedness tests in Cook's question agree. -/
theorem cook :
    PearlTopologyProceedings2.Lewis164CookNestedSimpleClosedCurvesSpanExceedsOuter ↔
      Opit1GeneralContinuaAlgCp.CookIngramLelekNestedSimpleClosedCurvesSpan := by
  constructor
  · rintro ⟨J, K, ⟨e⟩, hK, ⟨U, ho, hc, hu, hmax, ⟨R, hR⟩, hk⟩, hs⟩
    have : CompactSpace J := e.symm.compactSpace
    have hj : IsOpen Jᶜ := (isCompact_iff_compactSpace.mpr this).isClosed.isOpen_compl
    refine ⟨K, J, hK, ⟨e⟩, ⟨U, Metric.closedBall 0 R, ho, hc, isCompact_closedBall _ _,
      hu, ?_, ?_, hk⟩, hs⟩
    · intro x hx
      simpa only [Metric.mem_closedBall, dist_zero_right] using (hR x hx).le
    · intro W hw hsub hwj
      obtain ⟨x, hx⟩ := hc.nonempty
      have heq : connectedComponentIn Jᶜ x = U :=
        hmax _ hj.connectedComponentIn (isConnected_connectedComponentIn_iff.mpr (hu hx))
          (hc.isPreconnected.subset_connectedComponentIn hx hu) (connectedComponentIn_subset _ _)
      exact Set.Subset.antisymm
        ((hw.isPreconnected.subset_connectedComponentIn (hsub hx) hwj).trans heq.subset) hsub
  · rintro ⟨K, J, hK, hJ, ⟨U, B, ho, hc, hb, hu, hsub, hmax, hk⟩, hs⟩
    obtain ⟨r, hr⟩ := hb.isBounded.subset_ball 0
    refine ⟨J, K, hJ, hK, ⟨U, ho, hc, hu, fun V _ => hmax V, ⟨r, ?_⟩, hk⟩, hs⟩
    intro x hx
    simpa only [Metric.mem_ball, dist_zero_right] using hr (hsub hx)

end TopologyByExample.OpenProblems.Resolved.PlaneContinuumEquivalences
