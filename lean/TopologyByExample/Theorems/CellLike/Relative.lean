/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Prism
public import TopologyByExample.Theorems.CellLike.Ring

/-!
# Relative simplicial cochains

Vanishing on a subcomplex is preserved by all natural operations that
vanish at zero. We record the cases of interest for extension and cup
products.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y Z : SSet.{0}} {A B : X.Subcomplex} {a b : Co X} {n : ℕ}

/-- Cochains relative to a subcomplex. -/
def Rel (A : X.Subcomplex) (a : Co X) : Prop := pull A.ι a = 0

theorem rel_iff : Rel A a ↔ ∀ t : X.S, t.simplex ∈ A.obj _ → a t = 0 := by
  constructor
  · intro h t ht
    exact congrFun (show pull A.ι a = 0 from h) (.mk ⟨t.simplex, ht⟩)
  · intro h
    funext t
    exact h (t.map A.ι) t.simplex.property

theorem Rel.zero (A : X.Subcomplex) : Rel A 0 := map_zero _

theorem rel_bot (a : Co X) : Rel ⊥ a := rel_iff.mpr (fun _ ht ↦ False.elim ht)

namespace Rel

theorem eval (h : Rel A a) (x : X _⦋n⦌) (hx : x ∈ A.obj _) : a (.mk x) = 0 :=
  rel_iff.mp h _ hx

theorem restrict (h : Rel A a) : pull A.ι a = 0 := h

theorem mono (h : Rel A a) (hle : B ≤ A) : Rel B a :=
  rel_iff.mpr fun t ht ↦ rel_iff.mp h t (hle _ ht)

theorem union (h : Rel A a) (hb : Rel B a) : Rel (A ⊔ B) a :=
  rel_iff.mpr fun t ht ↦ Or.elim ht (rel_iff.mp h t) (rel_iff.mp hb t)

theorem add (h : Rel A a) (hb : Rel A b) : Rel A (a + b) := by
  rw [Rel, map_add, h.restrict, hb.restrict, add_zero]

theorem smul (h : Rel A a) (r : F) : Rel A (r • a) := by
  rw [Rel, map_smul, h.restrict, smul_zero]

theorem on_d (h : Rel A a) : Rel A (d a) := by
  rw [Rel, ← d_pull, h.restrict, map_zero]

theorem on_normCo (h : Rel A a) : Rel A (normCo a) := by
  rw [Rel, ← normCo_pull, h.restrict, map_zero]

theorem on_part (h : Rel A a) (n : ℕ) : Rel A (part n a) := by
  rw [Rel, ← part_pull, h.restrict, map_zero]

theorem on_pull (h : Rel A a) (f : Y ⟶ X) : Rel (A.preimage f) (pull f a) :=
  rel_iff.mpr fun t ht ↦ rel_iff.mp h (t.map f) ht

theorem cup_right (h : Rel A a) (b : Co X) : Rel A (cup a b) := by
  rw [Rel, ← cup_pull, h.restrict, map_zero, LinearMap.zero_apply]

theorem cup_left (h : Rel A a) (b : Co X) : Rel A (cup b a) := by
  rw [Rel, ← cup_pull, h.restrict, map_zero]

theorem cupI_right (h : Rel A a) (i : ℕ) (b : Co X) : Rel A (cupI i a b) := by
  rw [Rel, ← cupI_pull, h.restrict, map_zero, LinearMap.zero_apply]

theorem cupI_left (h : Rel A a) (i : ℕ) (b : Co X) : Rel A (cupI i b a) := by
  rw [Rel, ← cupI_pull, h.restrict, map_zero]

theorem prism_rel {c : Co (Simplex 1 ⊗ X)} (h : Rel (A.preimage (snd _ X)) c) :
    Rel A (prism c) := by
  refine prism_zero _ ?_
  funext t
  exact rel_iff.mp h (t.map (Simplex 1 ◁ A.ι)) t.simplex.2.property

end Rel

/-- Extension by zero from the range of an inclusion. -/
def extZero (f : X ⟶ Y) (a : Co X) : Co Y := by
  classical
  exact fun t ↦ if h : ∃ x, f.app _ x = t.simplex then a (.mk h.choose) else 0

theorem extZero_image (f : X ⟶ Y) [Mono f] (a : Co X) (x : X _⦋n⦌) :
    extZero f a (.mk (f.app _ x)) = a (.mk x) := by
  classical
  unfold extZero
  let h : ∃ y, f.app _ y = f.app _ x := ⟨x, rfl⟩
  rw [dite_eq_left h]
  exact congrArg (fun z ↦ a (.mk z)) ((mono_iff_injective _).mp inferInstance h.choose_spec)

theorem pull_extZero (f : X ⟶ Y) [Mono f] (a : Co X) : pull f (extZero f a) = a := by
  funext x
  exact extZero_image f a x.simplex

theorem Rel.ext_zero {B : Y.Subcomplex} (f : X ⟶ Y)
    (h : Rel (B.preimage f) a) : Rel B (extZero f a) := by
  classical
  rw [rel_iff]
  intro t ht
  unfold extZero
  split
  · rename_i e
    apply h.eval
    change f.app _ e.choose ∈ B.obj _
    rwa [e.choose_spec]
  · rfl

theorem Pure.ext_zero (h : Pure n a) (f : X ⟶ Y) : Pure n (extZero f a) := by
  classical
  intro t ht
  unfold extZero
  split
  · exact h _ ht
  · rfl

end TopologyByExample.CellLike
