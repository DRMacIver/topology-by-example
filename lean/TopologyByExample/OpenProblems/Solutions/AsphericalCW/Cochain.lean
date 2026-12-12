/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Basic
public import Mathlib.Algebra.Group.Pi.Lemmas
public import Mathlib.Tactic.Abel

/-!
# Augmented cochains on lists

The coboundary is the alternating sum over deletions. Local vanishing is imposed on lists
whose entries lie in a common neighborhood, including the empty list.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Topology

namespace TopologyByExample.AsphericalCW

/-- The coboundary of a cochain, given by the alternating sum over deletions. -/
@[expose] public def cob {E V : Type*} [AddCommGroup V] (f : List E → V) (l : List E) : V :=
  match l with
  | [] => 0
  | x :: xs => f xs - cob (fun l ↦ f (x :: l)) xs
termination_by structural l

/-- The coboundary vanishes on the empty list. -/
@[simp] public theorem cob_nil {E V : Type*} [AddCommGroup V] (f : List E → V) :
    cob f [] = 0 := rfl

/-- Deleting the first entry contributes with positive sign. -/
@[simp] public theorem cob_cons {E V : Type*} [AddCommGroup V] (f : List E → V)
    (x : E) (xs : List E) : cob f (x :: xs) = f xs - cob (fun l ↦ f (x :: l)) xs := rfl

/-- The cochain vanishes on all lists contained in a neighborhood of each point of `K`. -/
@[expose] public def Near {E V : Type*} [TopologicalSpace E] [AddCommGroup V]
    (K : Set E) (f : List E → V) : Prop :=
  ∀ x ∈ K, ∃ U ∈ 𝓝 x, ∀ l : List E, (∀ z ∈ l, z ∈ U) → f l = 0

public section

variable {E : Type*}

section Coboundary

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

/-- The coboundary commutes with applying an additive homomorphism to the values. -/
theorem cob_hom (φ : A →+ B) (f : List E → A) (l : List E) :
    cob (fun m ↦ φ (f m)) l = φ (cob f l) := by
  induction l generalizing f with
  | nil => rw [cob_nil, cob_nil, map_zero]
  | cons x xs ih => rw [cob_cons, cob_cons, map_sub, ← ih]

theorem cob_add (f g : List E → A) (l : List E) :
    cob (f + g) l = cob f l + cob g l := by
  induction l generalizing f g with
  | nil => simp
  | cons x xs ih =>
    simp only [cob_cons]
    change f xs + g xs - cob ((fun l ↦ f (x :: l)) + fun l ↦ g (x :: l)) xs = _
    rw [ih]
    abel

theorem cob_sub_apply (f g : List E → A) (l : List E) :
    cob (fun m ↦ f m - g m) l = cob f l - cob g l := by
  induction l generalizing f g with
  | nil => simp
  | cons x xs ih =>
    simp only [cob_cons]
    rw [ih, sub_sub_sub_comm]

/-- Two successive coboundaries vanish. -/
theorem cob_cob (f : List E → A) (l : List E) : cob (cob f) l = 0 := by
  induction l generalizing f with
  | nil => rfl
  | cons x xs ih => simp only [cob_cons, cob_sub_apply, ih, sub_zero, sub_self]

theorem cob_map {F : Type*} (a : E → F) (f : List F → A) (l : List E) :
    cob f (l.map a) = cob (fun m ↦ f (m.map a)) l := by
  induction l generalizing f with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, cob_cons, ih]

end Coboundary

end

end TopologyByExample.AsphericalCW
