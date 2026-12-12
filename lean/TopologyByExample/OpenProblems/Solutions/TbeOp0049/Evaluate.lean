/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Homotopy

/-!
# Evaluating product chains

Evaluate simultaneous tuples using the two projections of the simplex on pairs
of vertices. A continuous map from a union of squares can be used whenever the
two input simplices have a common label.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Convexity
open Tate (F)

variable {α β ι X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Continuous map of simplices induced by a function on vertices. -/
def induced (f : α → β) : C(StdSimplex ℝ α, StdSimplex ℝ β) :=
  ⟨StdSimplex.map f, StdSimplex.continuous_map ℝ _⟩

/-- Evaluate a tuple in a simplex with an arbitrary vertex set. -/
def value (σ : C(StdSimplex ℝ α, Y)) (s : Face α) : Sx Y :=
  ⟨dim s, σ.comp (induced (unpack s))⟩

@[simp]
theorem value_pack (σ : C(StdSimplex ℝ α, Y)) (n : ℕ) (u : Fin (n + 1) → α) :
    value σ (pack n u) = ⟨n, σ.comp (induced u)⟩ := by
  let f : (Σ k : ℕ, Fin (k + 1) → α) → Sx Y :=
    fun p ↦ ⟨p.1, σ.comp (induced p.2)⟩
  exact congrArg f (unpack_pack n u)

theorem value_change (σ : C(StdSimplex ℝ β, Y)) (u : α → β) (s : Face α) :
    value σ (changeVerts u s) = value (σ.comp (induced u)) s := by
  rw [← pack_unpack s, changeVerts_pack, value_pack, value_pack]
  congr 1
  ext x
  simp [induced, StdSimplex.map_comp]

/-- Boundary of an evaluated tuple. -/
theorem bd_value (σ : C(StdSimplex ℝ α, Y)) (s : Face α) :
    bd (value σ s) = push (value σ) (boundaryGen s) := by
  have h (m : ℕ) (u : Fin (m + 1) → α) :
      bd (value σ (pack m u)) = push (value σ) (boundaryGen (pack m u)) := by
    have he : changeVerts u (top m) = pack m u := by simp [top]
    rw [value_pack]
    conv_rhs => rw [← he, ← push_boundaryGen, push_push]
    simp only [bd, Function.comp_def, value_change]
    rfl
  simpa using h (dim s) (unpack s)

/-- Evaluation against a singular cochain. -/
def test (a : Sx Y → F) (σ : C(StdSimplex ℝ α, Y)) := form (a ∘ value σ)

theorem test_push (a : Sx Y → F) (σ : C(StdSimplex ℝ β, Y)) (u : α → β)
    (c : Chains (Face α)) :
    test a σ (push (changeVerts u) c) = test a (σ.comp (induced u)) c := by
  simp only [test, form_push, Function.comp_def, value_change]

theorem test_bd {a : Sx Y → F} (ha : ∀ i, (sing Y).d a i = 0)
    (σ : C(StdSimplex ℝ α, Y)) (c : Chains (Face α)) :
    test a σ (boundary α c) = 0 := by
  refine chainsInduction (P := fun x ↦ test a σ (boundary α x) = 0) c (by simp)
    (fun x y hx hy ↦ by simp [hx, hy]) ?_
  intro s
  have h : form a (bd (value σ s)) = 0 := ha _
  rw [bd_value, form_push] at h
  rw [boundary, extend_gen]
  exact h

/-- All pairs of parameters of the two simplices give points of the specified union. -/
def Legal (A : ι → Set X) (i j : Sx X) : Prop :=
  ∀ x y, (i.2 x, j.2 y) ∈ Squares A

variable {A : ι → Set X} {i j : Sx X}

theorem legal_patch {r : ι} (hi : i ∈ patch (A r)) (hj : j ∈ patch (A r)) :
    Legal A i j :=
  fun _ _ ↦ ⟨r, hi (Set.mem_range_self _), hj (Set.mem_range_self _)⟩

theorem Legal.symm (h : Legal A i j) : Legal A j i := by
  intro x y
  obtain ⟨r, ha, hb⟩ := h y x
  exact ⟨r,hb,ha⟩

theorem Legal.change (h : Legal A i j) {p q : ℕ}
    (u : Fin (p + 1) → Fin (i.1 + 1)) (v : Fin (q + 1) → Fin (j.1 + 1)) :
    Legal A ⟨p, i.2.comp (induced u)⟩ ⟨q, j.2.comp (induced v)⟩ :=
  fun x y ↦ h (induced u x) (induced v y)

/-- The continuous map on the simplex whose vertices are ordered pairs. -/
def onPair (m : C(Squares A, Y)) (h : Legal A i j) :
    C(StdSimplex ℝ (Fin (i.1 + 1) × Fin (j.1 + 1)), Y) :=
  m.comp ⟨fun x ↦ ⟨(i.2 (induced Prod.fst x), j.2 (induced Prod.snd x)), h _ _⟩,
    by fun_prop⟩

theorem onPair_change (m : C(Squares A, Y)) (h : Legal A i j) {p q : ℕ}
    (u : Fin (p + 1) → Fin (i.1 + 1)) (v : Fin (q + 1) → Fin (j.1 + 1)) :
    (onPair m h).comp (induced (Prod.map u v)) = onPair m (h.change u v) := by
  ext x
  apply congrArg m
  apply Subtype.ext
  simp [induced, StdSimplex.map_map]

theorem onPair_swap (m : C(Squares A, Y))
    (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q) (h : Legal A i j) :
    (onPair m h).comp (induced Prod.swap) = onPair m h.symm := by
  ext x
  apply hm
  simp [induced, StdSimplex.map_map]

theorem onPair_diag (m : C(Squares A, Y)) (g : C(X, Y))
    (hg : ∀ x (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x) (h : Legal A i i) :
    (onPair m h).comp (induced fun v : Fin (i.1 + 1) ↦ (v, v)) = g.comp i.2 := by
  ext x
  simp [onPair, induced, StdSimplex.map_map, hg,
    show (fun y : Fin (i.1 + 1) ↦ y) = id from rfl]

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal
