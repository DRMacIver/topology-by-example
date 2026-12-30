/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.RowHomeomorphisms
public import TopologyByExample.Theorems.Independence.CantorDifference
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Aperiodic homeomorphisms on tagged supports

Use the successive difference map on any specified set of rows.
A point is periodic precisely when those rows are all empty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} [DecidableEq E] {C : Set (Finset E)}

/-- Apply successive differences on a selected row and the identity elsewhere. -/
def changeRow (a : E → Bool) (i : E) : (ℕ → Bool) ≃ₜ (ℕ → Bool) :=
  if a i then CantorDifference.homeomorph else Homeomorph.refl _

/-- Act by successive differences on each selected row. -/
def dynamics (a : E → Bool) : Space (copies C) ≃ₜ Space (copies C) :=
  rowHomeomorph (changeRow a) fun i ↦ by
    unfold changeRow
    split
    · exact CantorDifference.fixes_zero
    rfl

theorem dynamics_row (a : E → Bool) (x : Space (copies C)) (i : E) :
    row (dynamics a x) i =
      if a i then CantorDifference.homeomorph (row x i) else row x i := by
  unfold dynamics
  rw [row_homeomorph_apply]
  unfold changeRow
  split <;> rfl

theorem moves_row {a : E → Bool} {i : E} (ha : a i = true)
    {x : Space (copies C)} (hx : ∃ m, row x i m = true)
    (n : ℕ) (hn : 0 < n) : row ((dynamics a)^[n] x) i ≠ row x i := by
  have h (k : ℕ) : row ((dynamics a)^[k] x) i = CantorDifference.homeomorph^[k] (row x i) := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [iterate_succ_apply', iterate_succ_apply', dynamics_row, ite_eq_left ha, ih]
  rw [h]
  exact CantorDifference.aperiodic hx n hn

/-- A punctured space of tagged supports admits a homeomorphism with
no periodic points, without any hypotheses on the underlying faces. -/
theorem aperiodic (x : Space (copies C)) (n : ℕ) (hn : 0 < n) :
    (dynamics (fun _ ↦ true))^[n] x ≠ x := by
  obtain ⟨⟨i, m⟩, hx⟩ := x.property
  intro he
  exact moves_row (a := fun _ ↦ true) (i := i) rfl (x := x) ⟨m, hx⟩ n hn
    (congrArg (fun y ↦ row y i) he)

theorem not_homeomorphismFixedPoint :
    ¬ HomeomorphismFixedPointProperty (Space (copies C)) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (dynamics fun _ ↦ true)
  exact aperiodic x 1 (by decide) hx

theorem not_torsion [Nonempty (Space (copies C))] :
    ¬ TorsionHomeomorphismGroup (Space (copies C)) := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out (dynamics fun _ ↦ true)
  obtain ⟨x⟩ := ‹Nonempty (Space (copies C))›
  exact aperiodic x n hn (congrFun he x)

theorem injective_dynamics (h : IsCccComplex C) : Injective (dynamics (C := C)) := by
  intro a b he
  funext i
  let x := vertex (copies_complex h) (i, 0)
  have hx : ∃ m, row x i m = true := ⟨0, (bits_vertex _ _ _).mpr rfl⟩
  have hn (s t : E → Bool) (heq : dynamics (C := C) s = dynamics t)
      (hs : s i = true) (ht : t i = false) : False := by
    apply moves_row hs hx 1 (by decide)
    rw [iterate_one, heq, dynamics_row, ht, ite_eq_right Bool.false_ne_true]
  exact Bool.eq_iff_iff.mpr
    ⟨fun ha ↦ Classical.byContradiction fun hb ↦ hn a b he ha (Bool.eq_false_iff.mpr hb),
    fun hb ↦ Classical.byContradiction fun ha ↦ hn b a he.symm hb (Bool.eq_false_iff.mpr ha)⟩

end Punctured

end TopologyByExample.Independence
