/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Ground
public import TopologyByExample.Forcing.MeasuredModel.Slots.Votes

/-!
# Stage records with independent digit requirements

The first row of the extra real gives the chosen digits. Its second row makes the real
different from all the earlier ones by diagonalisation. The usual random point and
thin cover are selected before either of these choices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open RandomGuess TransitiveModel CreatureQSet MeasuredQSet PartitionTight Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {G Z U F : Set ℕ} {q v : ℕ}

/-- A diagonal disagreement with every earlier record. -/
def Fresh (G Z : Set ℕ) : Prop :=
  ∀ n, Nat.pair 1 n ∈ Z ↔ Nat.pair 1 n ∉ row (row G n) 3

theorem Fresh.ne (h : Fresh G Z) (n : ℕ) : Z ≠ row (row G n) 3 := by
  intro he
  subst Z
  exact iff_not_self (h n)

/-- Membership in the slalom coded by the extra real. -/
def Covered (Z : Set ℕ) (p : ℕ × ℕ) : Prop :=
  ∃ i r, slot Z p.1 = i ∧ Reports Z p.1 r ∧ p.2 ∈ slit p.1 (radix p.1 * i + r)

theorem covered_iff {r : ℕ} (hr : Reports Z q r) :
    Covered Z (q, v) ↔ v ∈ slit q (radix q * slot Z q + r) := by
  refine ⟨?_, fun h ↦ ⟨_, _, rfl, hr, h⟩⟩
  rintro ⟨i, a, rfl, ha, h⟩
  exact hr.unique ha ▸ h

/-- Uniformity in the real, either on its own or as part of a larger record. -/
theorem uar_covered {Y : Set ℕ → Set ℕ} (hY : UAr V fun _ U n ↦ n ∈ Y U) :
    UAr V fun _ U ↦ Covered (Y U) := by
  change UAr V fun _ U p ↦ Covered (Y U) p
  simp only [Covered, slot_eq, Pre, Reports, row, slit, Carries, digit, Set.mem_ofPred_eq]
  uarith [hY, Primrec₂.natPair, primrec_radix, Primrec.nat_mul, Primrec.nat_div,
    Primrec.nat_mod, Num.primrec_pow]

/-- The conditions imposed beyond those of the common ground construction. -/
structure Record (G U : Set ℕ) : Prop extends StageData G U where
  fresh : Fresh G (row U 3)
  reports : ∀ q, ∃ r, Reports (row U 3) q r
  cover : ∀ q v, v ∈ slalom U q ↔ Covered (row U 3) (q, v)
  fits : ∀ q v, v ∈ row (row U 2) q → Fits G (row U 3) (q, v)

/-- This condition is definable over every transitive model. -/
theorem definable_record : ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V P ∧
    ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (P (natSet G) (natSet U) ↔ Record G U) := by
  have hp := Primrec₂.natPair
  have hr : UAr V fun _ U n ↦ n ∈ row U 3 := by simp only [row, Set.mem_ofPred_eq]; uarith [hp]
  have hf : UAr V fun G U (_ : ℕ) ↦ Fresh G (row U 3) := by
    simp only [Fresh, row, Set.mem_ofPred_eq]
    uarith [hp]
  have hd : UAr V fun _ U (_ : ℕ) ↦ ∀ q, ∃ r, Reports (row U 3) q r := by
    simp only [Reports, row, Set.mem_ofPred_eq]
    uarith [hp, primrec_radix]
  have hc : UAr V fun _ U (_ : ℕ) ↦ ∀ q v, v ∈ slalom U q ↔ Covered (row U 3) (q, v) := by
    change UAr V fun _ U (_ : ℕ) ↦
      ∀ q v, Nat.pair 1 (Nat.pair q v) ∈ U ↔ Covered (row U 3) (q, v)
    uarith [hp, uar_covered (Y := fun U ↦ row U 3) hr]
  have hx : UAr V fun G U (_ : ℕ) ↦
      ∀ q v, Nat.pair 2 (Nat.pair q v) ∈ U → Fits G (row U 3) (q, v) := by
    uarith [hp, uar_fits (Y := fun U ↦ row U 3) hr]
  exact UAr.definable ((uar_stageData.and (hf.and (hd.and (hc.and hx)))).of_iff fun _ _ _ ↦
    ⟨fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩,
      fun h ↦ ⟨h.toStageData, h.fresh, h.reports, h.cover, h.fits⟩⟩)

end TopologyByExample.Forcing.MeasuredModel.Slots
