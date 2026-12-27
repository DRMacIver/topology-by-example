/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Continuum
public import TopologyByExample.Forcing.Cichon.Families.Laws
public import TopologyByExample.Forcing.Cichon.InternalCategory.Values
public import TopologyByExample.Forcing.Cichon.InternalNull.Ideal
public import TopologyByExample.Forcing.Cichon.Thinning.Patterns
import Mathlib.Tactic.FinCases

/-!
# Cichoń's diagram inside an extension

All cardinal comparisons are made by injections belonging to the model.
The parameters are the ten positions from the first uncountable cardinal
to the continuum. The two dependent characteristics are also recorded.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Filter

open Reflection Thinning

/-- The internal statement, independent of the forcing and its ground.
The entries are ordered as in Theorem 3.1. -/
structure ExactIn (N : Set ZFSet.{u}) [TransitiveModel N] (v : Fin 10 → ZFSet.{u}) : Prop where
  /-- Start with the first uncountable cardinal. -/
  one : v 0 = aleph1In N
  /-- The graph of the null test belongs to the model. -/
  nullTest : Internal N NullTest
  /-- The graph of the meagre test belongs to the model. -/
  meagreTest : Internal N MeagreRegion
  /-- The internal null sets form a proper σ-ideal. -/
  nullIdeal : SigmaIdealIn N (cantorRealsIn N) (NullIn N)
  /-- The internal meagre sets form a proper σ-ideal. -/
  meagreIdeal : SigmaIdealIn N (omegaFunsIn N) (MeagreIn N)
  /-- Additivity of the null ideal. -/
  addNull : LeastSizeIn N (AdditiveIn N (NullIn N)) (v 1)
  /-- Covering number of the null ideal. -/
  covNull : LeastSizeIn N (CoveringIn (cantorRealsIn N) (NullIn N)) (v 2)
  /-- Bounding number. -/
  bounding : LeastSizeIn N (IsUnboundedIn N) (v 3)
  /-- Additivity of the meagre ideal. -/
  addMeagre : LeastSizeIn N (AdditiveIn N (MeagreIn N)) (v 3)
  /-- Uniformity of the meagre ideal. -/
  nonMeagre : LeastSizeIn N (NonIn (omegaFunsIn N) (MeagreIn N)) (v 4)
  /-- Covering number of the meagre ideal. -/
  covMeagre : LeastSizeIn N (CoveringIn (omegaFunsIn N) (MeagreIn N)) (v 5)
  /-- Dominating number. -/
  dominating : LeastSizeIn N (IsDominatingIn N) (v 6)
  /-- Cofinality of the meagre ideal. -/
  cofMeagre : LeastSizeIn N (CofinalIn N (MeagreIn N)) (v 6)
  /-- Uniformity of the null ideal. -/
  nonNull : LeastSizeIn N (NonIn (cantorRealsIn N) (NullIn N)) (v 7)
  /-- Cofinality of the null ideal. -/
  cofNull : LeastSizeIn N (CofinalIn N (NullIn N)) (v 8)
  /-- Cardinality of the powerset of the natural numbers. -/
  continuum : ContinuumIn N (v 9)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {v w : Fin 10 → ZFSet.{u}}

omit [TransitiveModel N] in
private theorem least_unique {P : ZFSet.{u} → Prop} {x y : ZFSet.{u}}
    (h : LeastSizeIn N P x) (k : LeastSizeIn N P y) : x = y := by
  rcases ZFSet.IsOrdinal.mem_trichotomous h.2.1.1 k.2.1.1 with hlt | he | hgt
  · exact (k.2.2.2 _ hlt h.2.2.1).elim
  · exact he
  · exact (h.2.2.2 _ hgt k.2.2.1).elim

/-- The model determines all ten positions, including ties. -/
theorem ExactIn.unique (h : ExactIn N v) (k : ExactIn N w) : v = w := by
  funext i
  fin_cases i
  · exact h.one.trans k.one.symm
  · exact least_unique h.addNull k.addNull
  · exact least_unique h.covNull k.covNull
  · exact least_unique h.bounding k.bounding
  · exact least_unique h.nonMeagre k.nonMeagre
  · exact least_unique h.covMeagre k.covMeagre
  · exact least_unique h.dominating k.dominating
  · exact least_unique h.nonNull k.nonNull
  · exact least_unique h.cofNull k.cofNull
  · exact (minimum_continuum_iff.mpr h.continuum).unique (minimum_continuum_iff.mpr k.continuum)

/-- An internal strict inequality of ordinals is membership. -/
def Gaps (v : Fin 10 → ZFSet.{u}) (e : Pattern 4) : Prop :=
  ∀ i : Fin 9, if e i then v i.castSucc ∈ v i.succ else v i.castSucc = v i.succ

/-- The pattern without naming any cardinals from a ground. -/
def PatternIn (N : Set ZFSet.{u}) [TransitiveModel N] (e : Pattern 4) : Prop :=
  ∃ v, ExactIn N v ∧ Gaps v e

theorem PatternIn.unique {e f : Pattern 4} (h : PatternIn N e) (k : PatternIn N f) :
    e = f := by
  obtain ⟨v, hv, he⟩ := h
  obtain ⟨w, hw, hf⟩ := k
  obtain rfl := hv.unique hw
  funext i
  have hx := he i
  have hy := hf i
  cases ha : e i <;> cases hb : f i <;>
    simp only [ha, hb, Bool.false_eq_true, ↓reduceIte] at hx hy ⊢
  · exact (ZFSet.mem_irrefl _ (hx ▸ hy)).elim
  · exact (ZFSet.mem_irrefl _ (hy ▸ hx)).elim

end TopologyByExample.Forcing.Cichon
