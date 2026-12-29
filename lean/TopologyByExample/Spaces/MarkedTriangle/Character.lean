/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Assigned
public import TopologyByExample.Spaces.MarkedTriangle.Correction
import Mathlib.Tactic.Abel

/-!
# Character lifting for the marked stabilizer

Every abelian character lifts along every surjection of abelian
groups. In addition one explicit integral character takes the
value one on a returning word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Equiv

namespace TopologyByExample.TriangleGroups.Marked

open Signature

theorem lift_character {A B : Type*} [CommGroup A] [CommGroup B] (f : H →* A)
    (p : B →* A) (hp : Surjective p) : ∃ g : H →* B, ∀ x, p (g x) = f x := by
  let F : H →* Multiplicative (Additive A) := f
  obtain ⟨w, hw⟩ := (Labels.flow F).lift p.toAdditive hp
  have he : ∀ g i, (w.labels.map p.toAdditive).val g i = (Labels.extend F).val g i := by
    apply Labels.agrees
    · intro i
      change p.toAdditive (w.labels.val _ i) = _
      rw [w.labels_left, hw]
      rfl
    intro i
    change p.toAdditive (w.labels.val _ i) = _
    rw [w.labels_right, map_neg, hw, Labels.extend_right]
    rfl
  refine ⟨w.labels.restrict, fun x ↦ ?_⟩
  exact Additive.ofMul.injective ((he x 1).trans (Labels.extend_mark F x))

theorem firstTurn_mem : firstTurn ∈ commutator H := by
  rw [← Group.Abelianization.ker_of, MonoidHom.mem_ker]
  exact Labels.firstTurn_zero (A := Additive (Group.Abelianization H)) _

/-- The edge between sheets 56 and 62 is a loop in the graph of rows. -/
def circuit : Flow ℤ where
  val i := if i = 56 then 1 else if i = 62 then -1 else 0
  zero := by decide
  anti := by decide +kernel
  balance := by decide +kernel

theorem labels_closed {A : Type*} [AddCommGroup A] (l : Labels A) (g : first.D) (i : Sheet)
    (h : sheets g i = i) : l.val (close g i) 1 = l.val g i := by
  change l.val ((rep (sheets g i))⁻¹ * g * rep i) 1 = _
  rw [h, l.mul, rep_sheet, l.mul, h, l.inv,
    show sheets (rep i)⁻¹ i = 1 from by
      rw [map_inv]
      exact (sheets _).symm_apply_eq.mpr (rep_sheet _).symm]
  abel

theorem character : ∃ f : H →* Multiplicative ℤ, ∃ x, f x = Multiplicative.ofAdd 1 := by
  let g := (step ^ 16)⁻¹ * first.rot 0
  have hs : sheets g 56 = 56 := by
    unfold g
    rw [map_mul, map_inv, map_pow, step_sheet, sheets_left]
    decide +kernel
  have hz (n : ℕ) (s : Sheet) : circuit.labels.val (step ^ n) s = 0 := by
    induction n with
    | zero => rw [pow_zero, Labels.one]
    | succ n ih => rw [pow_succ', Labels.mul, circuit.labels_step, ih, zero_add]
  refine ⟨circuit.labels.restrict, close g 56, ?_⟩
  apply Multiplicative.toAdd.injective
  change circuit.labels.val (close g 56) 1 = (1 : ℤ)
  rw [labels_closed _ _ _ hs]
  unfold g
  rw [Labels.mul, Labels.inv, hz, neg_zero, zero_add, circuit.labels_left]
  rfl

end TopologyByExample.TriangleGroups.Marked
