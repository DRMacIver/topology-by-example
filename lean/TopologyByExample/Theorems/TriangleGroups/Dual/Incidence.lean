/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Boundary
import TopologyByExample.Theorems.TriangleGroups.Dual.Primitives
import Mathlib.Tactic.Abel

/-!
# The incidence sum at a vertex

A rotation orbit lists the even chambers at a vertex without repetition.
There is one incoming and one outgoing edge for each such chamber.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open Finset

variable {t : Signature}

/-- Even chambers around a vertex. -/
def around (d : t.D) (i : Fin 3) (k : ℕ) : t.D := d * t.rot i ^ k

private theorem around_mem (d e : t.D) (i : Fin 3) (h : orderOf (t.rot i) = t.n i) :
    vertex e.val i = vertex d.val i ↔ ∃ k ∈ range (t.n i), around d i k = e := by
  classical
  rw [eq_comm, vertex_eq, (finite_rot t i).mem_zpowers_iff_mem_range_orderOf, h,
    Finset.mem_image]
  simp only [around, eq_inv_mul_iff_mul_eq]

private theorem around_inj (d : t.D) (i : Fin 3) (h : orderOf (t.rot i) = t.n i) :
    Set.InjOn (around d i) (range (t.n i) : Set ℕ) := by
  intro k hk l hl e
  rw [← h] at hk hl
  exact pow_injOn_Iio_orderOf (Finset.mem_range.mp hk) (Finset.mem_range.mp hl)
    (mul_left_cancel e : t.rot i ^ k = t.rot i ^ l)

private theorem atom_around (d e : t.D) (i j : Fin 3) (h : orderOf (t.rot i) = t.n i) :
    ∑ k ∈ range (t.n i), atom (edge e.val j) (edge (around d i k).val j) =
      atom (vertex e.val i) (vertex d.val i) := by
  classical
  by_cases he : vertex e.val i = vertex d.val i
  · obtain ⟨k, hk, rfl⟩ := (around_mem d e i h).mp he
    rw [Finset.sum_eq_single_of_mem k hk, he]
    · simp only [atom, Finsupp.single_eq_same]
    intro l hl hne
    apply Finsupp.single_eq_of_ne
    intro he'
    apply hne
    apply around_inj d i h hl hk
    simpa only [edge_even] using congrArg Edge.pos he'
  · rw [atom_apply, ite_eq_right he]
    apply Finset.sum_eq_zero
    intro k hk
    apply Finsupp.single_eq_of_ne
    intro he'
    exact he ((around_mem d e i h).mpr ⟨k, hk, by
      simpa only [edge_even] using congrArg Edge.pos he'⟩)

private theorem atom_edge_other (a b : t.W) {i j : Fin 3} (h : i ≠ j) :
    atom (edge a i) (edge b j) = 0 :=
  Finsupp.single_eq_of_ne (fun e ↦ h (congrArg Edge.index e.symm))

private theorem atom_vertex_other (a b : t.W) {i j : Fin 3} (h : i ≠ j) :
    atom (vertex a i) (vertex b j) = 0 :=
  Finsupp.single_eq_of_ne (fun e ↦ h (congrArg Vertex.index e.symm))

private theorem d₁_atom_coeff (d e : t.D) (i j : Fin 3) (h : orderOf (t.rot i) = t.n i) :
    d₁ t (atom (edge e.val j)) (vertex d.val i) =
      ∑ k ∈ range (t.n i), (atom (edge e.val j) (edge (around d i k).val (i + 1)) -
        atom (edge e.val j) (edge (around d i k).val (i + 2))) := by
  rw [d₁_edge, Finsupp.sub_apply, sum_sub_distrib]
  rcases ((by decide : ∀ i j : Fin 3, j = i ∨ j = i + 1 ∨ j = i + 2) i j) with eij | rfl | rfl
  · subst j
    simp only [atom_vertex_other _ _ ((by decide : ∀ i : Fin 3, i + 2 ≠ i) i),
      atom_vertex_other _ _ ((by decide : ∀ i : Fin 3, i + 1 ≠ i) i),
      atom_edge_other _ _ ((by decide : ∀ i : Fin 3, i ≠ i + 1) i),
      atom_edge_other _ _ ((by decide : ∀ i : Fin 3, i ≠ i + 2) i), sum_const_zero]
  · rw [atom_around _ _ _ _ h, (by decide : ∀ i : Fin 3, i + 1 + 2 = i) i]
    simp only [atom_vertex_other _ _ ((by decide : ∀ i : Fin 3, i + 1 + 1 ≠ i) i),
      atom_edge_other _ _ ((by decide : ∀ i : Fin 3, i + 1 ≠ i + 2) i), sum_const_zero]
  · rw [atom_around _ _ _ _ h, (by decide : ∀ i : Fin 3, i + 2 + 1 = i) i]
    simp only [atom_vertex_other _ _ ((by decide : ∀ i : Fin 3, i + 2 + 2 ≠ i) i),
      atom_edge_other _ _ ((by decide : ∀ i : Fin 3, i + 2 ≠ i + 1) i), sum_const_zero]

theorem d₁_coeff (z : Ch (Edge t)) (d : t.D) (i : Fin 3) (h : orderOf (t.rot i) = t.n i) :
    d₁ t z (vertex d.val i) =
      ∑ k ∈ range (t.n i), (z (edge (around d i k).val (i + 1)) -
        z (edge (around d i k).val (i + 2))) := by
  induction z using chain_induction with
  | zero => simp
  | add x y hx hy =>
    simp only [map_add, Finsupp.add_apply, hx, hy]
    rw [← sum_add_distrib]
    exact Finset.sum_congr rfl fun _ _ ↦ (add_sub_add_comm _ _ _ _).symm
  | term a m =>
    induction a using edge_cases with
    | h e j =>
      simp only [map_smul, Finsupp.smul_apply, d₁_atom_coeff d e i j h, Finset.smul_sum, smul_sub]

end TopologyByExample.TriangleGroups.Dual
