/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Profile.Ten
public import TopologyByExample.Axioms.Independence.CohenRowTraces
public import TopologyByExample.Axioms.Independence.LaverPrinciples
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics

/-!
# The three sets of profiles and their sufficient hypotheses

Each hypothesis has a consistency certificate. As usual these
certificates concern the hypotheses. The implications to statements
about spaces are theorems in the ambient universe.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha.Transversal.Profile

open CardinalCharacteristics Forcing
open scoped Cardinal

/-- List all three sets with their exact counts, the implications
and the separate certificates for their hypotheses. -/
theorem cases :
    (Nonempty (ConsistentWithZFC LaverPrinciples) ∧
      (LaverPrinciples → spectrum = nine ∧ spectrum.card = 9)) ∧
    (Nonempty (ConsistentWithZFC SetTheory.CohenRowTraces.Hypothesis) ∧
      (SetTheory.CohenRowTraces.Hypothesis → spectrum = ten ∧ spectrum.card = 10)) ∧
    (Nonempty (ConsistentWithZFC (pseudoIntersectionNumber = 𝔠)) ∧
      (pseudoIntersectionNumber = 𝔠 → spectrum = allowed ∧ spectrum.card = 11)) :=
  ⟨⟨⟨laverPrinciplesIndependentOfZFC.toConsistentWithZFC⟩, nine_laver⟩,
    ⟨⟨CohenRowTraces.independent.toConsistentWithZFC⟩, ten_cohen⟩,
    ⟨⟨pseudoIntersectionNumberEqContinuumIndependentOfZFC.toConsistentWithZFC⟩, eleven_p⟩⟩

end TopologyByExample.Alpha.Transversal.Profile
