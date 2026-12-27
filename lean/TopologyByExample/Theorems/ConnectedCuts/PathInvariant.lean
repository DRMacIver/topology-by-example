/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.PathPackets

/-!
# A two-edge invariant of rooted paths

For two different edges, toggling either one leaves a quadratic expression
unchanged. Its value at the root is zero. This relation will control the
intersection of two distinct rooted path limits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {X I : Type*}

namespace Network

variable {d : Network X I}

theorem eq_of_link {Y : Sort*} {f : X → Y}
    (ht : ∀ x y, d.tie x y → f x = f y) (he : ∀ i, f (d.p i) = f (d.q i))
    {x y : X} (h : d.Linked x y) : f x = f y := by
  induction h with
  | refl _ => rfl
  | rel x y h =>
    rcases h with h | ⟨i, rfl, rfl⟩
    · exact ht _ _ h
    exact he i
  | symm _ _ _ h => exact h.symm
  | trans _ _ _ _ _ h k => exact h.trans k

namespace Potentials

variable [TopologicalSpace X] (p : d.Potentials)

theorem path_fixed {i k : I} (h : i ≠ k) :
    p.path (d.p k) (d.tag i) = p.path (d.q k) (d.tag i) := by
  classical
  have he := DFunLike.congr_fun (p.path_edge k) (d.tag i)
  rw [Finsupp.add_apply, Finsupp.single_eq_of_ne (d.inj.ne h)] at he
  exact add_right_cancel (he.trans (ZModModule.add_self _).symm)

/-- An invariant read from two coordinates and the endpoint packets. -/
def cross (i j : I) (A : Full) : Scalar :=
  A (d.tag i) * (A (d.tag j) + p.path (d.p i) (d.tag j)) +
    A (d.tag j) * p.path (d.p j) (d.tag i)

theorem cross_symm (i j : I) (A : Full) : p.cross i j A = p.cross j i A := by
  rw [cross, cross, mul_add, mul_add, mul_comm (A (d.tag i)) (A (d.tag j)), add_right_comm]

theorem cross_own {i j : I} (h : i ≠ j) :
    p.cross i j (p.path (d.p i)) = p.cross i j (p.path (d.q i)) := by
  rw [cross, cross, ← p.path_fixed h.symm, ZModModule.add_self, mul_zero, mul_zero]

theorem cross_edge {i j : I} (h : i ≠ j) (k : I) :
    p.cross i j (p.path (d.p k)) = p.cross i j (p.path (d.q k)) := by
  by_cases hi : i = k
  · subst k
    exact p.cross_own h
  by_cases hj : j = k
  · subst k
    rw [p.cross_symm, p.cross_symm i j, p.cross_own h.symm]
  rw [cross, cross, p.path_fixed hi, p.path_fixed hj]

theorem cross_path {i j : I} (h : i ≠ j) (x : X) : p.cross i j (p.path x) = 0 := by
  have he := eq_of_link (f := fun y ↦ p.cross i j (p.path y))
    (fun _ _ ht ↦ congrArg (fun f : Packet ↦ p.cross i j f) (p.path_agree ht))
    (p.cross_edge h) (d.root_linked x)
  rw [← he, p.path_root, cross]
  simp

end Potentials

end Network

end TopologyByExample.ConnectedCuts.Boolean
