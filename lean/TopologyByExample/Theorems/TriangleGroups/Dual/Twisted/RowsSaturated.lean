/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.PrismLift
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.EdgesLift

/-!
# Torsion-free horizontal quotients

An integral coefficient module for the triangle group is pulled back
by a surjection independent of its kernel centralizers. Norm,
coinvariant and fixed-vector conditions give saturated horizontal
boundaries in every degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Product

variable {t u : Signature} [Infinite t.W] [Infinite u.W] {G A : Type} [Group G]
  [AddCommGroup A] (R : Diagram t u G) {a : Rep G A}

section Top

variable [Finite (Orbits G (R.rows.B 4))]

theorem chamber_zero (h : NoFixed a) (z : Row R 4 A) (hz : differential R.rows a 3 z = 0) :
    z = 0 := by
  let p (w : t.W × u.W) := phase w.1 w.2 • rowValue R a 4 w z
  have left (x y i) : p (x, y) = p (x * t.s i, y) := by
    have he := rowValue_D₄_i12 R a z x y i
    rw [hz, map_zero, eq_comm, add_eq_zero_iff_eq_neg] at he
    dsimp only [p]
    rw [he, phase_left, neg_smul, smul_neg]
  have right (x y j) : p (x, y) = p (x, y * u.s j) := by
    have he := rowValue_D₄_i21 R a z x y j
    rw [hz, map_zero, eq_comm, add_eq_zero_iff_eq_neg] at he
    dsimp only [p]
    rw [he, phase_right, neg_smul, smul_neg]
  have zero : p (1, 1) = 0 := by
    apply h
    intro g
    refine Eq.trans ?_ (chamber_constant p left right ((R.a g).val * 1, (R.b g).val * 1))
    simp only [p, phase, sign_translate, map_smul]
    exact congrArg (_ • ·) (read_smul a (S := R.rows.B 4) g (1, 1) z).symm
  apply read_ext a
  rintro ⟨x, y⟩
  have he := congrArg (phase x y • ·) ((chamber_constant p left right (x, y)).trans zero)
  dsimp only [p] at he
  rw [phase_cancel, smul_zero] at he
  rw [map_zero]
  exact he

theorem chamber_saturated [Module.IsTorsionFree ℤ A] (h : ∀ m, NoFixed (reduced a m)) :
    Saturated (differential R.rows a 3) := by
  apply saturated_by_cycles
  intro m _ x hx
  rw [← vertical_reduce, differential, (compatible R.rows _).commute (reduce_equivariant a m)] at hx
  refine ⟨0, map_zero _, ?_⟩
  rw [map_zero, ← vertical_reduce]
  exact chamber_zero R (h m) _ hx

end Top

/-- The four horizontal boundary maps have saturated images. -/
theorem rows_saturated [Module.Free ℤ A] {v : Signature} {b : Rep v.D A} {p : G →* v.D}
    (ht : ∀ i, orderOf (t.rot i) = t.n i) (hu : ∀ i, orderOf (u.rot i) = u.n i)
    (hf : ∀ n, Finite (Orbits G (R.rows.B n))) (hp : Function.Surjective p)
    (hi : Independent p b) (h : Conditions b) (n) :
    Saturated (differential R.rows (b.comp p) n) := by
  match n with
  | 0 =>
    exact saturated_surjective (vertex_surjective R.rows (NoCoinvariants.pre h.coinvariants hp))
  | 1 => exact edge_saturated R.rows (h.lifts_dual_pre hp hi)
  | 2 => exact prism_saturated _ R ht hu (h.lifts_pre hp hi)
  | 3 =>
    refine chamber_saturated R (fun m x hx ↦ h.fixed m x ?_)
    intro g
    obtain ⟨k, rfl⟩ := hp g
    exact hx k
  | n + 4 =>
    have : IsEmpty (Orbits G (R.rows.B (n + 5))) := R.empty_cells (n + 5) (by omega)
    intro m hm x y hy
    have he : y = 0 := Subsingleton.elim _ _
    rw [he, map_zero, eq_comm, smul_eq_zero_iff_right hm] at hy
    exact ⟨0, by rw [map_zero, hy]⟩

assert_standard_axioms rows_saturated

end TopologyByExample.TriangleGroups.Dual.Twisted
