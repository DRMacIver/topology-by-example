/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Formula.Terms

/-!
# A formula for the original forcing

The parameters of each condition include the sets of reals, relations
and boxes of the extension in which the order is chosen. The formula
describes the field, the comparison relation and the largest condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single.Formula

open TransitiveModel TreePoset CaptureFormula
open FarRelationRows (fst snd)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {τ φ J P L o : ZFSet.{u}}
variable {a b c : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem term_pars (ha : Term a) (hb : Term b) (hc : Term c) :
    Term fun V _ ρ ↦ pars V {∅} (a V ρ) (b V ρ) (c V ρ) := by
  unfold pars rlsq natPairs realsIn
  uform_auto [ha, hb, hc, term_boxes]

theorem term_restr (ha : Term a) (hb : Term b) (hc : Term c) :
    Term fun V _ ρ ↦ restr V {∅} (a V ρ) (b V ρ) (c V ρ) := by
  have h : Term.{u} fun V _ ρ ↦ restr V {∅} (ρ 0) (ρ 1) (ρ 2) := by
    refine Term.of_mem (fun V _ _ h ↦ restr_mem (singleton_mem (empty_mem V)) (h 0) (h 1) (h 2))
      ?_
    have h : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ ρ 1 ∧ Fits V {∅} (ρ 2) (ρ 3) (ρ 0) := by
      unfold Fits rlsq natPairs realsIn NearIn
      uform_auto
    exact h.of_iff fun _ _ _ _ ↦ mem_restr.symm
  exact h.substitute (.cons ha (.cons hb (.last hc)))

theorem small : Uniform.{u} fun V _ ρ ↦ Small V {∅} (ρ 0) (ρ 1) (ρ 2) := by
  unfold Small SmallAt rlsq natPairs realsIn NearIn
  uform_auto [term_sec]

theorem conditions : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ conds V {∅} (ρ 1) (ρ 2) (ρ 3) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 0 ∈ ZFSet.prod (ZFSet.prod (ctbl V (ρ 1))
        (ctbl V (powersetIn V (bxs V {∅}) \ ρ 3))) {pars V {∅} (ρ 1) (ρ 2) (ρ 3)} ∧
      Small V {∅} (ρ 1) (ρ 2) (sup (ρ 0)) := by
    unfold ctbl sup
    uform_auto [term_boxes, term_pars, term_fst, small]
  exact h.of_iff fun _ _ _ _ ↦ by rw [conds, ZFSet.mem_sep, proms, one_fms]

theorem order : Uniform.{u} fun V _ ρ ↦ CondLe V {∅} (ρ 0) (ρ 1) := by
  unfold CondLe pro sup
  uform_auto [term_restr, term_fst, term_snd]

/-- The three sets of the forcing before coding the order on pairs. -/
@[expose] def Raw (V : Set ZFSet.{u}) [TransitiveModel V] (τ φ J P L o : ZFSet.{u}) : Prop :=
  (∀ p ∈ V, p ∈ P ↔ p ∈ conds V {∅} τ φ J) ∧
  (∀ z ∈ V, z ∈ L ↔ ∃ q ∈ P, ∃ p ∈ P, z = ZFSet.pair q p ∧ CondLe V {∅} q p) ∧
  o = cond V {∅} τ φ J ∅ ∅

theorem raw : Uniform.{u} fun V _ ρ ↦ Raw V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Raw cond
  uform_auto [conditions, order, term_pars]

theorem raw_iff (S : Single V {∅} τ φ J ∅) (hP : P ∈ V) (hL : L ∈ V) :
    Raw V τ φ J P L o ↔ P = S.poset.P ∧ L = S.poset.le ∧ o = S.poset.one := by
  constructor
  · rintro ⟨hp, hl, ho⟩
    obtain rfl : P = S.poset.P := ZFSet.ext fun x ↦
      ⟨fun hx ↦ (hp _ (trans hP hx)).mp hx, fun hx ↦ (hp _ (trans S.poset.P_mem hx)).mpr hx⟩
    refine ⟨rfl, ZFSet.ext fun z ↦ ?_, ho⟩
    exact ⟨fun hz ↦ ZFSet.mem_pairSep.mpr ((hl z (trans hL hz)).mp hz),
      fun hz ↦ (hl z (trans S.poset.le_mem hz)).mpr (ZFSet.mem_pairSep.mp hz)⟩
  · rintro ⟨rfl, rfl, rfl⟩
    exact ⟨fun _ _ ↦ Iff.rfl, fun _ _ ↦ ZFSet.mem_pairSep, rfl⟩

end TopologyByExample.Forcing.PointProduct.Single.Formula
