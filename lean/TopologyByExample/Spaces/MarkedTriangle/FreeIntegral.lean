/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.PrismCycles
public import TopologyByExample.Spaces.MarkedTriangle.Cancellation

/-!
# Higher integral homology without a perfect group hypothesis

A top cycle modulo an integer is specified by its coefficient on the
identity chamber. Hence it lifts to an integral cycle, giving torsion
freeness in degree three. In degree two the same conclusion follows
when characters into cyclic groups lift to the integers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

open Product

variable {t u : Signature} {G : Type} [Group G] (R : Diagram t u G)

theorem lift_top (fin : R.Cocompact) (m : ℕ) : R.LiftCycles 3 m := by
  intro z h
  obtain ⟨a, ha⟩ := R.degree_surjective fin (R.read 4 z (1, 1))
  have hy : R.projectCells 3 (D₄ t u a.val) = 0 := (R.cycle_iff _ _).mp a.property
  have hc := (R.project_zero 3 _).mp hy
  refine ⟨a.val, hy, ?_⟩
  change ∀ v, (R.read 3 (D₄ t u z) v : ZMod m) = 0 at h
  have first (x : t.W) : (R.read 4 a.val (x, 1) : ZMod m) = R.read 4 z (x, 1) := by
    induction x using t.matrix.toCoxeterSystem.simple_induction_right with
    | one => exact congrArg (fun k : ℤ ↦ (k : ZMod m)) ha
    | mul_simple_right x i ih =>
      have e := h (i12 (edge x i) 1)
      have k := hc (i12 (edge x i) 1)
      rw [read_D₄_i12, Int.cast_add] at e
      rw [read_D₄_i12] at k
      change (R.read 4 a.val (x * t.s i, 1) : ZMod m) = R.read 4 z (x * t.s i, 1)
      apply add_left_cancel (a := (R.read 4 a.val (x, 1) : ZMod m))
      rw [← Int.cast_add, k, ih, e, Int.cast_zero]
  change ∀ v, (R.read 4 a.val v : ZMod m) = R.read 4 z v
  rintro ⟨x, y⟩
  induction y using u.matrix.toCoxeterSystem.simple_induction_right with
  | one => exact first x
  | mul_simple_right y j ih =>
    have e := h (i21 x (edge y j))
    have k := hc (i21 x (edge y j))
    rw [read_D₄_i21, Int.cast_add] at e
    rw [read_D₄_i21] at k
    change (R.read 4 a.val (x, y * u.s j) : ZMod m) = R.read 4 z (x, y * u.s j)
    apply add_left_cancel (a := (R.read 4 a.val (x, y) : ZMod m))
    rw [← Int.cast_add, k, ih, e, Int.cast_zero]

variable [Infinite t.W] [Infinite u.W] {X : Type} [TopologicalSpace X]
  [PathConnectedSpace X] [AsphericalSpace X] (x : X) (iso : G ≃* FundamentalGroup X x)

include x iso

theorem third_free (fin : R.Cocompact) (a : SingularHomology ℤ X 3)
    (m : ℕ) (hm : m ≠ 0) (ha : m • a = 0) : a = 0 :=
  R.free_via_lift x iso 2 a m hm ha (R.lift_top fin m)

theorem second_free (ht : ∀ i, orderOf (t.rot i) = t.n i) (hu : ∀ j, orderOf (u.rot j) = u.n j)
    (fin : R.Cocompact) (lift : LiftsPeriods G) (a : SingularHomology ℤ X 2)
    (m : ℕ) (hm : m ≠ 0) (ha : m • a = 0) : a = 0 :=
  R.free_via_lift x iso 1 a m hm ha (R.lift_cycle ht hu fin lift)

end TopologyByExample.TriangleGroups.Dual.Diagram
