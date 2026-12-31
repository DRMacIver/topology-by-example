/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Terms

/-!
# Definability of the point and lower limit tests

All levels, centres, and test sets may vary. The hypotheses of a preliminary test at one
level and the full conclusion over all levels are both definable over the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open FarRelationRows TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b H J U t D Z W R : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem definable3_adh : Definable3 V (Adh V) := by
  unfold Adh
  zfdef

theorem definable3_derived : Definable3 V (Derived V) := by
  unfold Derived
  zfdef

theorem definable2_closed : Definable2 V (Closed V) := by
  unfold Closed
  zfdef [definable3_adh]

theorem definable2_perfect : Definable2 V (Perfect V) := by
  refine (show Definable2 V fun a D ↦ Closed V a D ∧ (∃ x ∈ D, x = x) ∧
    ∀ x ∈ D, Derived V a D x from by
      zfdef [definable2_closed, definable3_derived]).of_iff fun _ _ ↦ ?_
  simp [Perfect]

theorem defPred_covers (hh : DefTerm V H) (ha : DefTerm V a) (hb : DefTerm V b)
    (ht : DefTerm V t) (hu : DefTerm V U) :
    DefinablePred V fun ρ ↦ Covers (H ρ) (a ρ) (b ρ) (t ρ) (U ρ) := by
  unfold Covers
  exact .ball' (.apply hh hb) (.imp (.eq' (.inter (.var 0) ha.shift) ht.shift)
    (definable_hits.app (.var 0) hu.shift))

theorem defPred_touches (hh : DefTerm V H) (ha : DefTerm V a) (hb : DefTerm V b)
    (ht : DefTerm V t) (hu : DefTerm V U) :
    DefinablePred V fun ρ ↦ Touches (H ρ) (a ρ) (b ρ) (t ρ) (U ρ) := by
  unfold Touches
  exact .bex' (.apply hh hb) (.and (.eq' (.inter (.var 0) ha.shift) ht.shift)
    (definable_hits.app (.var 0) hu.shift))

theorem defPred_within (hh : DefTerm V H) (ha : DefTerm V a) (hb : DefTerm V b)
    (hd : DefTerm V D) (ht : DefTerm V t) (hu : DefTerm V U) :
    DefinablePred V fun ρ ↦ Within (H ρ) (a ρ) (b ρ) (D ρ) (t ρ) (U ρ) := by
  unfold Within
  exact .bex' hd (.and (.not (.eq' (.var 0) ht.shift))
    (defPred_covers hh.shift ha.shift hb.shift (.var 0) hu.shift))

scoped macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible first
  | refine Definable3.app definable3_adh ?_ ?_ ?_
  | refine Definable3.app definable3_derived ?_ ?_ ?_
  | refine Definable2.app definable2_closed ?_ ?_
  | refine Definable2.app definable2_perfect ?_ ?_
  | refine defPred_covers ?_ ?_ ?_ ?_ ?_
  | refine defPred_touches ?_ ?_ ?_ ?_ ?_
  | refine defPred_within ?_ ?_ ?_ ?_ ?_ ?_)

theorem definable_spread : Definable3 V (Spread V) := by
  unfold Spread
  zfdef

theorem definable_lower : Definable3 V (Lower V) := by
  unfold Lower
  zfdef

theorem defPred_answer (hh : DefTerm V H) (hj : DefTerm V J) (ha : DefTerm V a)
    (hr : DefTerm V R) :
    DefinablePred V fun ρ ↦ Answer V (H ρ) (J ρ) (a ρ) (R ρ) := by
  unfold Answer
  exact .ball' ha (.and (definable_spread.app hh.shift ha.shift
    (defTerm_points hh.shift ha.shift hr.shift (.var 0)))
    (definable_lower.app hh.shift ha.shift (defTerm_plates hj.shift ha.shift hr.shift (.var 0))))

theorem defPred_preSpread (hh : DefTerm V H) (ha : DefTerm V a) (hb : DefTerm V b)
    (hd : DefTerm V D) (hz : DefTerm V Z) (hw : DefTerm V W) :
    DefinablePred V fun ρ ↦ PreSpread V (H ρ) (a ρ) (b ρ) (D ρ) (Z ρ) (W ρ) := by
  unfold PreSpread
  refine .ball' hz (.imp (definable3_derived.app ha.shift hd.shift (.var 0))
    (.ball' (defTerm_basic hb.shift) (.imp ?_ ?_)))
  · exact defPred_touches (hh.lift 2) (ha.lift 2) (hb.lift 2) (.var 1) (.var 0)
  exact .ball' (.insert (.const (empty_mem V)) (hw.lift 2)) (.bex' (hd.lift 3)
    (.and (.not (.eq' (.var 0) (.var 3))) (.and (.not (.mem' (.var 0) (.var 1)))
      (defPred_covers (hh.lift 4) (ha.lift 4) (hb.lift 4) (.var 0) (.var 2)))))

theorem defPred_preLower (hh : DefTerm V H) (ha : DefTerm V a) (hb : DefTerm V b)
    (hd : DefTerm V D) (hz : DefTerm V Z) :
    DefinablePred V fun ρ ↦ PreLower V (H ρ) (a ρ) (b ρ) (D ρ) (Z ρ) := by
  unfold PreLower
  refine .ball' hz (.imp (definable3_adh.app ha.shift
    (defTerm_combined hh.shift ha.shift hd.shift) (.var 0))
    (.ball' (defTerm_fin (defTerm_basic hb.shift)) (.imp ?_ ?_)))
  · exact .ball' (.var 0) (defPred_touches (hh.lift 3) (ha.lift 3) (hb.lift 3) (.var 2) (.var 0))
  exact .bex' (hd.lift 2) (.ball' (.var 1)
    (defPred_within (hh.lift 4) (ha.lift 4) (hb.lift 4)
      (defTerm_lift (hh.lift 4) (ha.lift 4) (.var 1)) (.var 3) (.var 0)))

theorem defPred_ready (hh : DefTerm V H) (hj : DefTerm V J) (ha : DefTerm V a)
    (hb : DefTerm V b) (hr : DefTerm V R) (hz : DefTerm V Z) (hw : DefTerm V W) :
    DefinablePred V fun ρ ↦ Ready V (H ρ) (J ρ) (a ρ) (b ρ) (R ρ) (Z ρ) (W ρ) := by
  unfold Ready
  exact .ball' ha (.and (defPred_preSpread hh.shift ha.shift hb.shift
    (defTerm_points hh.shift ha.shift hr.shift (.var 0)) hz.shift hw.shift)
    (defPred_preLower hh.shift ha.shift hb.shift
      (defTerm_plates hj.shift ha.shift hr.shift (.var 0)) hz.shift))

theorem defPred_avoids (hh : DefTerm V H) (ha : DefTerm V a) (hr : DefTerm V R)
    (hz : DefTerm V Z) :
    DefinablePred V fun ρ ↦ Avoids (H ρ) (a ρ) (R ρ) (Z ρ) := by
  unfold Avoids
  have he := DefTerm.const (empty_mem V)
  have hw := DefTerm.const (omega_mem (M := V))
  have h := defTerm_row ha.shift hr.shift he (.var 0)
  exact .and (.ball' hw (.and (.mem' h (.apply hh.shift ha.shift)) (.not (.mem' h hz.shift))))
    (.ball' hw (.ball' hw (.imp (.eq' h.shift (defTerm_row (ha.lift 2) (hr.lift 2) he (.var 0)))
      (.eq' (.var 1) (.var 0)))))

theorem definable_accumulates : Definable3 V (Accumulates V) := by
  unfold Accumulates
  zfdef

theorem definable_recurrent : Definable2 V (Recurrent V) := by
  unfold Recurrent
  zfdef

scoped macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible first
  | refine Definable3.app definable_spread ?_ ?_ ?_
  | refine Definable3.app definable_lower ?_ ?_ ?_
  | refine Definable3.app definable_accumulates ?_ ?_ ?_
  | refine Definable2.app definable_recurrent ?_ ?_
  | refine defPred_answer ?_ ?_ ?_ ?_
  | refine defPred_preSpread ?_ ?_ ?_ ?_ ?_ ?_
  | refine defPred_preLower ?_ ?_ ?_ ?_ ?_
  | refine defPred_ready ?_ ?_ ?_ ?_ ?_ ?_ ?_
  | refine defPred_avoids ?_ ?_ ?_ ?_)

end TopologyByExample.Forcing.SplittingLimit
