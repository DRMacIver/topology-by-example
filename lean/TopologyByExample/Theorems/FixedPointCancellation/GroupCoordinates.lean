/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Side
public import TopologyByExample.Theorems.FixedPointSweep.Isolation
import Mathlib.Analysis.Convex.Topology
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Grouping the two coordinates of a cancellation strip

Regroup the ambient vector space by a linear change of coordinates.
The working open cylinder remains convex and the map still carries
its entire image into the chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation

open Sweep

theorem convex_cylinder (m : ℕ) : Convex ℝ (cylinder m) := by
  have he : cylinder m = Metric.closedBall (0 : V m) 1 ×ˢ Icc (0 : ℝ) 1 := by
    ext
    simp [cylinder, Metric.mem_closedBall]
  rw [he]
  exact (convex_closedBall _ _).prod (convex_Icc _ _)

/-- An isotopy with finitely many affine fixed points and a convex
working neighbourhood in the same chart. -/
theorem isolate {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    {n : ℕ} (hn : 2 ≤ n)
    (hc : ∀ x : X, ∃ e : V (2 + n) → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ J : Isotopy X, ∃ (e : D n → X) (S U : Set (D n)), FiniteAffine (J.map 1) e S ∧
      IsOpen U ∧ Convex ℝ U ∧ S ⊆ U ∧ MapsTo (J.map 1) (e '' U) (range e) := by
  have hX : ∀ x : X, ∃ e : V (n + 1 + 1) → X, IsOpenEmbedding e ∧ e 0 = x := by
    rwa [show n + 1 + 1 = 2 + n by omega]
  obtain ⟨J, e, S, h, hs, hu⟩ := finite_affine (m := n + 1) (by omega) hX
  let W : E (n + 1) ≃L[ℝ] D n :=
    ContinuousLinearEquiv.ofFinrankEq (by simp [E, D, V, Module.finrank_prod]; omega)
  let O := interior (cylinder (n + 1))
  refine ⟨J, _, _, W '' O, h.change W, W.toHomeomorph.isOpenMap _ isOpen_interior,
    (convex_cylinder _).interior.linear_image W.toLinearEquiv.toLinearMap, image_mono hs, ?_⟩
  rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
  obtain ⟨z, hz⟩ := hu (mem_image_of_mem e hy)
  exact ⟨W z, by simp only [comp_apply, W.symm_apply_apply, hz]⟩

assert_standard_axioms isolate

end TopologyByExample.FixedPointIndex.Cancellation
