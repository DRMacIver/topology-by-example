/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin060
import Mathlib.Tactic.TypeStar

/-!
# A rigid space without nontrivial convergent sequences is a $d$-space

In a rigid space, inseparable points coincide: exchanging two distinct inseparable points is a
homeomorphism other than the identity, since every open set contains both or neither. So a rigid
space is `T₀`, and a `T₀` space without injective convergent sequences is a $d$-space
(`TopologyByExample.dSpace_of_not_hasNontrivialConvergentSequence`).

The declarations are in the namespace `TopologyByExample.RigidT0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RigidT0

variable {X : Type*} [TopologicalSpace X]

/-- Exchanging two inseparable points is a homeomorphism. -/
def swapHomeomorph [DecidableEq X] {a b : X} (hab : Inseparable a b) : X ≃ₜ X where
  toEquiv := Equiv.swap a b
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    convert hU using 1
    ext z
    have h := hab.mem_open_iff hU
    rcases eq_or_ne z a with rfl | hza
    · simp [h]
    rcases eq_or_ne z b with rfl | hzb
    · simp [h]
    simp [Equiv.swap_apply_of_ne_of_ne hza hzb]
  continuous_invFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    convert hU using 1
    ext z
    have h := hab.mem_open_iff hU
    rcases eq_or_ne z a with rfl | hza
    · simp [h]
    rcases eq_or_ne z b with rfl | hzb
    · simp [h]
    simp [Equiv.swap_apply_of_ne_of_ne hza hzb]

/-- A rigid space is `T₀`. -/
theorem t0Space_of_rigidSpace [RigidSpace X] : T0Space X := by
  classical
  rw [t0Space_iff_inseparable]
  intro a b hab
  by_contra hne
  have h := congrArg (fun h : X ≃ₜ X ↦ h a) (RigidSpace.out (swapHomeomorph hab))
  simp only [swapHomeomorph, Homeomorph.homeomorph_mk_coe, Equiv.swap_apply_left,
    Homeomorph.refl_apply, id_eq] at h
  exact hne h.symm

end TopologyByExample.RigidT0
