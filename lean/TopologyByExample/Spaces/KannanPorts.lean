/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KannanUltrafilters
public import Mathlib.Data.List.Infix
public import Mathlib.Topology.Basic

/-!
# The two attachment maps for the Kannan–Rajagopalan space

Nodes are finite words in reverse chronological order. Each non-root node of an
even layer is assigned a row of children of an odd-layer node on either side.
Each generation in the even layer advances two generations in the odd layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.Kannan

/-- The descendants of a node are obtained by prepending letters. -/
abbrev Node := List D

/-- The tail of a letter after the row and tag. -/
abbrev Aux := (Finset ℕ × Finset (Finset ℕ)) × ℕ

/-- Each row has one child per branch. -/
abbrev Branch := Fin 3 × Aux

/-- A countably infinite set may be reindexed by any other such set. -/
def reindex (A B : Type) [Countable A] [Infinite A] [Countable B] [Infinite B] : A ≃ B :=
  Classical.choice (Cardinal.eq.mp ((mk_eq_aleph0 A).trans (mk_eq_aleph0 B).symm))

/-- Different directions have different tags on almost all first letters. -/
def tag (s : Bool) : Fin 3 := if s then 2 else 1

/-- A first-generation node on one side points to level one, on the other to level two. -/
def start (s : Bool) (d : D) : Node × ℕ :=
  let t := Equiv.swap 0 (tag s) d.2.1
  if s then
    let a := reindex Aux (Aux × D × ℕ) d.2.2
    ([a.2.1, (d.1, t, a.1)], a.2.2)
  else
    let a := reindex Aux (Aux × ℕ) d.2.2
    ([(d.1, t, a.1)], a.2)

/-- The child's row specifies a branch of the parent's assigned row. -/
def step (p : Node × ℕ) (d : D) : Node × ℕ :=
  let a := reindex Branch (D × ℕ) d.2
  (a.1 :: (p.2, reindex ℕ Branch d.1) :: p.1, a.2)

/-- A non-root node points to a row in a neighbouring layer. -/
def port (s : Bool) : Node → Node × ℕ
  | [] => ([], 0)
  | [d] => start s d
  | d :: a :: x => step (port s (a :: x)) d

theorem port_cons {s : Bool} {x : Node} (hx : x ≠ []) (d : D) :
    port s (d :: x) = step (port s x) d := by
  cases x with
  | nil => contradiction
  | cons => rfl

theorem port_length (s : Bool) (x : Node) (hx : x ≠ []) :
    (port s x).1.length + (if s then 0 else 1) = 2 * x.length := by
  induction x with
  | nil => contradiction
  | cons d x ih =>
    by_cases he : x = []
    · subst x
      cases s <;> rfl
    rw [port_cons he]
    have := ih he
    simp only [step, List.length_cons]
    omega

private theorem start_inj (s : Bool) : Function.Injective (start s) := by
  rintro ⟨i, t, a⟩ ⟨j, u, b⟩
  cases s <;> simp only [start, Bool.false_eq_true, ↓reduceIte, Prod.mk.injEq,
    List.cons.injEq, and_true, Equiv.apply_eq_iff_eq] <;> intro h
  · have hab : reindex Aux (Aux × ℕ) a = reindex Aux (Aux × ℕ) b :=
      Prod.ext h.1.2.2 h.2
    exact ⟨h.1.1, h.1.2.1, (reindex _ _).injective hab⟩
  · have hab : reindex Aux (Aux × D × ℕ) a = reindex Aux (Aux × D × ℕ) b :=
      Prod.ext h.1.2.2.2 (Prod.ext h.1.1 h.2)
    exact ⟨h.1.2.1, h.1.2.2.1, (reindex _ _).injective hab⟩

private theorem step_inj {p q : Node × ℕ} {d e : D} (h : step p d = step q e) :
    p = q ∧ d = e := by
  simp only [step, Prod.mk.injEq, List.cons.injEq, Equiv.apply_eq_iff_eq] at h
  exact ⟨Prod.ext h.1.2.2 h.1.2.1.1,
    Prod.ext h.1.2.1.2 ((reindex _ _).injective (Prod.ext h.1.1 h.2))⟩

/-- Each row has at most one owner on its side. -/
theorem port_injective (s : Bool) : Function.Injective (port s) := by
  intro x
  induction x with
  | nil =>
    rintro (_ | ⟨d, y⟩) h
    · rfl
    have := port_length s (d :: y) (by simp)
    rw [← h] at this
    simp only [port, List.length_cons, List.length_nil] at this
    split at this <;> omega
  | cons d x ih =>
    intro y h
    have hx := port_length s (d :: x) (by simp)
    rw [h] at hx
    cases y with
    | nil =>
      simp only [port, List.length_cons, List.length_nil] at hx
      split at hx <;> omega
    | cons e y =>
      have hy := port_length s (e :: y) (by simp)
      have he : x.length = y.length := by simp only [List.length_cons] at hx hy; omega
      by_cases ha : x = []
      · subst x
        have : y = [] := List.length_eq_zero_iff.mp he.symm
        subst y
        exact congrArg (fun a ↦ [a]) (start_inj s h)
      have hb : y ≠ [] := fun h ↦ ha (List.length_eq_zero_iff.mp (by rw [he, h]; rfl))
      rw [port_cons ha, port_cons hb] at h
      exact congrArg₂ List.cons (step_inj h).2 (ih (step_inj h).1)

/-- Odd and positive even levels belong to opposite sides. -/
theorem port_parity (s : Bool) {x : Node} (hx : x ≠ []) :
    (port s x).1.length % 2 = if s then 0 else 1 := by
  have := port_length s x hx
  cases s <;> simp at * <;> omega

theorem port_ne_nil (s : Bool) {x : Node} (hx : x ≠ []) : (port s x).1 ≠ [] := by
  have hh := port_length s x hx
  intro he
  rw [he, List.length_nil] at hh
  have : 0 < x.length := List.length_pos_iff.mpr hx
  split at hh <;> omega

private theorem reach_one (d : D) (r : ℕ) : ∃ a, start false a = ([d], r) := by
  refine ⟨(d.1, Equiv.swap 0 (tag false) d.2.1, (reindex Aux (Aux × ℕ)).symm (d.2.2, r)), ?_⟩
  simp [start]

private theorem reach_two (d e : D) (r : ℕ) : ∃ a, start true a = ([d, e], r) := by
  refine ⟨(e.1, Equiv.swap 0 (tag true) e.2.1,
    (reindex Aux (Aux × D × ℕ)).symm (e.2.2, d, r)), ?_⟩
  simp [start]

/-- Every row at the appropriate positive level is assigned. -/
theorem reach (s : Bool) (y : Node) (r : ℕ) (hy : y ≠ [])
    (hp : y.length % 2 = if s then 0 else 1) :
    ∃ x : Node, x ≠ [] ∧ port s x = (y, r) := by
  match y with
  | [] => contradiction
  | [d] =>
    cases s with
    | true => simp at hp
    | false =>
      obtain ⟨a, ha⟩ := reach_one d r
      exact ⟨[a], by simp, ha⟩
  | [d, e] =>
    cases s with
    | false => simp at hp
    | true =>
      obtain ⟨a, ha⟩ := reach_two d e r
      exact ⟨[a], by simp, ha⟩
  | d :: (n, b) :: a :: y =>
    obtain ⟨x, hx, he⟩ := reach s (a :: y) n (by simp) (by
      simp only [List.length_cons] at hp ⊢
      omega)
    refine ⟨((reindex ℕ Branch).symm b, (reindex Branch (D × ℕ)).symm (d, r)) :: x,
      by simp, ?_⟩
    rw [port_cons hx, he]
    simp [step]

end TopologyByExample.Kannan
