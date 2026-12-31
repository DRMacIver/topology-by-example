/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Signature
public import Mathlib.GroupTheory.Coset.Defs
public import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Group

/-!
# Edges and vertices of the triangle tiling

An edge is indexed by its wall number and the even chamber incident
with it. The vertices of each type are the cosets of its rotation
subgroup in the even subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open Subgroup

/-- A labelled edge of a triangle. -/
structure Edge (t : Signature) where
  /-- The wall label. -/
  index : Fin 3
  /-- The even incident chamber. -/
  pos : t.D

/-- A vertex of the tiling. -/
structure Vertex (t : Signature) where
  /-- The type of the vertex. -/
  index : Fin 3
  /-- The coset of the even incident chambers. -/
  chambers : t.D ⧸ zpowers (t.rot index)

variable {t : Signature}

theorem parity_neg {w : t.W} (hw : t.parity w ≠ 1) : t.parity w = -1 :=
  (Int.units_eq_one_or _).resolve_left hw

theorem parity_even (d : t.D) : t.parity d.val = 1 := d.property

/-- The even chamber incident with the wall numbered `i`. -/
def pos (w : t.W) (i : Fin 3) : t.D :=
  if h : t.parity w = 1 then ⟨w, h⟩
  else ⟨w * t.s i, by simp [Signature.D, MonoidHom.mem_ker, parity_neg h]⟩

@[simp] theorem pos_even (d : t.D) (i : Fin 3) : pos d.val i = d :=
  Subtype.ext <| by simp [pos, parity_even]

@[simp] theorem pos_step (w : t.W) (i : Fin 3) : pos (w * t.s i) i = pos w i := by
  apply Subtype.ext
  by_cases h : t.parity w = 1
  · simp [pos, h]
  · simp [pos, parity_neg h]

theorem pos_cases (w : t.W) (i : Fin 3) :
    (pos w i).val = w ∨ (pos w i).val = w * t.s i := by
  by_cases h : t.parity w = 1 <;> simp [pos, h]

theorem pos_mul (d : t.D) (w : t.W) (i : Fin 3) :
    pos (d.val * w) i = d * pos w i := by
  apply Subtype.ext
  simp only [pos, map_mul, parity_even, one_mul]
  split <;> simp only [Subgroup.coe_mul, mul_assoc]

/-- The edge of a given chamber on the specified wall. -/
def edge (w : t.W) (i : Fin 3) : Edge t := ⟨i, pos w i⟩

/-- The vertex of a given type of a chamber. -/
def vertex (w : t.W) (i : Fin 3) : Vertex t :=
  ⟨i, QuotientGroup.mk (pos w (i + 1))⟩

@[simp] theorem edge_step (w : t.W) (i : Fin 3) : edge (w * t.s i) i = edge w i := by
  simp only [edge, pos_step]

@[simp] theorem edge_even (d : t.D) (i : Fin 3) : edge d.val i = ⟨i, d⟩ := by
  simp only [edge, pos_even]

@[simp] theorem vertex_even (d : t.D) (i : Fin 3) :
    vertex d.val i = ⟨i, QuotientGroup.mk d⟩ := by
  simp only [vertex, pos_even]

theorem edge_cases {P : Edge t → Prop} (h : ∀ (d : t.D) i, P (edge d.val i)) (e : Edge t) :
    P e := by
  obtain ⟨i, d⟩ := e
  simpa only [edge_even] using h d i

theorem vertex_cases {P : Vertex t → Prop} (h : ∀ (d : t.D) i, P (vertex d.val i))
    (v : Vertex t) : P v := by
  obtain ⟨i, q⟩ := v
  induction q using QuotientGroup.induction_on with
  | _ d => simpa only [vertex_even] using h d i

theorem pos_coset (w : t.W) (i : Fin 3) :
    (QuotientGroup.mk (pos w (i + 1)) : t.D ⧸ zpowers (t.rot i)) =
      QuotientGroup.mk (pos w (i + 2)) := by
  by_cases h : t.parity w = 1
  · simp [pos, h]
  · have he : pos w (i + 2) = pos w (i + 1) * t.rot i := by
      apply Subtype.ext
      simp [pos, h, Signature.rot, mul_assoc]
    rw [he, QuotientGroup.mk_mul_of_mem _ (Subgroup.mem_zpowers _)]

theorem vertex_step (w : t.W) (i j : Fin 3) (ne : i ≠ j) :
    vertex (w * t.s j) i = vertex w i := by
  have h : j = i + 1 ∨ j = i + 2 := (by decide :
    ∀ i j : Fin 3, i ≠ j → j = i + 1 ∨ j = i + 2) i j ne
  rcases h with rfl | rfl
  · simp only [vertex, pos_step]
  · unfold vertex
    rw [pos_coset, pos_step, ← pos_coset]

theorem vertex_rot (d : t.D) (i : Fin 3) :
    vertex (d * t.rot i).val i = vertex d.val i := by
  rw [vertex_even, vertex_even, QuotientGroup.mk_mul_of_mem _ (Subgroup.mem_zpowers _)]

theorem vertex_eq {a b : t.D} {i : Fin 3} :
    vertex a.val i = vertex b.val i ↔ a⁻¹ * b ∈ zpowers (t.rot i) := by
  simp [QuotientGroup.eq]

end TopologyByExample.TriangleGroups.Dual
