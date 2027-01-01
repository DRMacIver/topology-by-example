/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.GroundFamily
import TopologyByExample.Forcing.OldReals.PrimitiveTerms

/-!
# A sentence for domination and localisation by old reals

The pairing function and the table of programs are uniform terms. They allow the
closure requirements on the family of reals to be expressed by one formula.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

namespace TopologyByExample.Forcing.OldReals

open TreePoset

/-- The closure test uses just pairing and the table of programs. -/
private theorem uniform_arithmeticFamily : Uniform.{0} fun _ _ ρ ↦ ArithmeticFamily (ρ 0) := by
  unfold ArithmeticFamily
  uform_auto [term_numPair, term_primSet]

/-- The test for a coded graph uses pairing. -/
private theorem uniform_codesGraph : Uniform.{0} fun _ _ ρ ↦ CodesGraph (ρ 0) (ρ 1) := by
  unfold CodesGraph
  uform_auto [term_numPair]

/-- Section sizes and eventual capture are uniform conditions. -/
private theorem uniform_localizesIn : Uniform.{0} fun V _ ρ ↦ LocalizesIn V (ρ 0) (ρ 1) := by
  unfold LocalizesIn
  uform_auto

/-- A single sentence expresses the old reals principle in all transitive models. -/
public theorem OldIn.hasSentence : HasSentence.{0} OldIn :=
  HasSentence.of_uniform (by
    unfold OldIn
    uform_auto [uniform_arithmeticFamily, uniform_codesGraph, uniform_localizesIn])

end TopologyByExample.Forcing.OldReals
