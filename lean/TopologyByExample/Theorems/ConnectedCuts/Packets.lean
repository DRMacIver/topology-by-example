/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.SubspaceSteps
import Mathlib.Topology.Algebra.Monoid

/-!
# Finite linear combinations of evaluations

A packet is a finitely supported binary weight on the full coordinate
space. Pair it with arbitrary binary functions, in particular translated
subspace indicators. A finite affine subspace gives a coset sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

/-- A finite system of binary weights, including a possible weight at zero. -/
abbrev Packet := V →₀ Scalar

/-- Pair a test function with a finite system of weights. -/
def pairing (g : Full) : Packet →ₗ[Scalar] Scalar :=
  Finsupp.linearCombination Scalar g

theorem pairing_apply (g : Full) (f : Packet) :
    pairing g f = ∑ x ∈ f.support, f x * g x := rfl

theorem pairing_single (g : Full) (x : V) : pairing g (Finsupp.single x 1) = g x := by
  simp [pairing]

theorem pairing_add (g h : Full) (f : Packet) :
    pairing (g + h) f = pairing g f + pairing h f := by
  simp only [pairing_apply, Pi.add_apply, mul_add, Finset.sum_add_distrib]

theorem pairing_continuous (f : Packet) : Continuous (fun g ↦ pairing g f) := by
  simp only [pairing_apply]
  refine continuous_finsetSum _ fun x _ ↦ ?_
  exact (show Continuous (fun a : Scalar ↦ f x * a) from
    continuous_of_discreteTopology).comp (continuous_apply x)

/-- Translate a binary function by a vector. -/
def shift (a : V) (g : Full) : Full := fun x ↦ g (x + a)

theorem continuous_shift (a : V) : Continuous (shift a) :=
  continuous_pi fun x ↦ continuous_apply (x + a)

open Classical in
theorem shifted_code (L : Flat) (a x : V) :
    shift a (fullCode L) x = if x + a ∈ L then 1 else 0 := rfl

/-- Evaluate a packet on a coset, using any finite set of subspace vectors
that accounts for every nonzero contribution. -/
theorem pairing_shift (L : Flat) (a : V) (f : Packet) (s : Finset V)
    (hL : ∀ x ∈ s, x ∈ L) (hs : ∀ x ∈ f.support, x + a ∈ L → x + a ∈ s) :
    pairing (shift a (fullCode L)) f = ∑ x ∈ s, f (a + x) := by
  classical
  rw [pairing_apply]
  have pos (x : V) (hp : f x * shift a (fullCode L) x ≠ 0) : x + a ∈ L := by
    by_contra hn
    exact hp (by simp [shifted_code, hn])
  apply Finset.sum_bij_ne_zero (fun x _ _ ↦ x + a)
  · exact fun x hx hp ↦ hs x hx (pos x hp)
  · exact fun _ _ _ _ _ _ he ↦ add_right_cancel he
  · intro x hx hp
    have ht : a + x + a = x := by rw [add_right_comm, ZModModule.add_self, zero_add]
    exact ⟨a + x, Finsupp.mem_support_iff.mpr hp, by simp [shifted_code, ht, hL x hx, hp], ht⟩
  · intro x _ hp
    have ht : a + (x + a) = x := by rw [add_comm, add_assoc, ZModModule.add_self, add_zero]
    simp [shifted_code, pos x hp, ht]

theorem pairing_window (T : Window) (a : V) (f : Packet) :
    pairing (shift a (fullCode T.val)) f = T.norm f a :=
  pairing_shift T.val a f T.property.toFinset (fun _ ↦ T.property.mem_toFinset.mp)
    fun _ _ ↦ T.property.mem_toFinset.mpr

end TopologyByExample.ConnectedCuts.Boolean
