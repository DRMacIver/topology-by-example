/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Total
public import TopologyByExample.Forcing.Boolean.Label.Evaluation
public import TopologyByExample.Forcing.Boolean.Equality
public import TopologyByExample.Forcing.Cichon.System.Over
public import TopologyByExample.Forcing.Layer016

/-!
# Constant Boolean stages compute products

A fixed forcing has a comparison table of zeros and ones. Its total
order is literally the ground-model product, including the condition codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Regard the conditions of a poset as labels with its own weakest element. -/
def GroundLabels.ofPoset (Q : ForcingPoset M) : GroundLabels M :=
  ⟨Q.P, Q.one, Q.P_mem, Q.one_mem_P⟩

namespace BooleanStage

variable (P Q : ForcingPoset M)

open Classical in
/-- A second stage independent of the first generic. -/
def constant : BooleanStage P (GroundLabels.ofPoset Q) where
  rel x y := if Q.Le ((GroundLabels.ofPoset Q).val x) ((GroundLabels.ofPoset Q).val y)
    then ⊤ else ⊥
  refl x := ite_eq_left (Q.le_refl _ ((GroundLabels.ofPoset Q).val_mem x))
  weakest x := ite_eq_left (Q.le_one _ ((GroundLabels.ofPoset Q).val_mem x))
  trans x y z := by
    split
    · rename_i h
      split
      · rename_i h'
        rw [ite_eq_left (h.trans h')]
        exact le_top
      · rw [inf_bot_eq]
        exact bot_le
    · rw [bot_inf_eq]
      exact bot_le
  table := ZFSet.prod P.P Q.le
  table_mem := prod_mem P.P_mem Q.le_mem
  entry hp x y := by
    rw [ZFSet.pair_mem_prod, and_iff_right hp]
    change Q.Le _ _ ↔ _
    split
    · rename_i h
      exact iff_of_true h (by change _ ∈ P.openCode ⊤; rwa [P.openCode_top])
    · rename_i h
      exact iff_of_false h (by change _ ∉ P.openCode ⊥; rw [P.openCode_bot]; simp)

theorem total_constant : (constant P Q).total = prodPoset P Q := by
  refine ForcingPoset.ext_le rfl rfl fun a b => ?_
  constructor
  · intro h
    obtain ⟨p, _, x, _, rfl⟩ := ZFSet.mem_prod.mp h.mem_left
    obtain ⟨q, _, y, _, rfl⟩ := ZFSet.mem_prod.mp h.mem_right
    obtain ⟨hpq, -, -, hxy⟩ := (constant P Q).le_iff.mp h
    exact prodPoset_le_iff.mpr ⟨hpq, (ZFSet.pair_mem_prod.mp hxy).2⟩
  · intro h
    obtain ⟨p, _, x, _, rfl⟩ := ZFSet.mem_prod.mp h.mem_left
    obtain ⟨q, _, y, _, rfl⟩ := ZFSet.mem_prod.mp h.mem_right
    obtain ⟨hpq, hxy⟩ := prodPoset_le_iff.mp h
    exact (constant P Q).le_iff.mpr
      ⟨hpq, hxy.mem_left, hxy.mem_right, ZFSet.pair_mem_prod.mpr ⟨hpq.mem_left, hxy⟩⟩

theorem eval_constant {N : CTM.{u}} {R : ForcingPoset N.carrier} (S : ForcingPoset N.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric R G) :
    (constant R S).eval hG = S.over hG.base_subset := by
  refine ForcingPoset.ext_le rfl rfl fun a b => ?_
  constructor
  · intro h
    obtain ⟨_, _, _, h'⟩ := (ForcingPoset.mem_readRelation hG.subset).mp h
    exact (ZFSet.pair_mem_prod.mp h').2
  · intro h
    exact (ForcingPoset.mem_readRelation hG.subset).mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨h.mem_left, h.mem_right⟩, _, hG.one_mem,
        ZFSet.pair_mem_prod.mpr ⟨R.one_mem_P, h⟩⟩

end BooleanStage

end TopologyByExample.Forcing
