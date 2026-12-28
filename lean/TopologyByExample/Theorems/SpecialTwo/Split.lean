/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Prod
public import Mathlib.Analysis.Complex.Basic

/-!
# Split embeddings and changes on one direct summand

A split embedding records an inclusion and a projection. Acting on
the summand alone amounts to replacing the projected coordinate while
leaving the complementary coordinate fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

variable {V W Z A B : Type} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
  [AddCommGroup Z] [Module ℂ Z] [AddCommGroup A] [Module ℂ A] [AddCommGroup B] [Module ℂ B]

/-- A linear inclusion with a specified retraction. -/
structure Split (V A : Type) [AddCommGroup V] [Module ℂ V] [AddCommGroup A] [Module ℂ A] where
  /-- Inclusion of the summand. -/
  i : V →ₗ[ℂ] A
  /-- Projection to the summand. -/
  p : A →ₗ[ℂ] V
  left : ∀ x, p (i x) = x

namespace Split

variable (s : Split V A)

theorem injective : Function.Injective s.i := Function.LeftInverse.injective s.left

theorem surjective : Function.Surjective s.p := Function.LeftInverse.surjective s.left

/-- Split embedding associated to an isomorphism. -/
def ofEquiv (e : V ≃ₗ[ℂ] A) : Split V A := ⟨e, e.symm, e.symm_apply_apply⟩

/-- Composition of split embeddings. -/
def trans (t : Split A B) : Split V B where
  i := t.i.comp s.i
  p := s.p.comp t.p
  left x := by rw [LinearMap.comp_apply, LinearMap.comp_apply, t.left, s.left]

/-- Restrict to the first summand of a product. -/
def leftPart (t : Split (V × W) A) : Split V A :=
  trans ⟨LinearMap.inl _ _ _, LinearMap.fst _ _ _, fun _ ↦ rfl⟩ t

/-- Restrict to the second summand of a product. -/
def rightPart (t : Split (V × W) A) : Split W A :=
  trans ⟨LinearMap.inr _ _ _, LinearMap.snd _ _ _, fun _ ↦ rfl⟩ t

/-- Two split summands have zero cross projections. -/
def Separate (t : Split W A) : Prop :=
  (∀ y, s.p (t.i y) = 0) ∧ ∀ x, t.p (s.i x) = 0

theorem separate_parts (t : Split (V × W) A) : Separate t.leftPart t.rightPart := by
  constructor
  · intro y
    change (t.p (t.i (0, y))).1 = 0
    rw [t.left]
  · intro x
    change (t.p (t.i (x, 0))).2 = 0
    rw [t.left]

theorem Separate.trans_left {s : Split V A} {t : Split W A} (h : s.Separate t)
    (e : Split Z V) : (e.trans s).Separate t := by
  constructor
  · intro y
    change e.p (s.p (t.i y)) = 0
    rw [h.1, map_zero]
  · exact fun x ↦ h.2 (e.i x)

/-- Direct sum of separate split embeddings. -/
def join (t : Split W A) (h : s.Separate t) : Split (V × W) A where
  i := s.i.coprod t.i
  p := s.p.prod t.p
  left x := by
    change (s.p (s.i x.1 + t.i x.2), t.p (s.i x.1 + t.i x.2)) = _
    rw [map_add, map_add, h.1, h.2, s.left, t.left, add_zero, zero_add]

/-- Action on one summand, fixing its chosen complement. -/
def replace (f : V → V) (x : A) := x + s.i (f (s.p x) - s.p x)

theorem replace_id (x : A) : s.replace id x = x := by
  rw [replace, id_eq, sub_self, map_zero, add_zero]

theorem replace_i (f : V → V) (x : V) : s.replace f (s.i x) = s.i (f x) := by
  rw [replace, s.left, map_sub, add_sub_cancel]

theorem p_replace (f : V → V) (x : A) : s.p (s.replace f x) = f (s.p x) := by
  rw [replace, map_add, s.left, add_sub_cancel]

theorem replace_comp (f g : V → V) (x : A) :
    s.replace f (s.replace g x) = s.replace (f ∘ g) x := by
  rw [replace, p_replace, replace, replace, Function.comp_apply, add_assoc, ← map_add,
    add_comm (_ - _) _, sub_add_sub_cancel]

theorem replace_trans (t : Split A B) (f : V → V) (x : B) :
    t.replace (s.replace f) x = (s.trans t).replace f x := by
  rw [replace, replace, add_sub_cancel_left]
  rfl

theorem replace_equiv (e : W ≃ₗ[ℂ] V) {f : V → V} {g : W → W}
    (he : ∀ x, f (e x) = e (g x)) (x : A) :
    ((ofEquiv e).trans s).replace g x = s.replace f x := by
  change x + s.i (e (g (e.symm (s.p x)) - e.symm (s.p x))) = _
  rw [map_sub, ← he, e.apply_symm_apply]
  rfl

theorem replace_join (t : Split W A) (h : s.Separate t) (f : V → V) (x : A) :
    (s.join t h).replace (Prod.map f id) x = s.replace f x := by
  change x + (s.i _ + t.i (id (t.p x) - t.p x)) = _
  rw [id_eq, sub_self, map_zero, add_zero]
  rfl

theorem replace_parts (t : Split (V × W) A) (f : V → V) (g : W → W) (x : A) :
    t.leftPart.replace f (t.rightPart.replace g x) = t.replace (Prod.map f g) x := by
  have he : t.leftPart.p (t.rightPart.replace g x) = t.leftPart.p x := by
    rw [replace, map_add, (separate_parts t).1, add_zero]
  rw [replace, he, replace, add_assoc]
  change x + (t.i (0, g (t.p x).2 - (t.p x).2) + t.i (f (t.p x).1 - (t.p x).1, 0)) = _
  rw [← map_add, Prod.mk_add_mk, zero_add, add_zero]
  rfl

end Split

end TopologyByExample.SpecialTwo
