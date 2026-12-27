/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.OpenColouring.Statement
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.OCAZFC.Independence

/-!
# Martin's axiom with the open colouring axiom for sets of size `ℵ₁`

One countable transitive model of ZFC has the profile of Martin's axiom at `ℵ₁`, satisfies the open
colouring axiom for sets of reals of size `ℵ₁`, and has `𝔠 = ℵ₂`. The theorem
`TopologyByExample.UniversePrinciple.Co_and_O1_imp_B` derives from these two axioms, in ZFC, that
completely normal compact Hausdorff spaces are sequentially compact. This consequence is not stated
here as a sentence about the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- Martin's axiom at `ℵ₁`, `𝔠 = ℵ₂` and the open colouring axiom for sets of reals of size `ℵ₁`
hold in one countable transitive model. -/
theorem realised_martinAxiom_ocaAleph1 : ∃ N : CTM.{u},
    martinAxiom.Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      Satisfies N.carrier ocaAleph1Sentence := by
  obtain ⟨N, hO, hMA, hc, -⟩ := exists_ctm_oca_aleph1_ma_aleph1.{u}
  exact ⟨N, holds_martinAxiom hMA, hc, satisfies_ocaAleph1Sentence.mpr hO⟩

end TopologyByExample.Forcing.UniverseProfile
