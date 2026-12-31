/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlagConeAxes
import Mathlib.Tactic.FinCases

/-!
# Checking an edge subdivision description of an octahedral link

Use a finite list of vertex labels. At each step the deleted vertex is
checked against the common neighbours of the ends of the restored edge.
An octahedral graph at the end identifies the initial cone with real
three-space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.FlagCone

variable {α : Type*} [DecidableEq α]

/-- The relation defined by a Boolean table of compatible pairs. -/
def rel (E : α → α → Bool) (a b : α) := E a b = true

/-- Verify the local change at one vertex. -/
def stepOK (vs : List α) (E : α → α → Bool) (i x y : α) : Bool :=
  x != i && y != i && E i i && E x x && E y y && !E x y &&
    vs.all fun a ↦ (a == i) || (E i a == (a == x || a == y || E x a && E y a))

/-- Update the compatibility relation without changing the vertex type. -/
def step (E : α → α → Bool) (i x y a b : α) : Bool :=
  a != i && b != i && (E a b || (a == x && b == y) || (a == y && b == x))

theorem step_rel (E : α → α → Bool) (i x y : α) :
    rel (step E i x y) = join (rel E) i x y := by
  funext a b
  simp only [rel, step, join, Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq,
    and_assoc, or_assoc]

variable {vs : List α} {E : α → α → Bool}

theorem step_sound (full : ∀ a, a ∈ vs) {i x y : α} (h : stepOK vs E i x y = true) :
    Subdivides (rel E) i x y := by
  simp only [stepOK, Bool.and_eq_true, bne_iff_ne, Bool.not_eq_true', List.all_eq_true] at h
  rcases h with ⟨⟨⟨⟨⟨⟨hx, hy⟩, hi⟩, hxx⟩, hyy⟩, hxy⟩, hn⟩
  refine ⟨hx, hy, ⟨hi, hxx, hyy⟩, by simp [rel, hxy], fun a ha ↦ ?_⟩
  have hh := hn a (full a)
  rw [Bool.or_eq_true, beq_iff_eq, or_iff_right ha, beq_iff_eq] at hh
  simp only [rel, hh, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, or_assoc]

/-- Six signed coordinate directions. -/
def labels : List (Fin 3 × Bool) :=
  [(0, false), (0, true), (1, false), (1, true), (2, false), (2, true)]

private theorem mem_labels (i : Fin 3 × Bool) : i ∈ labels := by
  obtain ⟨j, s⟩ := i
  fin_cases j <;> cases s <;> decide

/-- Check the remaining vertices against the octahedron. -/
def octahedron (vs : List α) (E : α → α → Bool) (q : Fin 3 × Bool → α) : Bool :=
  (labels.all fun a ↦ labels.all fun b ↦
    ((q a != q b) || a == b) && (E (q a) (q b) == (a.1 != b.1 || a.2 == b.2))) &&
    (vs.all fun x ↦ !E x x || labels.any fun a ↦ q a == x)

theorem octahedron_sound (full : ∀ a, a ∈ vs) {q : Fin 3 × Bool → α}
    (h : octahedron vs E q = true) : Axes (rel E) q := by
  simp only [octahedron, Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true,
    bne_iff_ne, beq_iff_eq, Bool.not_eq_true', List.any_eq_true] at h
  constructor
  · exact fun {a b} hq ↦ (h.1 a (mem_labels a) b (mem_labels b)).1.resolve_left
      (fun hn ↦ hn hq)
  · intro a ha
    obtain ⟨i, _, hi⟩ := (h.2 a (full a)).resolve_left (by simp [show E a a = true from ha])
    exact ⟨i, hi⟩
  · intro a b
    simp only [rel, (h.1 a (mem_labels a) b (mem_labels b)).2,
      Bool.or_eq_true, bne_iff_ne, beq_iff_eq]

/-- Read a sequence of triples (subdividing vertex, first endpoint, second endpoint). -/
def check (vs : List α) (q : Fin 3 × Bool → α) (E : α → α → Bool) :
    List (α × α × α) → Bool
  | [] => octahedron vs E q
  | (i, x, y) :: t => stepOK vs E i x y && check vs q (step E i x y) t

/-- Each accepted reduction gives a Euclidean chart for the original cone. -/
theorem check_sound (full : ∀ a, a ∈ vs) {q : Fin 3 × Bool → α} {l : List (α × α × α)}
    (s : ∀ ⦃a b⦄, rel E a b → rel E b a) (h : check vs q E l = true) :
    Nonempty (Cone (rel E) ≃ₜ (Fin 3 → ℝ)) := by
  induction l generalizing E with
  | nil => exact ⟨(octahedron_sound full (q := q) h).homeomorph⟩
  | cons t l ih =>
    obtain ⟨i, x, y⟩ := t
    rw [check, Bool.and_eq_true] at h
    have e := (step_sound full h.1).homeomorph s
    obtain ⟨g⟩ := ih (E := step E i x y) (by rw [step_rel]; exact join_symm s) h.2
    rw [step_rel] at g
    exact ⟨e.trans g⟩

end TopologyByExample.FlagCone
