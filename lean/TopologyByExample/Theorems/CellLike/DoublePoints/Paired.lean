/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.EnlargeRelation

/-!
# A pair of maps with controlled double points

Suppose p has at most two preimages at each point and f is
injective on all points of its domain where p fails to be
one-to-one. The resulting identifications on the range of f
form disjoint pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CellLike

open scoped unitInterval

/-- Every collision is a double point, and no fibre of f contains
two distinct points participating in collisions. -/
structure PairedFibres {X Y Z : Type*} (f : X → Y) (p : X → Z) : Prop where
  double : ∀ {u v w}, u ≠ v → p u = p v → p u = p w → w = u ∨ w = v
  unique : InjOn f {x | ∃ y, x ≠ y ∧ p x = p y}

namespace PairedFibres

variable {X Y Z : Type*} {f : X → Y} {p : X → Z} (h : PairedFibres f p)

include h

theorem same {x y : X} (hf : f x = f y) (hp : p x = p y) : x = y := by
  by_contra e
  exact e (h.unique ⟨y, e, hp⟩ ⟨x, Ne.symm e, hp.symm⟩ hf)

theorem partner {u v : X} (e : u ≠ v) (hp : p u = p v) {y : Y}
    (hy : Enlarge.Rel f p (f u) y) : y = f u ∨ y = f v := by
  rcases hy with a | ⟨x, z, hx, rfl, hz⟩
  · exact Or.inl a.symm
  by_cases he : x = z
  · exact Or.inl (he ▸ hx)
  have ex : x = u := h.unique ⟨z, he, hz⟩ ⟨v, e, hp⟩ hx
  subst x
  exact (h.double e hp hz).imp (congrArg f) (congrArg f)

theorem trans {a b c : Y} (hab : Enlarge.Rel f p a b) (hbc : Enlarge.Rel f p b c) :
    Enlarge.Rel f p a c := by
  rcases hab with rfl | ⟨x, y, rfl, rfl, hp⟩
  · exact hbc
  by_cases he : x = y
  · exact he.symm ▸ hbc
  rcases h.partner (Ne.symm he) hp.symm hbc with rfl | rfl
  · exact Or.inr ⟨x, y, rfl, rfl, hp⟩
  · exact Or.inl rfl

omit h in
theorem symm {a b : Y} (hab : Enlarge.Rel f p a b) : Enlarge.Rel f p b a := by
  rcases hab with e | ⟨x, y, hx, hy, e⟩
  · exact Or.inl e.symm
  · exact Or.inr ⟨y, x, hy, hx, e.symm⟩

theorem class_cases (a : Y) :
    (∀ b, Enlarge.Rel f p a b → b = a) ∨
      ∃ u v, f u = a ∧ u ≠ v ∧ p u = p v ∧
        ∀ b, Enlarge.Rel f p a b ↔ b = f u ∨ b = f v := by
  by_cases h' : ∀ b, Enlarge.Rel f p a b → b = a
  · exact Or.inl h'
  push Not at h'
  obtain ⟨b, hab, he⟩ := h'
  rcases hab with e | ⟨u, v, rfl, rfl, hp⟩
  · exact (he e.symm).elim
  have hne : u ≠ v := fun e ↦ he (congrArg f e.symm)
  refine Or.inr ⟨u, v, rfl, hne, hp, fun b ↦ ⟨h.partner hne hp, ?_⟩⟩
  rintro (rfl | rfl)
  · exact Or.inl rfl
  · exact Or.inr ⟨u, v, rfl, rfl, hp⟩

end PairedFibres

end TopologyByExample.CellLike
