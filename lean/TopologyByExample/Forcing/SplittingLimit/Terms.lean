/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Instructions

/-!
# Definable terms for the tests on binary levels

Terms for projections, lifts, and pages can be substituted under quantifiers by the usual
rules for definability. The tactic extensions in this file are scoped to `SplittingLimit`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open FarRelationRows TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a i j H J Z C r : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem defTerm_fin (ha : DefTerm V a) : DefTerm V fun ρ ↦ finSubsetsIn V (a ρ) := by
  refine .of_mem (fun ρ h ↦ finSubsetsIn_mem (ha.mem ρ h)) ?_
  refine ((DefinablePred.subset' (.var 0) ha.shift).and
    (definable1_isFiniteIn.app (.var 0))).of_iff fun ρ hρ ↦ ?_
  rw [mem_finSubsetsIn (ha.mem _ fun i ↦ hρ (i + 1))]
  exact (and_iff_right (hρ 0)).symm

theorem defTerm_basic (ha : DefTerm V a) : DefTerm V fun ρ ↦ basic V (a ρ) := by
  refine .of_mem (fun ρ h ↦ basic_mem (ha.mem ρ h)) ?_
  let h := defTerm_fin ha.shift
  have hf := defTerm_fst (DefTerm.var (V := V) 0)
  have hs := defTerm_snd (DefTerm.var (V := V) 0)
  refine ((DefinablePred.eq' (.var 0) (.pair hf hs)).and
    ((DefinablePred.mem' hf h).and (.subset' hs hf))).of_iff fun ρ hρ ↦ ?_
  refine ⟨fun ⟨he, hm, hu⟩ ↦ ?_, mem_basic⟩
  exact he.symm ▸ pair_mem_basic.mpr ⟨hm, mem_finSubsetsIn_of_subset
    (ha.mem _ fun i ↦ hρ (i + 1)) hm hu, hu⟩

theorem defTerm_row (ha : DefTerm V a) (hz : DefTerm V Z) (hi : DefTerm V i) (hj : DefTerm V j) :
    DefTerm V fun ρ ↦ row (a ρ) (Z ρ) (i ρ) (j ρ) := by
  unfold row
  exact .sep ha (.mem' (.pair hi.shift (.pair hj.shift (.var 0))) hz.shift)

theorem defTerm_points (hh : DefTerm V H) (ha : DefTerm V a) (hz : DefTerm V Z) (hi : DefTerm V i) :
    DefTerm V fun ρ ↦ points (H ρ) (a ρ) (Z ρ) (i ρ) := by
  unfold points
  exact .sep (.apply hh ha) (.bex' ha.shift (.eq'
    (defTerm_row ha.shift.shift hz.shift.shift hi.shift.shift (.var 0)) (.var 1)))

theorem defTerm_plates (hj : DefTerm V J) (ha : DefTerm V a) (hz : DefTerm V Z) (hi : DefTerm V i) :
    DefTerm V fun ρ ↦ plates (J ρ) (a ρ) (Z ρ) (i ρ) := by
  unfold plates
  have hf := defTerm_fst (DefTerm.var (V := V) 0)
  exact .sep hj (.and (.mem' hf ha.shift)
    (.mem' (.pair hi.shift (.pair hf (.const (empty_mem V)))) hz.shift))

theorem defTerm_combined (hh : DefTerm V H) (ha : DefTerm V a) (hz : DefTerm V Z) :
    DefTerm V fun ρ ↦ combined (H ρ) (a ρ) (Z ρ) := by
  unfold combined
  exact .sep (.apply hh ha) (.bex' hz.shift
    (.mem' (.var 1) (defTerm_lift hh.shift.shift ha.shift.shift (.var 0))))

theorem defTerm_paths (hc : DefTerm V C) : DefTerm V fun ρ ↦ paths V (C ρ) := by
  unfold paths
  have hw := DefTerm.const (omega_mem (M := V))
  have he := DefTerm.const (empty_mem V)
  exact .sep (.funsIn hw hw) (.and (.eq' (.apply (.var 0) he) he)
    (.ball' hw (.mem' (.pair (.apply (.var 1) (.var 0)) (.apply (.var 1)
      (.insert (.var 0) (.var 0)))) (defTerm_fst hc.shift.shift))))

theorem defTerm_output (ha : DefTerm V a) (hc : DefTerm V C) (hr : DefTerm V r) :
    DefTerm V fun ρ ↦ output (a ρ) (C ρ) (r ρ) := by
  unfold output triples
  exact .sep (.prod ha (.prod ha ha))
    (.bex' (.const omega_mem) (.mem' (.pair (.apply hr.shift.shift (.var 0)) (.var 1))
      (defTerm_snd hc.shift.shift)))

scoped macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible first
  | refine defTerm_basic ?_
  | refine defTerm_fin ?_
  | refine defTerm_fst ?_
  | refine defTerm_snd ?_
  | refine defTerm_lift ?_ ?_ ?_
  | refine defTerm_row ?_ ?_ ?_ ?_
  | refine defTerm_points ?_ ?_ ?_ ?_
  | refine defTerm_plates ?_ ?_ ?_ ?_
  | refine defTerm_combined ?_ ?_ ?_
  | refine defTerm_paths ?_
  | refine defTerm_output ?_ ?_ ?_
  | refine Definable2.app definable_hits ?_ ?_)

end TopologyByExample.Forcing.SplittingLimit
