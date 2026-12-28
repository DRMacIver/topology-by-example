/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Query
public import Mathlib.Data.List.Shortlex
public import Mathlib.Order.Prod.Lex.Basic

/-!
# Well-ordering finite lists of ordinals

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

/-- A tuple, ordered by length and then lexicographically. -/
@[ext]
structure Tuple (L : Type) where
  /-- The entries in their given order. -/
  entries : List L

namespace Tuple

variable {L : Type} [LinearOrder L]

/-- Shortlex comparison key. -/
def key (t : Tuple L) : ℕ ×ₗ List L := toLex (t.entries.length, t.entries)

instance : LinearOrder (Tuple L) :=
  LinearOrder.lift' key (fun _ _ h ↦ Tuple.ext (congrArg Prod.snd (toLex.injective h)))

theorem lt_iff (s t : Tuple L) :
    s < t ↔ List.Shortlex (· < ·) s.entries t.entries := by
  change key s < key t ↔ _
  rw [key, key, Prod.Lex.toLex_lt_toLex, List.shortlex_def]
  exact or_congr Iff.rfl (and_congr Iff.rfl (List.lt_iff_lex_lt _ _))

instance [WellFoundedLT L] : WellFoundedLT (Tuple L) :=
  Subrelation.wf (fun {a b} ↦ (lt_iff a b).mp)
    (InvImage.wf Tuple.entries (List.Shortlex.wf wellFounded_lt))

theorem lex_head {x y : L} {s t : List L} :
    List.Lex (· < ·) (x :: s) (y :: t) ↔ x < y ∨ x = y ∧ List.Lex (· < ·) s t := by
  constructor
  · intro h
    cases h with
    | rel h => exact .inl h
    | cons h => exact .inr ⟨rfl, h⟩
  · rintro (h | ⟨rfl, h⟩)
    · exact .rel h
    · exact .cons h

theorem map_lt_map {K : Type} [LinearOrder K] {f : L → K} {s t : List L}
    (h : ∀ x ∈ s, ∀ y ∈ t, (f x < f y ↔ x < y) ∧ (f x = f y ↔ x = y)) :
    (⟨s.map f⟩ : Tuple K) < ⟨t.map f⟩ ↔ (⟨s⟩ : Tuple L) < ⟨t⟩ := by
  simp only [lt_iff, List.shortlex_def, List.length_map]
  apply or_congr Iff.rfl
  apply and_congr Iff.rfl
  induction s generalizing t with
  | nil => cases t <;> simp
  | cons x s ih =>
    cases t with
    | nil => simp
    | cons y t =>
      have hxy := h x List.mem_cons_self y List.mem_cons_self
      have hst := ih (t := t) (fun a ha b hb ↦
        h a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb))
      simp only [List.map_cons, lex_head, hxy.1, hxy.2, hst]

end Tuple

end TopologyByExample.Approachability
