/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Incidence
public import TopologyByExample.Forcing.DowCompacta.Targets
public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# Uniform terms for the stage data

Express the relation already built and the countable set of centres
by formulas that work in every intermediate extension. The term for
the set of blocks also takes the finite subsets of the current stage
as an argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame TreePoset CaptureFormula

theorem term_probe : Term.{u} fun _ _ ρ ↦ probe (ρ 0) := by
  unfold probe
  uform_auto

theorem term_targets : Term.{u} fun _ _ ρ ↦ targets (ρ 0) (ρ 1) (ρ 2) := by
  refine Term.of_mem (fun _ _ _ h ↦ targets_mem (h 0) (h 1) (h 2)) ?_
  simp only [targets, ZFSet.mem_sep]
  uform_auto [term_probe]

theorem uniform_entry : Uniform.{u} fun _ _ ρ ↦
    Entry (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Entry Tested
  uform_auto [term_probe]

theorem term_square : Term.{u} fun _ _ ρ ↦ square (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  refine Term.of_mem (fun _ _ _ h ↦ square_mem (h 0) (h 1) (h 2) (h 3) (h 4)) ?_
  simp only [square, ZFSet.mem_pairSep]
  uform_auto [uniform_entry]

theorem term_blocks : Term.{u} fun _ _ ρ ↦ blocks (ρ 0) (ρ 1) (ρ 2) := by
  refine Term.of_mem (fun _ _ _ h ↦ blocks_mem (h 0) (h 1) (h 2)) ?_
  simp only [mem_blocks, Trim]
  uform_auto

theorem term_first : Term.{u} fun _ _ ρ ↦ pairFst (ρ 0) := by
  unfold pairFst
  uform_auto

theorem term_second : Term.{u} fun _ _ ρ ↦ pairSnd (ρ 0) := by
  unfold pairSnd
  uform_auto

theorem uniform_decodes : Uniform.{u} fun _ _ ρ ↦
    Decodes (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Decodes
  uform_auto

end TopologyByExample.Forcing.DowCompacta
