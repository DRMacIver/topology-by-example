/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.OCAFull
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer035
public import TopologyByExample.OpenProblems.Resolved.Helpers.OcaTrivial

/-!
# Trivial autohomeomorphisms of `βℕ \ ℕ` under a consistent hypothesis

The Open Colouring Axiom implies that every autohomeomorphism of `βℕ \ ℕ` is induced by a
bijection between cofinite sets (De Bondt, Farah and Vignati). Together with the certificate for
the axiom this gives the conclusion under a hypothesis that is consistent relative to ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.OCAZFC

open OpenProblems OpenProblems.Solutions

/-- Under the Open Colouring Axiom every autohomeomorphism of `βℕ \ ℕ` is trivial. -/
theorem trivial_autohomeo_of_oca (h : SetTheory.OCA)
    (g : BetaNatRemainder ≃ₜ BetaNatRemainder) : IsTrivialBetaNatAutohomeo g :=
  OcaTrivial.trivial_of_ocat (SetTheory.ocat_of_oca h) g

/-- The Open Colouring Axiom is certified consistent with ZFC, and it implies that every
autohomeomorphism of `βℕ \ ℕ` is trivial. -/
theorem oca_consistent_and_trivial_autohomeo :
    Nonempty (ConsistentWithZFC SetTheory.OCA) ∧ (SetTheory.OCA →
      ∀ g : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo g) :=
  ⟨⟨ocaIndependentOfZFC.toConsistentWithZFC⟩, trivial_autohomeo_of_oca⟩

end TopologyByExample.Forcing.OCAZFC
