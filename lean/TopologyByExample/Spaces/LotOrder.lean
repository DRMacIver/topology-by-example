/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.List.Infix
public import Mathlib.Order.RelClasses

/-!
# Lexicographic order with a separate alphabet order at each vertex

A vertex is a finite list. Its key orders both the children and the vertex
itself, represented by the option none. To compare two vertices, follow
their common prefix and use the key there at the first different entry.
This places every subtree in an interval.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.Spaces.LotOrder

variable {I : Type} {D : List I → Type} (key : ∀ x, Option I → D x)

/-- The finite lists to be ordered using the chosen keys. -/
@[expose] def X (_key : ∀ x : List I, Option I → D x) := List I

/-- Regard a list as a vertex. -/
abbrev pt (x : List I) : X key := x

variable [∀ x, LinearOrder (D x)]

private inductive LtAt : List I → List I → List I → Prop
  | head {p u v} (h : key p u.head? < key p v.head?) : LtAt p u v
  | tail {p u v i} (h : LtAt (p ++ [i]) u v) : LtAt p (i :: u) (i :: v)

private theorem irreflAt (p u : List I) : ¬LtAt key p u u := by
  induction u generalizing p with
  | nil =>
    rintro ⟨h⟩
    exact lt_irrefl _ h
  | cons i u ih =>
    intro h
    cases h with
    | head h => exact lt_irrefl _ h
    | tail h => exact ih _ h

private theorem headLe {p u v : List I} (h : LtAt key p u v) :
    key p u.head? ≤ key p v.head? := by
  cases h with
  | head h => exact h.le
  | tail => exact le_rfl

private theorem transAt {p u v w : List I} (h : LtAt key p u v)
    (h' : LtAt key p v w) : LtAt key p u w := by
  induction h generalizing w with
  | head h => exact .head (h.trans_le (headLe key h'))
  | tail h ih =>
    cases h' with
    | head h' => exact .head h'
    | tail h' => exact .tail (ih h')

variable (hi : ∀ x, Function.Injective (key x))

include hi in
private theorem trichAt (p u v : List I) (hu : ¬LtAt key p u v) (hv : ¬LtAt key p v u) :
    u = v := by
  have sameHead {p u v : List I} (h : ¬LtAt key p u v) (h' : ¬LtAt key p v u) :
      u.head? = v.head? := hi p (le_antisymm
    (le_of_not_gt (fun he ↦ h' (.head he))) (le_of_not_gt (fun he ↦ h (.head he))))
  induction u generalizing p v with
  | nil =>
    have he := sameHead hu hv
    cases v with
    | nil => rfl
    | cons => cases he
  | cons i u ih =>
    have he := sameHead hu hv
    cases v with
    | nil => cases he
    | cons j v =>
      have hij : i = j := Option.some.inj he
      subst j
      exact congrArg (i :: ·) (ih (p ++ [i]) v (fun h ↦ hu (.tail h)) (fun h ↦ hv (.tail h)))

/-- The lexicographic order induced by the vertex keys. -/
@[instance_reducible] noncomputable def order (hi : ∀ x, Function.Injective (key x)) :
    LinearOrder (X key) := by
  let R : X key → X key → Prop := LtAt key []
  letI : IsStrictTotalOrder (X key) R :=
    { irrefl := irreflAt key []
      trans := fun _ _ _ h h' ↦ transAt key h h'
      trichotomous := trichAt key hi [] }
  exact @linearOrderOfSTO _ R _ (Classical.decRel _)

private theorem skipPrefix (p x u v : List I) :
    LtAt key p (x ++ u) (x ++ v) ↔ LtAt key (p ++ x) u v := by
  induction x generalizing p with
  | nil => simp
  | cons i x ih =>
    have he : (p ++ [i]) ++ x = p ++ i :: x := by simp
    rw [← he, ← ih]
    constructor
    · intro h
      cases h with
      | head h => exact (lt_irrefl _ h).elim
      | tail h => exact h
    exact LtAt.tail

private theorem comparePrefix (x u v : List I) (h : key x u.head? < key x v.head?) :
    LtAt key [] (x ++ u) (x ++ v) :=
  (skipPrefix key [] x u v).mpr (.head h)

/-- The order of two child subtrees is given by the key of their parent. -/
theorem less (x : List I) (i j : I) (u v : List I) (h : key x (some i) < key x (some j)) :
    letI := order key hi
    pt key (x ++ i :: u) < pt key (x ++ j :: v) :=
  comparePrefix key x (i :: u) (j :: v) h

/-- A child before the parent brings its whole subtree before the parent. -/
theorem before (x : List I) (i : I) (u : List I) (h : key x (some i) < key x none) :
    letI := order key hi
    pt key (x ++ i :: u) < pt key x := by
  have ht := comparePrefix key x (i :: u) [] h
  rw [List.append_nil] at ht
  exact ht

/-- A child after the parent brings its whole subtree after the parent. -/
theorem after (x : List I) (i : I) (u : List I) (h : key x none < key x (some i)) :
    letI := order key hi
    pt key x < pt key (x ++ i :: u) := by
  have ht := comparePrefix key x [] (i :: u) h
  rw [List.append_nil] at ht
  exact ht

private theorem outsideAt (p x y : List I) (hx : ¬x <+: y) (u : List I) :
    LtAt key p y x ↔ LtAt key p y (x ++ u) := by
  induction x generalizing y p with
  | nil => exact (hx List.nil_prefix).elim
  | cons i x ih =>
    constructor
    · intro h
      cases h with
      | head h => exact .head h
      | tail h =>
        exact .tail ((ih (p ++ [i]) _ (fun h ↦ hx (List.cons_prefix_cons.mpr ⟨rfl, h⟩))).mp h)
    intro h
    cases h with
    | head h => exact .head h
    | tail h =>
      exact .tail ((ih (p ++ [i]) _ (fun h ↦ hx (List.cons_prefix_cons.mpr ⟨rfl, h⟩))).mpr h)

/-- A vertex outside the subtree compares the same way with every vertex in it. -/
theorem outside (x y : List I) (hx : ¬x <+: y) (u : List I) :
    letI := order key hi
    pt key y < pt key x ↔ pt key y < pt key (x ++ u) :=
  outsideAt key [] x y hx u

end TopologyByExample.Spaces.LotOrder
