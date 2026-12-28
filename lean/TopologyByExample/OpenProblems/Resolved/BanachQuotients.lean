/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.Banach.SeparableQuotient

/-!
# The linear quotient case of TBE-OP-0477

An additive quotient onto a space homeomorphic to the countable
power of the line exists whenever the Banach space has a separable
infinite-dimensional Banach quotient. This covers weakly compactly
generated spaces and their preimages under surjections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BanachQuotients

open Banach SpmAndArxivSurveys

/-- The group quotient requested by TBE-OP-0477 for a fixed space. -/
abbrev HasGroupQuotient (E : Type) [NormedAddCommGroup E] : Prop :=
  ∃ (H : Type) (_ : AddGroup H) (_ : TopologicalSpace H) (_ : T2Space H)
    (q : E →+ H), Continuous q ∧ IsOpenMap q ∧ Surjective q ∧ Nonempty (H ≃ₜ (ℕ → ℝ))

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- A separable infinite-dimensional linear quotient suffices. -/
theorem op0477_of_hasSeparableQuotient (h : HasSeparableQuotient E) : HasGroupQuotient E := by
  obtain ⟨S, hc, e⟩ := h.exists_realPower
  exact ⟨E ⧸ S, inferInstance, inferInstance, inferInstance, S.mkQ.toAddMonoidHom,
    S.mkQL.continuous, S.isOpenMap_mkQ, S.mkQ_surjective, e⟩

/-- A solution of the Banach space separable quotient problem would
give an affirmative answer to TBE-OP-0477. -/
theorem op0477_of_separable_quotient_problem
    (h : ∀ (F : Type) [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F],
      ¬ FiniteDimensional ℝ F → HasSeparableQuotient F) :
    LeidermanMorrisTkachenkoBanachSeparableQuotientRealOmega := by
  intro F _ _ _ hi
  exact op0477_of_hasSeparableQuotient (h F (mt finiteDimensional_iff_real_image.mp hi))

/-- TBE-OP-0477 holds on weakly compactly generated spaces. -/
theorem op0477_of_weaklyCompactlyGenerated (hi : ¬ FiniteDimensional ℝ E)
    (h : IsWeaklyCompactlyGenerated E) : HasGroupQuotient E :=
  op0477_of_hasSeparableQuotient (h.hasSeparableQuotient hi)

/-- TBE-OP-0477 holds on reflexive spaces, including nonseparable ones. -/
theorem op0477_of_reflexive (hi : ¬ FiniteDimensional ℝ E)
    (h : IsReflexive E) : HasGroupQuotient E :=
  op0477_of_hasSeparableQuotient (h.hasSeparableQuotient hi)

end TopologyByExample.OpenProblems.Resolved.BanachQuotients
