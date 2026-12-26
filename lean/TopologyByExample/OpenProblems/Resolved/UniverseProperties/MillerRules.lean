/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.Theorems.UniverseProperties.NotApproximation
import TopologyByExample.Theorems.UniverseProperties.NullCovering

/-!
# Topological properties of universes: failure of the approximation principle

The rules `C2, MA => ~MB`, `Co, C2 => ~MB` and `C2, NE => ~MB` of the list in
`notes/forcing/universe-principles.yaml`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open SelectionPrinciples UniverseProperty

/-- Rule `C2, MA => ~MB`. -/
theorem C2_and_MA1_imp_not_MB (hc : C2) (h : MA1) : ¬MB :=
  not_millerApproximation_of_lt_nullCoveringNumber hc
    (SetTheory.MartinsAxiomKappa.aleph_one_lt_nullCoveringNumber h)

/-- Rule `C2, NE => ~MB`. -/
theorem C2_and_NE_imp_not_MB (hc : C2) (h : NE) : ¬MB :=
  not_millerApproximation_of_lt_nullCoveringNumber hc <| by
    rw [show CardinalCharacteristics.nullCoveringNumber = 𝔠 from h, hc]
    exact aleph_lt_aleph.mpr one_lt_two

/-- Rule `Co, C2 => ~MB`. -/
theorem Co_and_C2_imp_not_MB (hc : Co) (h : C2) : ¬MB :=
  C2_and_MA1_imp_not_MB h (Co_imp_MA1 hc)

end TopologyByExample.UniversePrinciple
