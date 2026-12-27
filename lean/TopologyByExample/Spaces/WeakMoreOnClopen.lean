/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Piecewise
public import Mathlib.Topology.Clopen

/-!
# Acting on a clopen subset

Continuous maps inverse to one another on a clopen subset give a
homeomorphism supported on that subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {X : Type} {U : Set X} {f g : X → X}

open Classical in
/-- Extend the restriction of a map to a subset by the identity elsewhere. -/
def onSet (U : Set X) (f : X → X) (x : X) := if x ∈ U then f x else x

theorem onSet_mem {x : X} (h : x ∈ U) : onSet U f x = f x := ite_eq_left h

theorem onSet_off {x : X} (h : x ∉ U) : onSet U f x = x := ite_eq_right h

variable [TopologicalSpace X]

theorem continuous_onSet (hu : IsClopen U) (hf : Continuous f) : Continuous (onSet U f) := by
  classical
  apply Continuous.if _ hf continuous_id
  intro x h
  exact (show x ∈ (∅ : Set X) from hu.frontier_eq ▸ h).elim

omit [TopologicalSpace X] in
theorem onSet_inverse (hf : MapsTo f U U) (h : ∀ z ∈ U, g (f z) = z) :
    Function.LeftInverse (onSet U g) (onSet U f) := by
  intro x
  by_cases hx : x ∈ U
  · rw [onSet_mem hx, onSet_mem (hf hx), h x hx]
  rw [onSet_off hx, onSet_off hx]

/-- Extend a pair of inverse maps on the clopen set. -/
def actOnClopen (hu : IsClopen U) (hf : Continuous f) (hg : Continuous g)
    (hfu : MapsTo f U U) (hgu : MapsTo g U U)
    (hgf : ∀ z ∈ U, g (f z) = z) (hfg : ∀ z ∈ U, f (g z) = z) : X ≃ₜ X where
  toFun := onSet U f
  invFun := onSet U g
  left_inv := onSet_inverse hfu hgf
  right_inv := onSet_inverse hgu hfg
  continuous_toFun := continuous_onSet hu hf
  continuous_invFun := continuous_onSet hu hg

end TopologyByExample.WeakProduct.Switch
