/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Marking

/-!
# A quadrant specifies one incident face

The normal and two signs identify a face from a vertex. Conversely
the lattice coordinates of its lower corner recover both signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

open Function

variable {i j k : Axis} {x y : α} {d e : Dir} {t u : Bool} {b c : Bits}

/-- The directed quadrant at a vertex belonging to a face. -/
def represents (s : Steps α) (x : α) (d : Dir) (a : Entry α) : Prop :=
  ∃ k b, d = quad k b ∧ a = s.panel x k b

variable {a f : Entry α} {m : Mesh α}

theorem represents.isQuad (h : s.represents x d a) : IsQuad d := by
  obtain ⟨k, b, he, -⟩ := h
  exact ⟨k, b, he⟩

theorem represents.corner (h : s.represents x d a) : s.onFace x a := by
  obtain ⟨k, b, -, rfl⟩ := h
  exact panel_on ..

theorem represents.unique (h : s.represents x d a) (h' : s.represents x d f) : a = f := by
  obtain ⟨k, b, rfl, rfl⟩ := h
  obtain ⟨j, c, he, rfl⟩ := h'
  exact panel_congr _ _ he

theorem onFace.exists (h : s.onFace x a) : ∃ d, s.represents x d a := by
  obtain ⟨k, b, he⟩ := panel_of_on h
  exact ⟨_, _, _, rfl, he⟩

theorem represents.mem {r : Figures α} (h : s.represents x d a) (hl : Layout m s r) :
    r x d ↔ Layout.marks r a.1 a.2 := by
  obtain ⟨k, b, rfl, rfl⟩ := h
  exact hl.panel ..

theorem low_pos (h : m.Fits s) (hx : m.Room x) (ht : i ≠ j) (t u : Bool) :
    m.pos (s.low j u (s.low i t x)) i = m.pos x i - (if t then 0 else 1) := by
  have hi := congrFun (h.back hx i).2 i
  have hj := congrFun (h.back hx j).2 i
  have ha := (m.rev_link ..).mp (h.rev.pair hx.rev ht).1
  have he := congrFun ha.2 i
  rw [Pi.add_apply, basis_self] at hi
  rw [Pi.add_apply, basis_other ht, add_zero] at hj he
  cases t <;> cases u <;> simp only [low, Bool.false_eq_true, ↓reduceIte] <;> omega

theorem panel_sign (h : m.Fits s) (hx : m.Room x) (ht : Tri i j k)
    (he : s.panel x k b = s.panel x k c) : b i = c i := by
  rw [panel_eq h hx ht, panel_eq h hx ht, Prod.mk.injEq] at he
  have hv := congrArg (fun y ↦ m.pos y i) he.2
  rw [low_pos h hx ht.ij, low_pos h hx ht.ij] at hv
  split_ifs at hv <;> grind

theorem represents.direction (h : s.represents x d a) (h' : s.represents x e a)
    (hf : m.Fits s) (hx : m.Room x) : d = e := by
  obtain ⟨k, b, rfl, rfl⟩ := h
  obtain ⟨j, c, rfl, he⟩ := h'
  have ht : k = j := congrArg Prod.fst he
  subst j
  apply quad_congr
  intro i hi
  obtain ⟨l, hl, hl', -⟩ := Mesh.square_axes _ _ hi
  exact panel_sign hf hx ⟨hl.symm, hi, hl'⟩ he

end TopologyByExample.FixedPointIndex.Cubical.Steps
