/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Order.Hom.Basic

/-!
# Extending actions on an ordered set

A flat labelling assigns group elements to comparable pairs, multiplied
in order of application. For groups of permutations this is transport
on a constant family of sets. An extension along an order map requires
only an equivariant map to the given regular action, with arbitrary
nonempty fibres in the ambient transport.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.KanThurston

open Equiv

variable {X Y Z A B G H : Type} [PartialOrder X] [PartialOrder Y] [PartialOrder Z]
  [Group G] [Group H]

/-- A group-valued labelling respecting identity edges and triangles. -/
structure Flat (X G : Type) [PartialOrder X] [Group G] where
  /-- The label of an oriented edge. -/
  step : ∀ {x y : X}, x ≤ y → G
  /-- A constant edge has the identity label. -/
  unit : ∀ x : X, step (le_refl x) = 1
  /-- The long edge has the composite label. -/
  comp : ∀ {x y z : X} (h : x ≤ y) (k : y ≤ z), step (h.trans k) = step k * step h

namespace Flat

/-- Restrict a flat labelling along an order map. -/
def pull (L : Flat Y G) (f : X →o Y) : Flat X G where
  step h := L.step (f.monotone h)
  unit x := L.unit (f x)
  comp h k := L.comp (f.monotone h) (f.monotone k)

/-- Apply a group homomorphism to every label. -/
def map (L : Flat X G) (f : G →* H) : Flat X H where
  step h := f (L.step h)
  unit x := by rw [L.unit, map_one]
  comp h k := by rw [L.comp h k, map_mul]

/-- Transport a pair of states independently. -/
def prod (S : Flat X (Perm A)) (T : Flat X (Perm B)) : Flat X (Perm (A × B)) where
  step h := (S.step h).prodCongr (T.step h)
  unit x := by
    rw [S.unit, T.unit]
    rfl
  comp h k := by
    rw [S.comp h k, T.comp h k]
    rfl

end Flat

/-- The functions at the vertices intertwine transport in the ambient
space and the regular action of the labels on the domain. -/
def Equivariant (f : X →o Y) (L : Flat X G) (T : Flat Y (Perm A)) (d : X → A → G) : Prop :=
  ∀ ⦃x y : X⦄ (h : x ≤ y) (s : A), d y (T.step (f.monotone h) s) = L.step h * d x s

/-- Every regular action on the domain receives an equivariant map from
a nonempty transport on the codomain. -/
def Extends (f : X →o Y) : Prop :=
  ∀ (G : Type) [Group G] (L : Flat X G), ∃ (A : Type), Nonempty A ∧
    ∃ (T : Flat Y (Perm A)) (d : X → A → G), Equivariant f L T d

namespace Extends

/-- Extension is stable under composition. -/
theorem comp {f : X →o Y} {g : Y →o Z} (hg : Extends g) (hf : Extends f) :
    Extends (g.comp f) := by
  intro G _ L
  obtain ⟨A, ⟨a⟩, T, d, hd⟩ := hf G L
  obtain ⟨B, hB, S, e, he⟩ := hg (Perm A) T
  refine ⟨B, hB, S, fun x b ↦ d x (e (f x) b a), ?_⟩
  intro x y h b
  change d y (e (f y) (S.step (g.monotone (f.monotone h)) b) a) = _
  rw [he (f.monotone h), Perm.mul_apply, hd h]

/-- A section of an order retraction admits extensions by pullback. -/
theorem of_leftInverse {f : X →o Y} (r : Y →o X) (h : Function.LeftInverse r f) :
    Extends f := by
  intro G _ L
  let T := L.map (MulAction.toPermHom G G)
  have he : r.comp f = OrderHom.id := OrderHom.ext _ _ (funext h)
  refine ⟨G, ⟨1⟩, T.pull r, fun _ ↦ id, ?_⟩
  intro x y hxy s
  change (T.pull (r.comp f)).step hxy s = _
  rw [he]
  rfl

/-- A common ambient transport for two independently extended actions. -/
theorem pair {f : X →o Z} {g : Y →o Z} (hf : Extends f) (hg : Extends g)
    (L : Flat X G) (M : Flat Y G) :
    ∃ (A : Type), Nonempty A ∧ ∃ (T : Flat Z (Perm A))
      (d : X → A → G) (e : Y → A → G), Equivariant f L T d ∧ Equivariant g M T e := by
  obtain ⟨A, hA, S, d, hd⟩ := hf G L
  obtain ⟨B, hB, T, e, he⟩ := hg G M
  exact ⟨A × B, inferInstance, S.prod T, fun x s ↦ d x s.1, fun y s ↦ e y s.2,
    fun _ _ h s ↦ hd h s.1, fun _ _ h s ↦ he h s.2⟩

end Extends

end TopologyByExample.KanThurston
