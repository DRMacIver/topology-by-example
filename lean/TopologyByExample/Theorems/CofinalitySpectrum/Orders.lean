/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Language

/-!
# Discrete pseudofinite orders and word extension

Pseudofiniteness alone supplies immediate predecessors and successors. A one-step extension
may therefore be specified in terms of the least greater length.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

universe v

namespace Language

variable {A : Type v} {X : A → Type u} {M : Language X} {a : A}

variable [∀ i, LinearOrder (X i)] [∀ i, BoundedOrder (X i)]

/-- The part of enough set theory for trees that is needed for the spectrum theorem.
Only nontrivial orders are indexed. The word order is agreement on initial segments. -/
structure ESTT (M : Language X) : Prop where
  /-- Every definable nonempty subset of a distinguished order has endpoints. -/
  finite : M.Pseudofinite
  /-- All chosen ceilings are nonstandard. -/
  infinite : ∀ a, (Iic (M.d a)).Infinite
  /-- There is an empty word in each tree. -/
  empty : ∀ a, ∃ w : M.W a, M.len w = ⊥
  /-- Lengths do not exceed the ceiling. -/
  bound : ∀ {a}, ∀ w : M.W a, M.len w ≤ M.d a
  /-- A word below the ceiling can be extended by any one symbol. -/
  append : ∀ {a}, ∀ w : M.W a, M.len w < M.d a → ∀ x : X a,
    ∃ z : M.W a, M.len w < M.len z ∧ (∀ b > M.len w, M.len z ≤ b) ∧
      (∀ i < M.len w, M.read z i = M.read w i) ∧ M.read z (M.len w) = x

theorem Pseudofinite.pred (h : M.Pseudofinite) (b : X a) (hb : ⊥ < b) :
    ∃ c < b, ∀ i < b, i ≤ c := by
  have hd : M.Definable a (Iio b) :=
    Form.lt (Expr.var (s := .point a)) (Expr.param (s := .point a) b)
  obtain ⟨c, hc, hmax⟩ := (h a _ hd ⟨⊥, hb⟩).2
  exact ⟨c, hc, fun _ hi ↦ hmax hi⟩

omit [∀ i, BoundedOrder (X i)] in
theorem Pseudofinite.succ (h : M.Pseudofinite) {b d : X a} (hb : b < d) :
    ∃ c > b, ∀ i > b, c ≤ i := by
  have hd : M.Definable a (Ioi b) :=
    Form.lt (Expr.param (s := .point a) b) Expr.var
  obtain ⟨c, hc, hmin⟩ := (h a _ hd ⟨d, hb⟩).1
  exact ⟨c, hc, fun _ hi ↦ hmin hi⟩

end Language

end TopologyByExample.CofinalitySpectrum
