/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
public import TopologyByExample.Forcing.Capture.Iteration.Basic.RequirementTerm
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Row
public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Specifying the comparison table in a uniform formula

A row records all pairs of tags for which the first interpreted set
is forced to be a subset of the second. This rule uses only the order,
the alphabet and the table of names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CapturePatterns

open TreePoset CaptureFormula FormulaMeta

theorem uniform_forcedSub : Uniform.{u} fun V _ ρ ↦
    ForcedSub V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold ForcedSub
  uform_auto [subTest.uniform_forced]

/-- The entries form a uniform term at either width. -/
theorem entries_term (wide : Bool) : Term.{u} fun V _ _ ↦ entries V wide := by
  cases wide
  · exact term_prod .omega .aleph1
  exact term_prod .aleph1 .aleph1

/-- The comparison row is a uniform term in the order and the enumeration. -/
theorem row_term (wide : Bool) : Term.{u} fun V _ ρ ↦ row V (ρ 0) (ρ 1) (ρ 2) wide := by
  refine Term.of_mem (fun _ _ _ h ↦ row_mem (h 0) (h 1) (h 2) wide) ?_
  simp only [mem_row]
  uform_auto [entries_term wide, uniform_forcedSub]

theorem uniform_row (wide : Bool) : Uniform.{u} fun V _ ρ ↦
    ρ 0 = row V (ρ 1) (ρ 2) (ρ 3) wide :=
  (row_term wide).graph

end TopologyByExample.Forcing.CaptureIteration
