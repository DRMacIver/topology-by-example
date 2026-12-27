/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Steinhaus
public import TopologyByExample.Theorems.UrysohnSphere.Extension
public import TopologyByExample.Theorems.UrysohnSphere.Ramsey
public import TopologyByExample.Theorems.UrysohnSphere.SmallAction
import Mathlib.Topology.Metrizable.Uniformity

/-!
# The discrete isometry group of the Urysohn sphere

Every action by homeomorphisms on a nonempty compact metrizable space has a common fixed
point. The Steinhaus property first gives uniform control of the action on a pointwise
neighbourhood. Concentration on powers of finite isometry groups then supplies the
finite approximations to a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.Urysohn

/-- The group variable can be discrete. We only assume continuity of the individual maps
of the compact space. -/
theorem Sphere.fixedPoint {U : Type} [MetricSpace U] (h : Sphere U)
    {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X] [Nonempty X]
    (a : (U ≃ᵢ U) → X → X) (hc : ∀ g, Continuous (a g)) (he : ∀ x, a 1 x = x)
    (hm : ∀ g k x, a (g * k) x = a g (a k x)) :
    ∃ x : X, ∀ g, a g x = x := by
  let _ := metrizableSpaceMetric X
  have hp := h.hasEPPA
  exact exists_fixed_point h hp a hc he hm ((h.steinhaus hp).smallAction a hc he hm)

end TopologyByExample.Urysohn
