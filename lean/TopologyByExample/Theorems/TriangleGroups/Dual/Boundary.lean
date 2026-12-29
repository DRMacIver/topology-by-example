/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Faces
public import TopologyByExample.Theorems.TriangleGroups.Dual.Chains
import Mathlib.Tactic.Abel

/-!
# The integral chain complex of one triangle tiling

Orient each triangle in the cyclic order of the labels. The two
coefficients incident with an edge then add in the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

variable {t : Signature}

/-- The endpoints in cyclic order. -/
def d₁ (t : Signature) : Ch (Edge t) →ₗ[ℤ] Ch (Vertex t) :=
  lin fun e ↦ atom (vertex e.pos.val (e.index + 2)) - atom (vertex e.pos.val (e.index + 1))

/-- The three sides in cyclic order. -/
def d₂ (t : Signature) : Ch t.W →ₗ[ℤ] Ch (Edge t) :=
  lin fun w ↦ atom (edge w 0) + atom (edge w 1) + atom (edge w 2)

@[simp] theorem d₁_edge (w : t.W) (i : Fin 3) :
    d₁ t (atom (edge w i)) = atom (vertex w (i + 2)) - atom (vertex w (i + 1)) := by
  rw [d₁, lin_atom]
  change atom (vertex (pos w i).val (i + 2)) - atom (vertex (pos w i).val (i + 1)) = _
  rcases pos_cases w i with h | h
  · rw [h]
  · rw [h, vertex_step _ _ _ ((by decide : ∀ i : Fin 3, i + 2 ≠ i) i),
      vertex_step _ _ _ ((by decide : ∀ i : Fin 3, i + 1 ≠ i) i)]

@[simp] theorem d₂_atom (w : t.W) :
    d₂ t (atom w) = atom (edge w 0) + atom (edge w 1) + atom (edge w 2) :=
  lin_atom _ _

theorem d₁_d₂ (z : Ch t.W) : d₁ t (d₂ t z) = 0 := by
  induction z using chain_induction with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, zero_add]
  | term w k =>
    rw [map_smul, map_smul, d₂_atom, map_add, map_add, d₁_edge, d₁_edge, d₁_edge]
    change k • (atom (vertex w 2) - atom (vertex w 1) +
      (atom (vertex w 0) - atom (vertex w 2)) +
      (atom (vertex w 1) - atom (vertex w 0))) = 0
    abel_nf

theorem aug_d₁ (z : Ch (Edge t)) : aug _ (d₁ t z) = 0 := by
  induction z using chain_induction with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, zero_add]
  | term e k => simp [d₁]

theorem edge_eq (v w : t.W) (i : Fin 3) :
    edge v i = edge w i ↔ v = w ∨ v = w * t.s i := by
  refine ⟨fun h ↦ ?_, ?_⟩
  · have he : (pos v i).val = (pos w i).val := congrArg (fun e ↦ e.pos.val) h
    rcases pos_cases v i with a | a <;> rcases pos_cases w i with b | b <;>
      rw [a, b] at he
    · exact Or.inl he
    · exact Or.inr he
    · exact Or.inr (by rw [← he, t.cancel'])
    · exact Or.inl (mul_right_cancel he)
  · rintro (rfl | rfl)
    · rfl
    · exact edge_step _ _

private theorem edge_atom (v w : t.W) (i : Fin 3) :
    atom (edge v i) (edge w i) = atom v w + atom v (w * t.s i) := by
  classical
  have hs : w ≠ w * t.s i := by
    intro hw
    have e := congrArg t.parity (mul_left_cancel ((mul_one w).trans hw))
    simp at e
  rw [atom_apply, atom_apply, atom_apply, edge_eq]
  by_cases h : v = w
  · simp [h, hs]
  · simp [h]

private theorem other_atom (v w : t.W) {i j : Fin 3} (h : i ≠ j) :
    atom (edge v i) (edge w j) = 0 :=
  Finsupp.single_eq_of_ne (fun e ↦ h (congrArg Edge.index e.symm))

theorem d₂_coeff (z : Ch t.W) (w : t.W) (i : Fin 3) :
    d₂ t z (edge w i) = z w + z (w * t.s i) := by
  induction z using chain_induction with
  | zero => simp
  | add x y hx hy =>
    simp only [map_add, Finsupp.add_apply, hx, hy]
    abel
  | term v k =>
    simp only [map_smul, d₂_atom, Finsupp.smul_apply, Finsupp.add_apply, ← smul_add]
    rw [← edge_atom v w i]
    fin_cases i <;>
      simp (disch := decide) only [other_atom, zero_add, add_zero] <;> rfl

theorem d₂_injective [Infinite t.W] : Function.Injective (d₂ t) := by
  refine (injective_iff_map_eq_zero _).mpr fun z hz ↦ ?_
  have rev (w i) : z w + z (w * t.s i) = 0 := by rw [← d₂_coeff, hz]; rfl
  have const (w : t.W) : z w = 0 ↔ z 1 = 0 := by
    induction w using t.matrix.toCoxeterSystem.simple_induction_right with
    | one => rfl
    | mul_simple_right w i ih =>
      have e := eq_neg_of_add_eq_zero_left (rev w i)
      rw [← ih, e, neg_eq_zero]
      rfl
  obtain ⟨x, hx⟩ := Infinite.exists_notMem_finset z.support
  have h₁ := (const x).mp (Finsupp.notMem_support_iff.mp hx)
  exact Finsupp.ext fun w ↦ (const w).mpr h₁

end TopologyByExample.TriangleGroups.Dual
