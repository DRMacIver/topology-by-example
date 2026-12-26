/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.Theorems.LexicographicPlay

/-!
# Separating single selections from the game at length ω₁

Under CH the lexicographic cube has the selection property, yet ONE wins the
corresponding game by splitting at each successive bit.

This construction is due to Dias and Tall, *Indestructibility of compact
spaces*, arXiv:1211.1719v2, Theorem 1.9, Corollary 3.11 and Proposition 3.14.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- A CH counterexample to TBE-OP-1325, using the lexicographic binary cube. -/
theorem not_op1325_of_ch (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ QagtPartQ1.TallS1OmegaOneImpliesNoOneWinG1OmegaOne :=
  fun h ↦ h LexicographicOmegaOne.Space inferInstance inferInstance inferInstance
    (LexicographicOmegaOne.select ch) LexicographicOmegaOne.first_wins

end TopologyByExample.OpenProblems.Resolved
