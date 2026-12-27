/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Forcing.Iteration.Splice

/-!
# Finite approximations to a homogeneous set in an iteration

We use downward closed tables of conditions deciding bits of a name.
The approximation condition of Blass and Shelah (1987, Hypothesis 4.3)
can be expressed entirely in the full order, via restriction to the
initial segment in question.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- An internal downward closed table of positive decisions. -/
structure Table (Q : ForcingPoset V) (D : ZFSet.{u}) : Prop where
  mem : D ∈ V
  mono : ∀ ⦃q r i⦄, Q.Le q r → ZFSet.pair r i ∈ D → ZFSet.pair q i ∈ D

/-- Two disjoint tables which jointly decide each bit densely. -/
structure Decisions (Q : ForcingPoset V) (D E : ZFSet.{u}) : Prop where
  yes : Table Q D
  no : Table Q E
  disjoint : ∀ ⦃r i⦄, ZFSet.pair r i ∈ D → ZFSet.pair r i ∉ E
  dense : ∀ ⦃r i⦄, r ∈ Q.P → i ∈ ZFSet.omega →
    ∃ q, Q.Le q r ∧ (ZFSet.pair q i ∈ D ∨ ZFSet.pair q i ∈ E)

/-- A finite initial part of B is decided in the given color. -/
def Covers (D r B n : ZFSet.{u}) : Prop :=
  ∀ i ∈ B, i ∈ n → ZFSet.pair r i ∈ D

/-- Each finite initial part of B can be covered below r with the
projection of the witnessing condition arbitrarily refined. -/
def App (Q : ForcingPoset V) (D k r B : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ t ∈ Q.P, Q.Le t r →
    ∃ q ∈ Q.P, Q.Le q r ∧ Q.Le q (restrict t k) ∧ Covers D q B n

theorem definable_covers {D : ZFSet.{u}} (hD : D ∈ V) :
    Definable3 V (Covers D) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  exact (Delta0Pred.ball ht 1 ((Delta0Pred.mem he 0 3).imp
    (Delta0Pred.pair_mem_const ht he hD 1 0))).toDefinable

theorem definable_le_res (Q : ForcingPoset V) :
    Definable3 V (fun q t k ↦ Q.Le q (restrict t k)) :=
  (definable_le_restrict.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec Q.le_mem

theorem definable_app (Q : ForcingPoset V) {D : ZFSet.{u}} (hD : D ∈ V) :
    Definable3 V (App Q D) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have hle (i j : ℕ) := (Delta0Pred.pair_mem_const ht he Q.le_mem i j).toDefinable
  exact DefinablePred.ball_const ht TransitiveModel.omega_mem
    (DefinablePred.ball_const ht Q.P_mem ((hle 0 3).imp
      (DefinablePred.bex_const ht Q.P_mem ((hle 0 4).and
        (((definable_le_res Q).reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).and
          ((definable_covers hD).reindex (fun | 0 => 0 | 1 => 5 | _ => 2)))))))

theorem App.mono {D k r B C : ZFSet.{u}} (h : App Q D k r B) (hc : C ⊆ B) :
    App Q D k r C := by
  intro n hn t ht htr
  obtain ⟨q, hq, hr, hk, hd⟩ := h n hn t ht htr
  exact ⟨q, hq, hr, hk, fun i hi ↦ hd i (hc hi)⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

/-- The forcing at an available stage. -/
abbrev P (S : CSIterSpec M κ) {k : ZFSet.{u}} (hk : k ∈ insert κ κ) :=
  csIterPoset M S hk

theorem res_mem (hk : k ∈ insert κ κ) (hr : r ∈ (P S hβ).P) :
    restrict r k ∈ (P S hk).P :=
  csIterP_restrict_mem S (csIter_isOrdinal S hk) (csIter_mem_M S hk)
    (csIter_mem_M S hβ) hr

theorem res_self (hr : r ∈ (P S hk).P) : restrict r k = r := by
  have h := (mem_csIterP S hk).mp hr
  ext z
  rw [mem_restrict]
  refine ⟨fun hz ↦ hz.1, fun hz ↦ ⟨hz, ?_⟩⟩
  obtain ⟨i, v, rfl⟩ := h.2.1.1 z hz
  exact ⟨i, h.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩

theorem lift_le (hβ : β ∈ insert κ κ) (hb : k ⊆ β) (h : (P S hk).Le t r) :
    (P S hβ).Le t r :=
  (csIter_le_iff_of_mem S hk hβ hb h.mem_left h.mem_right).mpr h

theorem proj_le (hk : k ∈ insert κ κ) (h : (P S hβ).Le t r) (hr : r ∈ (P S hk).P) :
    (P S hk).Le (restrict t k) r := by
  have hl := csIter_le_restrict S hk hβ h
  rwa [res_self hr] at hl

theorem App.earlier (h : App (P S hβ) D l r B) (hkl : k ⊆ l) (hlβ : l ⊆ β)
    (hk : k ∈ insert κ κ) (hl : l ∈ insert κ κ) :
    App (P S hβ) D k r B := by
  intro n hn t ht htr
  obtain ⟨q, hq, hqr, hqt, hc⟩ := h n hn t ht htr
  have hle := csIter_le_restrict_self S hk hl hkl (res_mem hl ht)
  rw [restrict_restrict_of_subset hkl] at hle
  exact ⟨q, hq, hqr, hqt.trans (lift_le hβ hlβ hle), hc⟩

theorem app_iff (hk : k ∈ insert κ κ) (hb : k ⊆ β) (hr : r ∈ (P S hβ).P) :
    App (P S hβ) D k r B ↔ ∀ n ∈ ZFSet.omega, ∀ t, (P S hk).Le t (restrict r k) →
      ∃ q, (P S hβ).Le q r ∧ (P S hk).Le (restrict q k) t ∧ Covers D q B n := by
  constructor
  · intro h n hn t ht
    obtain ⟨hw, he, hwr, -⟩ := csIterConcat_props S hk hβ hb ht.mem_left hr ht
    obtain ⟨q, -, hqr, hqt, hc⟩ := h n hn _ hw hwr
    rw [he] at hqt
    exact ⟨q, hqr, proj_le hk hqt ht.mem_left, hc⟩
  intro h n hn t _ htr
  obtain ⟨q, hqr, hqt, hc⟩ := h n hn _ (csIter_le_restrict S hk hβ htr)
  exact ⟨q, hqr.mem_left, hqr, (csIter_le_restrict_self S hk hβ hb hqr.mem_left).trans
    (lift_le hβ hb hqt), hc⟩

theorem app_concat (hb : k ⊆ β) (hr : r ∈ (P S hβ).P)
    (ht : (P S hk).Le t (restrict r k))
    (hd : ∀ n ∈ ZFSet.omega, ∀ v, (P S hk).Le v t →
      ∃ q, (P S hβ).Le q r ∧ (P S hk).Le (restrict q k) v ∧ Covers D q B n) :
    App (P S hβ) D k (csIterConcat t k r) B := by
  obtain ⟨hw, he, -, -⟩ := csIterConcat_props S hk hβ hb ht.mem_left hr ht
  apply (app_iff hk hb hw).mpr
  rw [he]
  intro n hn v hv
  obtain ⟨q, hqr, hqv, hc⟩ := hd n hn v hv
  exact ⟨q, CSIter.le_concat S hk hβ hb ht hqr (hqv.trans hv), hqv, hc⟩

end TopologyByExample.Forcing.PPointLimit
