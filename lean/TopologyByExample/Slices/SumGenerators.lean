/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Basic
public import Mathlib.Order.Preorder.Finite
import Mathlib.Data.Fintype.Pi

/-!
# Necessary examples for disjoint sums

Let a family of rows contain the full row. Every member is a nonempty finite
meet of rows from a selection of members exactly when the selection contains
the full row and, for each coordinate, every maximal member false there.
Intermediate meets need not belong to the family.

For properties that hold on a disjoint sum exactly when they hold on both
summands, this identifies the examples needed to realise all the targets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Slices

universe u

variable {n : ℕ} {ι : Type} {A : Set (Row n)} {B : ι → Row n}

private theorem Expr.exists_above (B : ι → Row n) (e : Expr ι) : ∃ j, e.row B ≤ B j := by
  induction e with
  | base j => exact ⟨j, le_rfl⟩
  | node _ _ ih _ =>
    obtain ⟨j, hj⟩ := ih
    exact ⟨j, inf_le_left.trans hj⟩

private theorem Expr.exists_above_false (B : ι → Row n) (i : Fin n) (e : Expr ι)
    (h : e.row B i = false) : ∃ j, e.row B ≤ B j ∧ B j i = false := by
  induction e with
  | base j => exact ⟨j, le_rfl, h⟩
  | node e f ih₁ ih₂ =>
    cases he : e.row B i with
    | false =>
      obtain ⟨j, hj, hji⟩ := ih₁ he
      exact ⟨j, inf_le_left.trans hj, hji⟩
    | true =>
      have hf : f.row B i = false := by
        apply Bool.eq_false_iff.mpr
        intro ht
        exact Bool.false_ne_true (h.symm.trans (Row.inf_apply_eq_true.mpr ⟨he, ht⟩))
      obtain ⟨j, hj, hji⟩ := ih₂ hf
      exact ⟨j, inf_le_right.trans hj, hji⟩

/-- Start at the full row and meet with one row per coordinate, retaining the
target as a lower bound throughout. -/
private theorem exists_expr_of_coordinates {r : Row n} (ht : ⊤ ∈ range B)
    (h : ∀ i, ∃ j, r ≤ B j ∧ B j i ≤ r i) : ∃ e : Expr ι, e.row B = r := by
  have aux (s : Finset (Fin n)) :
      ∃ e : Expr ι, r ≤ e.row B ∧ ∀ i ∈ s, e.row B i ≤ r i := by
    induction s using Finset.induction_on with
    | empty =>
      obtain ⟨j, hj⟩ := ht
      exact ⟨.base j, show r ≤ B j from hj.symm ▸ le_top, by simp⟩
    | @insert i s _ ih =>
      obtain ⟨e, he, hs⟩ := ih
      obtain ⟨j, hj, hji⟩ := h i
      refine ⟨.node e (.base j), le_inf he hj, ?_⟩
      intro k hk
      rw [Expr.row, Expr.row, Pi.inf_apply]
      rcases Finset.mem_insert.mp hk with rfl | hks
      · exact inf_le_right.trans hji
      exact inf_le_left.trans (hs k hks)
  obtain ⟨e, he, hle⟩ := aux Finset.univ
  exact ⟨e, le_antisymm (fun i ↦ hle i (Finset.mem_univ _)) he⟩

/-- Nonempty finite meets of the selected rows cover the target family exactly
when the full row and every maximal omission of a coordinate have been selected.
The target family need not be closed under meets. -/
theorem forall_exists_expr_iff_maximal_failures (ha : ⊤ ∈ A) (hb : ∀ j, B j ∈ A) :
    (∀ r ∈ A, ∃ e : Expr ι, e.row B = r) ↔
      ⊤ ∈ range B ∧ ∀ i r, Maximal (fun s ↦ s ∈ A ∧ s i = false) r → r ∈ range B := by
  constructor
  · intro h
    obtain ⟨e, he⟩ := h ⊤ ha
    obtain ⟨j, hj⟩ := e.exists_above B
    rw [he] at hj
    refine ⟨⟨j, top_unique hj⟩, ?_⟩
    intro i r hr
    obtain ⟨f, hf⟩ := h r hr.1.1
    obtain ⟨k, hk, hki⟩ := f.exists_above_false B i (by rw [hf, hr.1.2])
    rw [hf] at hk
    exact ⟨k, le_antisymm (hr.2 ⟨hb k, hki⟩ hk) hk⟩
  · rintro ⟨ht, h⟩ r hr
    refine exists_expr_of_coordinates ht fun i ↦ ?_
    cases hi : r i with
    | true =>
      obtain ⟨j, hj⟩ := ht
      exact ⟨j, hj.symm ▸ le_top, le_top⟩
    | false =>
      obtain ⟨s, hrs, hs⟩ :=
        {s | s ∈ A ∧ s i = false}.toFinite.exists_le_maximal (a := r) ⟨hr, hi⟩
      obtain ⟨j, hj⟩ := h i s hs
      exact ⟨j, hj.symm ▸ hrs, le_of_eq ((congrFun hj i).trans hs.1.2)⟩

/-- A collection of examples realises every target by finite nonempty disjoint sums
if and only if it already represents the full row and every maximal failure. -/
theorem forall_realises_sum_iff_maximal_failures {P : Fin n → SpaceProperty.{u}}
    (hp : ∀ i, (P i).SumConjunctive) {X : ι → TopCat.{u}}
    (hx : ∀ j, Realises P (X j) (B j)) (ha : ⊤ ∈ A) (hb : ∀ j, B j ∈ A) :
    (∀ r ∈ A, ∃ e : Expr ι, Realises P (e.eval X) r) ↔
      ⊤ ∈ range B ∧ ∀ i r, Maximal (fun s ↦ s ∈ A ∧ s i = false) r → r ∈ range B := by
  rw [← forall_exists_expr_iff_maximal_failures ha hb]
  refine forall_congr' fun r ↦ forall_congr' fun _ ↦ exists_congr fun e ↦ ?_
  exact ⟨fun h ↦ (e.realises_eval hp hx).unique h, fun h ↦ h ▸ e.realises_eval hp hx⟩

end TopologyByExample.Slices
