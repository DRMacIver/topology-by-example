/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Continuous dependence in uniformly bi-Lipschitz families

Pointwise continuous families with a uniform Lipschitz bound are jointly
continuous. A uniform inverse bound also gives continuous dependence
of the preimage on any continuous family of targets in the image.
No common range hypothesis is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology

namespace TopologyByExample.Banach

variable {T X E F : Type*} [TopologicalSpace T] [TopologicalSpace X]
  [PseudoMetricSpace E] [PseudoMetricSpace F] {f : T → E → F} {s : X → T} {g : X → E} {C : ℝ}

/-- Joint continuity follows from pointwise continuity and a common Lipschitz bound. -/
theorem continuous_family_apply (hf : ∀ y, Continuous (fun t ↦ f t y))
    (hb : ∀ t x y, dist (f t x) (f t y) ≤ C * dist x y)
    (hs : Continuous s) (hg : Continuous g) : Continuous (fun x ↦ f (s x) (g x)) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_iff_dist_tendsto_zero.mpr ?_
  have h : Continuous (fun y ↦ C * dist (g y) (g x) +
      dist (f (s y) (g x)) (f (s x) (g x))) :=
    (continuous_const.mul (hg.dist continuous_const)).add
      (((hf (g x)).comp hs).dist continuous_const)
  exact squeeze_zero (fun _ ↦ dist_nonneg) (fun y ↦
    (dist_triangle _ (f (s y) (g x)) _).trans (add_le_add (hb _ _ _) le_rfl))
    (by simpa only [dist_self, mul_zero, add_zero] using h.tendsto x)

/-- Continuity of the inputs follows from continuous outputs and a common
Lipschitz bound on the fibrewise inverse. -/
theorem continuous_of_family_apply (hf : ∀ y, Continuous (fun t ↦ f t y))
    (hb : ∀ t x y, dist x y ≤ C * dist (f t x) (f t y))
    (hs : Continuous s) (hg : Continuous (fun x ↦ f (s x) (g x))) : Continuous g := by
  refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_iff_dist_tendsto_zero.mpr ?_
  have h : Continuous (fun y ↦ C * dist (f (s y) (g y)) (f (s y) (g x))) :=
    continuous_const.mul (hg.dist ((hf (g x)).comp hs))
  exact squeeze_zero (fun _ ↦ dist_nonneg) (fun y ↦ hb (s y) (g y) (g x))
    (by simpa only [dist_self, mul_zero] using h.tendsto x)

end TopologyByExample.Banach
