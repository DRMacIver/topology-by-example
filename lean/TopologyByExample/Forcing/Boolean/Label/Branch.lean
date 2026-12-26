/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Basic

/-!
# Branching on a Boolean value

Two orders on the same labels can be combined by asking for the
first comparison below a value and the second below its complement.
The pair of implications also describes an internal comparison table.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace Preparation.Step

variable {A B : Type*} [Zero A] [BooleanAlgebra B]

/-- Choose between two label orders at a Boolean value. -/
def branch (b : B) (F K : Preparation.Step A B) : Preparation.Step A B where
  rel x y := (b ⇨ F.rel x y) ⊓ (bᶜ ⇨ K.rel x y)
  refl x := by simp [F.refl, K.refl]
  weakest x := by simp [F.weakest, K.weakest]
  trans x y z := by
    refine le_inf ?_ ?_
    · refine (inf_le_inf inf_le_left inf_le_left).trans ?_
      rw [← himp_inf_distrib]
      exact himp_le_himp_left (F.trans x y z)
    · refine (inf_le_inf inf_le_right inf_le_right).trans ?_
      rw [← himp_inf_distrib]
      exact himp_le_himp_left (K.trans x y z)

end Preparation.Step

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}

theorem ForcingPoset.mem_openCode_himp {p : ZFSet.{u}} (hp : p ∈ P.P) {a b : P.Values} :
    p ∈ P.openCode (a ⇨ b) ↔
      ∀ q ∈ P.P, P.Le q p → q ∈ P.openCode a → q ∈ P.openCode b := by
  rw [mem_openCode hp, ← RO.principal_le_iff, le_himp_iff]
  constructor
  · intro h q hq hqp ha
    exact (mem_openCode hq).mpr (RO.le_iff.mp h
      ⟨RO.mem_of_le hqp (RO.mem_principal _), (mem_openCode hq).mp ha⟩)
  · intro h
    refine RO.le_iff.mpr fun r hr => RO.mem_of_dense fun t ht => ?_
    obtain ⟨s, hs, hsp⟩ := RO.mem_principal_iff.mp (RO.mem_inf.mp hr).1 t ht
    have hsP := (OrderDual.ofDual s).property
    exact ⟨s, hs, (mem_openCode hsP).mp (h _ hsP hsp
      ((mem_openCode hsP).mpr (RO.mem_of_le (hs.trans ht) (RO.mem_inf.mp hr).2)))⟩

namespace BooleanStage

variable {L : GroundLabels M} (b : P.completion) (F K : BooleanStage P L)

/-- Table of conditional comparisons, with the rows closed under regularization. -/
def branchTable : ZFSet.{u} :=
  ZFSet.pairSep (fun p t => ∀ q ∈ P.P, P.Le q p →
    (q ∈ P.openCode b.val → ZFSet.pair q t ∈ F.table) ∧
    (q ∈ P.openCode (bᶜ).val → ZFSet.pair q t ∈ K.table)) P.P (ZFSet.prod L.X L.X)

theorem branchTable_mem : branchTable b F K ∈ M := by
  apply pairSep_mem _ P.P_mem (prod_mem L.mem L.mem)
  exact (Delta0Pred.ball_const trans P.P_mem ((P.delta0_le 0 1).imp
    (((Delta0Pred.mem_const (ForcingPoset.mem_completion.mp b.property) 0).imp
      (Delta0Pred.pair_mem_const trans nonempty F.table_mem 0 2)).and
      ((Delta0Pred.mem_const (ForcingPoset.mem_completion.mp (bᶜ).property) 0).imp
        (Delta0Pred.pair_mem_const trans nonempty K.table_mem 0 2))))).toDefinable

/-- Combine two internal stages with a single Boolean guard. -/
def branch : BooleanStage P L where
  toStep := Preparation.Step.branch b F.toStep K.toStep
  table := branchTable b F K
  table_mem := branchTable_mem b F K
  entry {p} hp x y := by
    change _ ↔ p ∈ P.openCode ((b.val ⇨ (F.rel x y).val) ⊓ ((bᶜ).val ⇨ (K.rel x y).val))
    rw [ForcingPoset.openCode_inf, ZFSet.mem_inter, ForcingPoset.mem_openCode_himp hp,
      ForcingPoset.mem_openCode_himp hp]
    constructor
    · intro h
      obtain ⟨_, _, _, _, he, k⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨fun q hq h a => (F.entry hq x y).mp ((k q hq h).1 a),
        fun q hq h a => (K.entry hq x y).mp ((k q hq h).2 a)⟩
    · rintro ⟨h, k⟩
      exact ZFSet.mem_pairSep.mpr ⟨p, hp, _,
        ZFSet.pair_mem_prod.mpr ⟨L.val_mem x, L.val_mem y⟩, rfl, fun q hq hqp =>
          ⟨fun a => (F.entry hq x y).mpr (h q hq hqp a),
            fun a => (K.entry hq x y).mpr (k q hq hqp a)⟩⟩

end BooleanStage

end TopologyByExample.Forcing
