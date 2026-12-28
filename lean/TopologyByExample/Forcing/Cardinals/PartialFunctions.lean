/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Finite and countable partial functions

The set of finite partial functions and the set of countable partial functions between two sets of a
transitive model, both elements of the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of finite partial functions from `a` to `b` inside `M`. -/
def finPartialFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => IsFunction f ∧ IsFiniteIn M (dom f))
    (TransitiveModel.powersetIn M (ZFSet.prod a b))

theorem mem_finPartialFunsIn {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    f ∈ finPartialFunsIn M a b ↔
      f ∈ M ∧ f ⊆ ZFSet.prod a b ∧ IsFunction f ∧ IsFiniteIn M (dom f) := by
  unfold finPartialFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem ha hb)]
  tauto

theorem finPartialFunsIn_mem {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    finPartialFunsIn M a b ∈ M := by
  unfold finPartialFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ IsFiniteIn M d) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (definable1_isFiniteIn (M := M))))
  have hP' : Definable1 M (fun f => IsFunction f ∧ IsFiniteIn M (dom f)) := by
    refine hP.of_iff fun ρ hρ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, rfl, h⟩ => h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP'
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem ha hb))

theorem empty_mem_finPartialFunsIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    ∅ ∈ finPartialFunsIn M a b :=
  (mem_finPartialFunsIn ha hb).mpr ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _,
    isFunction_empty, by simpa only [dom_empty] using isFiniteIn_empty⟩

/-- The set of countable partial functions from `a` to `b` inside `M`. -/
def cntPartialFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => IsFunction f ∧ IsCountableIn M (dom f))
    (TransitiveModel.powersetIn M (ZFSet.prod a b))

theorem mem_cntPartialFunsIn {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    f ∈ cntPartialFunsIn M a b ↔
      f ∈ M ∧ f ⊆ ZFSet.prod a b ∧ IsFunction f ∧ IsCountableIn M (dom f) := by
  unfold cntPartialFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem ha hb)]
  tauto

theorem cntPartialFunsIn_mem {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    cntPartialFunsIn M a b ∈ M := by
  unfold cntPartialFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ IsCountableIn M d) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (definable1_isCountableIn (M := M))))
  have hP' : Definable1 M (fun f => IsFunction f ∧ IsCountableIn M (dom f)) := by
    refine hP.of_iff fun ρ hρ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, rfl, h⟩ => h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP'
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem ha hb))

theorem empty_mem_cntPartialFunsIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    ∅ ∈ cntPartialFunsIn M a b :=
  (mem_cntPartialFunsIn ha hb).mpr ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _,
    isFunction_empty, by simpa only [dom_empty] using isCountableIn_empty⟩

end TopologyByExample.Forcing
