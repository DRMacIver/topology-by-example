/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Basic

/-!
# A table from a definable comparison test

Code all columns at once when a single ground formula tests whether
a given condition forces the comparison of two labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M) (L : GroundLabels M)
  (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)

/-- Rows indexed by conditions, columns indexed by ordered pairs of labels. -/
def codedTable : ZFSet.{u} :=
  ZFSet.pairSep (fun p t => ∃ x ∈ L.X, ∃ y ∈ L.X, t = ZFSet.pair x y ∧ R p x y)
    P.P (ZFSet.prod L.X L.X)

theorem codedTable_mem (h : Definable3 M R) : codedTable P L R ∈ M := by
  apply pairSep_mem _ P.P_mem (prod_mem L.mem L.mem)
  exact DefinablePred.bex_const trans L.mem (DefinablePred.bex_const trans
    L.mem ((Delta0Pred.isPair trans nonempty 1 0 3).toDefinable.and
      (h.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))

theorem mem_codedTable {p x y : ZFSet.{u}} :
    ZFSet.pair p (ZFSet.pair x y) ∈ codedTable P L R ↔
      p ∈ P.P ∧ x ∈ L.X ∧ y ∈ L.X ∧ R p x y := by
  constructor
  · intro h
    obtain ⟨_, hp, _, _, he, _, hx, _, hy, rfl, hr⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hp, hx, hy, hr⟩
  · rintro ⟨hp, hx, hy, hr⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, hp, _, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩,
      rfl, x, hx, y, hy, rfl, hr⟩

/-- Use definability of the test to obtain the required internal table. -/
def ofDefinable (S : Preparation.Step L.Label P.completion) (h : Definable3 M R)
    (he : ∀ p ∈ P.P, ∀ x y : L.Label,
      R p (L.val x) (L.val y) ↔ p ∈ P.openCode (S.rel x y).val) : BooleanStage P L where
  toStep := S
  table := codedTable P L R
  table_mem := codedTable_mem P L R h
  entry {p} hp x y := by
    rw [mem_codedTable, and_iff_right hp, and_iff_right (L.val_mem x),
      and_iff_right (L.val_mem y)]
    exact he p hp x y

end BooleanStage

end TopologyByExample.Forcing
