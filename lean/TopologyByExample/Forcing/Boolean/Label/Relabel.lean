/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Cover

/-!
# Relabeling a Boolean stage

A pointed surjection gives another presentation of the same iterand.
The ground model has a code for every comparison in the new table.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {L J : GroundLabels M}
  (F : BooleanStage P J) (e : GroundLabels.Cover L J)

/-- Read two labels through the given map before looking up the old comparison. -/
def pullTable : ZFSet.{u} :=
  ZFSet.pairSep (fun p t =>
    ∃ x ∈ L.X, ∃ y ∈ L.X, t = ZFSet.pair x y ∧
      ∃ a ∈ J.X, ∃ b ∈ J.X, ZFSet.pair x a ∈ e.graph ∧ ZFSet.pair y b ∈ e.graph ∧
        ∃ u ∈ ZFSet.prod J.X J.X, u = ZFSet.pair a b ∧ ZFSet.pair p u ∈ F.table)
    P.P (ZFSet.prod L.X L.X)

theorem pullTable_mem : F.pullTable e ∈ M := by
  apply pairSep_mem _ P.P_mem (prod_mem L.mem L.mem)
  exact (Delta0Pred.bex_const trans L.mem (Delta0Pred.bex_const trans L.mem
    ((Delta0Pred.isPair trans nonempty 1 0 3).and (Delta0Pred.bex_const trans J.mem
      (Delta0Pred.bex_const trans J.mem
        ((Delta0Pred.pair_mem_const trans nonempty e.mem 3 1).and
          ((Delta0Pred.pair_mem_const trans nonempty e.mem 2 0).and
            (Delta0Pred.bex_const trans (prod_mem J.mem J.mem)
              ((Delta0Pred.isPair trans nonempty 2 1 0).and
                (Delta0Pred.pair_mem_const trans nonempty F.table_mem 5 0)))))))))).toDefinable

/-- Pull back the Boolean comparisons along a cover of the label set. -/
def pull : BooleanStage P L where
  rel x y := F.rel (e.send x) (e.send y)
  refl _ := F.refl _
  trans _ _ _ := F.trans _ _ _
  weakest _ := by rw [e.send_zero, F.weakest]
  table := F.pullTable e
  table_mem := F.pullTable_mem e
  entry {p} hp x y := by
    rw [← F.entry hp (e.send x) (e.send y)]
    constructor
    · intro h
      obtain ⟨_, _, _, _, he, a, _, b, _, rfl, c, _, d, _, hac, hbd, _, _, rfl, hu⟩ :=
        ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      have hf := isFunction_of_isFunc e.func
      change ZFSet.pair _ (ZFSet.pair (apply _ _) (apply _ _)) ∈ _
      rwa [apply_eq_of_mem hf hac, apply_eq_of_mem hf hbd]
    · intro h
      have hx := J.val_mem (e.send x)
      have hy := J.val_mem (e.send y)
      exact ZFSet.mem_pairSep.mpr ⟨_, hp, _,
        ZFSet.pair_mem_prod.mpr ⟨L.val_mem x, L.val_mem y⟩, rfl, _, L.val_mem x, _, L.val_mem y,
        rfl, _, hx, _, hy, e.pair_send x, e.pair_send y, _, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩,
        rfl, h⟩

end BooleanStage

end TopologyByExample.Forcing
