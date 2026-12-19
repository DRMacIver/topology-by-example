/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Tactic.TypeStar

/-!
# A point inseparable from the entire space

A continuous map to a Hausdorff space must identify any pair of points that
cannot be separated by open sets. A common such point makes the map constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- Some point has every open neighbourhood dense in the space. -/
class HasInseparablePoint (X : Type*) [TopologicalSpace X] : Prop where
  /-- Every open neighbourhood of the distinguished point meets every nonempty open set. -/
  out : ∃ p : X, ∀ U V : Set X, IsOpen U → IsOpen V → p ∈ U → V.Nonempty → (U ∩ V).Nonempty

/-- An inseparable point forces all continuous Hausdorff images to be subsingletons. -/
theorem HasInseparablePoint.constant {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [HasInseparablePoint X] [T2Space Y] {f : X → Y} (hf : Continuous f) (x y : X) : f x = f y := by
  obtain ⟨p, hp⟩ := HasInseparablePoint.out (X := X)
  have he (a : X) : f p = f a := by
    by_contra h
    obtain ⟨U, V, hu, hv, hpu, hav, hd⟩ := t2_separation h
    obtain ⟨z, hz, hz'⟩ := hp _ _ (hu.preimage hf) (hv.preimage hf) hpu ⟨a, hav⟩
    exact disjoint_left.mp hd hz hz'
  exact (he x).symm.trans (he y)

end TopologyByExample
