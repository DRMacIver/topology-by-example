/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsCodes
public import TopologyByExample.Spaces.DiamondRowsSlots

/-!
# Cofinal scheduling of tuple families under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

/-- Every countable request, with any fixed tag, recurs arbitrarily late. -/
def Cofinal (g : Ω → ℕ × Set Ω) : Prop :=
  ∀ (m : ℕ) (I : Set Ω), I.Countable → ∀ b, ∃ a, b < a ∧ g a = (m, I)

/-- Reserve labels for each possible tag of a countable support. -/
theorem exists_cofinal (h : Cardinal.continuum.{0} = ℵ₁) :
    ∃ g, Cofinal g := by
  classical
  obtain ⟨q, hq⟩ := exists_cofinal_points_of_ch h
  obtain ⟨S⟩ := exists_slots
  refine ⟨fun i ↦ ((S.slot i).2, support (q (S.slot i).1)), ?_⟩
  intro m I hi b
  let x : Cantor := fun j ↦ decide (j ∈ I)
  have he : support x = I := by ext; simp [support, x]
  obtain ⟨a, ha, hx⟩ := hq x (he.symm ▸ hi) b
  obtain ⟨i, hi⟩ := S.onto (a, m)
  have hle := S.le i
  rw [hi] at hle
  exact ⟨i, ha.trans_le hle, by simp only [hi, hx, he]⟩

/-- Exempt precisely the rows supported below the registration stage. -/
def Cofinal.schedule {g : Ω → ℕ × Set Ω} (hg : Cofinal g) : Schedule where
  guess := g
  exempt := PowBelow
  support_guess := by
    intro I hi
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hi
    obtain ⟨a, ha, he⟩ := hg 0 I hi b
    exact ⟨a, fun _ h ↦ (hb h).trans_lt ha, he⟩

/-- For every countable initial segment of a family there is a stage
beyond it at which exactly that initial segment is decoded. -/
theorem Cofinal.tuples {g : Ω → ℕ × Set Ω} (hg : Cofinal g) {m : ℕ}
    (F : Set (Fin m → Ω)) (b : Ω) :
    ∃ a, b < a ∧ (g a).1 = m ∧ hg.schedule.tuples a m = {s ∈ F | TupleBelow b s} := by
  let B := {s ∈ F | TupleBelow b s}
  have hc : B.Countable := (countable_below m b).mono fun _ h ↦ h.2
  obtain ⟨a, ha, he⟩ := hg m _ (hc.image (Oracle.encode m)) b
  refine ⟨a, ha, congrArg Prod.fst he, ?_⟩
  ext s
  simp only [Schedule.tuples, schedule, he, (Oracle.encode m).injective.mem_set_image,
    mem_ofPred_eq, B]
  exact ⟨fun h ↦ h.2, fun h ↦ ⟨fun i ↦ (h.2 i).trans ha, h⟩⟩

end TopologyByExample.DelayedRows
