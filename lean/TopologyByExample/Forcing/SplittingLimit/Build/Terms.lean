/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Records
public import TopologyByExample.Forcing.SplittingLimit.Terms

/-!
# Terms for records and finite blocks

These substitution lemmas express the conditions on finite blocks inside the transitive
model. The tactic extensions are local to the construction of the inverse system.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b c z r f k n U K : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem defTerm_pack (ha : DefTerm V a) (hb : DefTerm V b)
    (hz : DefTerm V z) (hf : DefTerm V f) :
    DefTerm V fun ρ ↦ pack (a ρ) (b ρ) (z ρ) (f ρ) :=
  .pair ha (.pair hb (.pair hz hf))

theorem defTerm_low (hr : DefTerm V r) : DefTerm V fun ρ ↦ low (r ρ) := defTerm_fst hr

theorem defTerm_high (hr : DefTerm V r) : DefTerm V fun ρ ↦ high (r ρ) :=
  defTerm_fst (defTerm_snd hr)

theorem defTerm_pin (hr : DefTerm V r) : DefTerm V fun ρ ↦ pin (r ρ) :=
  defTerm_fst (defTerm_snd (defTerm_snd hr))

theorem defTerm_book (hr : DefTerm V r) : DefTerm V fun ρ ↦ book (r ρ) :=
  defTerm_snd (defTerm_snd (defTerm_snd hr))

theorem defTerm_centre (hr : DefTerm V r) : DefTerm V fun ρ ↦ centre (r ρ) :=
  .inter (defTerm_pin hr) (defTerm_low hr)

theorem defTerm_block (hr : DefTerm V r) (hn : DefTerm V n) :
    DefTerm V fun ρ ↦ block (r ρ) (n ρ) :=
  .apply (defTerm_book hr) hn

theorem defTerm_window (ha : DefTerm V a) (hf : DefTerm V f) (hn : DefTerm V n) :
    DefTerm V fun ρ ↦ window (a ρ) (f ρ) (n ρ) :=
  .sep ha (.mem' (.apply hf.shift (.var 0)) hn.shift)

theorem defPred_inside (hK : DefTerm V K) (hb : DefTerm V b) (hz : DefTerm V z)
    (hu : DefTerm V U) :
    DefinablePred V fun ρ ↦ Inside (K ρ) (b ρ) (z ρ) (U ρ) :=
  .ball' hK (.imp (.eq' (.inter (.var 0) hb.shift) hz.shift)
    (definable_hits.app (.var 0) hu.shift))

theorem defPred_meets (hK : DefTerm V K) (hb : DefTerm V b) (hz : DefTerm V z)
    (hu : DefTerm V U) :
    DefinablePred V fun ρ ↦ Meets (K ρ) (b ρ) (z ρ) (U ρ) :=
  .bex' hK (.and (.eq' (.inter (.var 0) hb.shift) hz.shift)
    (definable_hits.app (.var 0) hu.shift))

theorem defTerm_good (hK : DefTerm V K) (hr : DefTerm V r) (hu : DefTerm V U)
    (hn : DefTerm V n) :
    DefTerm V fun ρ ↦ good (K ρ) (r ρ) (U ρ) (n ρ) :=
  .sep (defTerm_block hr hn)
    (defPred_inside hK.shift (defTerm_low hr.shift) (.var 0) hu.shift)

theorem defPred_many (hk : DefTerm V k) (hn : DefTerm V n) (ha : DefTerm V a) :
    DefinablePred V fun ρ ↦ Many V (k ρ) (n ρ) (a ρ) :=
  definable_hasInjectionIn.app (.prod hk hn) ha

theorem definable_occurs : Definable3 V Occurs := by
  unfold Occurs block book
  zfdef

theorem definable_fork : Definable3 V Fork := by
  unfold Fork
  zfdef

scoped macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible first
  | refine defTerm_pack ?_ ?_ ?_ ?_
  | refine defTerm_low ?_
  | refine defTerm_high ?_
  | refine defTerm_pin ?_
  | refine defTerm_book ?_
  | refine defTerm_centre ?_
  | refine defTerm_block ?_ ?_
  | refine defTerm_window ?_ ?_ ?_
  | refine defPred_inside ?_ ?_ ?_ ?_
  | refine defPred_meets ?_ ?_ ?_ ?_
  | refine defTerm_good ?_ ?_ ?_ ?_
  | refine defPred_many ?_ ?_ ?_
  | refine Definable2.app definable_hasInjectionIn ?_ ?_
  | refine Definable3.app definable_occurs ?_ ?_ ?_
  | refine Definable3.app definable_fork ?_ ?_ ?_)

theorem definable_sound : Definable2 V (Sound V) := by
  unfold Sound Late
  zfdef

theorem definable_grows : Definable3 V (Grows V) := by
  unfold Grows Late
  zfdef

theorem definable_sparse : Definable2 V (Sparse V) := by
  unfold Sparse Late lost
  zfdef

end TopologyByExample.Forcing.SplittingLimit.Build
