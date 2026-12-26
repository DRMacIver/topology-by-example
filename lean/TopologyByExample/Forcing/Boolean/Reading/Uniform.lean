/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.CheckTerm
public import TopologyByExample.Forcing.Boolean.Reading.TableCode
public import TopologyByExample.Forcing.Boolean.Uniform
public import TopologyByExample.Forcing.FormulaMeta.Apply

/-!
# Enumerations inside uniform forcing assertions

The test for a complete table of names can be used when the order,
the index sets and the universe vary. This allows an earlier forcing
to choose a table for a later one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

open TreePoset CaptureFormula FormulaMeta

theorem uniform_catalogCode : Uniform.{u} fun V _ ρ ↦
    CatalogCode V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold CatalogCode
  uform_auto [Uniform.isName, Uniform.forcesMem, Uniform.forcesEq]

theorem uniform_rowCode : Uniform.{u} fun V _ ρ ↦
    RowCode V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) :=
  rowFormula.forced_terms (.var 1) (.var 2) (.var 0)
    (.cons (.var 5) (.cons (.var 3) (.last (Term.checkName (.var 0) (.var 4)))))

/-- A table of names, defined uniformly in all the parameters. -/
theorem uniform_tableCode : Uniform.{u} fun V _ ρ ↦
    TableCode V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold TableCode
  uform_auto [Uniform.isName, uniform_rowCode, uniform_catalogCode]

end TopologyByExample.Forcing.ForcingPoset
