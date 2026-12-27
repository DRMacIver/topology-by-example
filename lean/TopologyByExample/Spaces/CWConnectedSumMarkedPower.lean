/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumMarked
public import TopologyByExample.Spaces.BlowUp.BlowTopCell

/-!
# Marking a top disk in a finite power

The marked product cell of a nonempty finite power has dimension the
exponent times the original dimension. In positive even dimension it
gives a characteristic ball with a finite decomposition of the exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWConnectedSum.Marked

open BlowUp

variable {X : Type} [TopologicalSpace X] {d : ℕ} (a : Marked X d)

/-- Split off the last factor of a finite power. -/
def split (X : Type) [TopologicalSpace X] (n : ℕ) :
    (Fin (n + 1) → X) ≃ₜ (Fin n → X) × X :=
  (Homeomorph.piCongrLeft (Y := fun _ ↦ X) (finSumFinEquiv (m := n) (n := 1))).symm.trans
    (Homeomorph.sumArrowHomeomorphProdArrow.trans
      ((Homeomorph.refl _).prodCongr (Homeomorph.funUnique (Fin 1) X)))

/-- A product of positive length inherits a marked disk. -/
def power (n : ℕ) : Marked (Fin (n + 1) → X) (d * (n + 1)) := by
  induction n with
  | zero =>
    rw [Nat.mul_one]
    exact a.map (Homeomorph.funUnique (Fin 1) X).symm
  | succ n ih =>
    rw [Nat.mul_succ]
    exact (ih.prod a).map (split X (n + 1)).symm

/-- A marked top disk in positive even dimension gives a complex ball
with a finite decomposition of its exterior. -/
def ball [T2Space X] {m : ℕ} (h : d = 2 * (m + 1)) :
    {b : Ball X (m + 1) // Nonempty (Outside b)} :=
  let e := a.cells.exists_ball a.top (fun i ↦ (a.bound i).trans_eq a.degree.symm)
    a.vertex (a.degree.trans h)
  ⟨e.choose, e.choose_spec.1⟩

end TopologyByExample.CWConnectedSum.Marked
