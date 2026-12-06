/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20
import Halbeisen.Ch20.S_cantor_characterisation

/-!
# Halbeisen 20.S.suslin_problem_equivalence: Suslin's Problem and Suslin lines

The item says that Suslin's Problem is equivalent to asking whether the chain condition implies
separability, and hence to asking whether a Suslin line exists. Both equivalences are stated as
theorems about the glossary's `SuslinProblem`, `LinOrderCCC`, `IsSeparableLinOrder` and `IsSuslinLine`.
Both use the cited characterisation of the real line (item 20.S.cantor_characterisation), taken as an
explicit hypothesis; its non-emptiness clause is the degenerate-case addition recorded in that item's file.
The existence question is rendered as the negation of the existence of a Suslin line: the item equates
Suslin's Problem with the non-existence of such a line. The book's fact that separability implies the
chain condition (Fact 20.0, item 20.0) is not needed for these two statements, so it is not assumed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Transport of separability along an order isomorphism onto the real line: a countable order-dense
set of reals pulls back along the inverse isomorphism. -/
private theorem separable_of_orderIso {P : Type u} [LinearOrder P] (e : P ≃o ℝ)
    (h : IsSeparableLinOrder ℝ) : IsSeparableLinOrder P := by
  obtain ⟨C, hC, hD⟩ := h
  refine ⟨e.symm '' C, hC.image _, fun a b hab => ?_⟩
  obtain ⟨c, hc, h1, h2⟩ := hD (e a) (e b) (e.strictMono hab)
  refine ⟨e.symm c, ⟨c, hc, rfl⟩, ?_, ?_⟩
  · exact e.lt_iff_lt.1 (by simpa using h1 : e a < e (e.symm c))
  · exact e.lt_iff_lt.1 (by simpa using h2 : e (e.symm c) < e b)

/-- Halbeisen 20.S.suslin_problem_equivalence. Assuming the cited characterisation of the real line,
Suslin's Problem holds exactly when every dense, unbounded, complete linear order that satisfies the
chain condition is separable. -/
theorem suslin_problem_iff_ccc_implies_separable
    (hC : Halbeisen.Cited.cantor_characterisation.{u}) :
    SuslinProblem.{u} ↔
      ∀ (P : Type u) [LinearOrder P], DenselyOrdered P → IsUnboundedLinOrder P →
        IsCompleteLinOrder P → LinOrderCCC P → IsSeparableLinOrder P := by
  unfold Halbeisen.Cited.cantor_characterisation at hC
  obtain ⟨⟨-, -, -, hRsep⟩, hUniq⟩ := hC
  constructor
  · intro hS P _ hD hU hCo hCCC
    by_cases hne : Nonempty P
    · obtain ⟨e⟩ := hS P hne hD hU hCo hCCC
      exact separable_of_orderIso e hRsep
    · exact ⟨∅, Set.countable_empty, fun a _ _ => absurd ⟨a⟩ hne⟩
  · intro h P inst hne hD hU hCo hCCC
    exact hUniq P hne hD hU hCo (h P hD hU hCo hCCC)

/-- Halbeisen 20.S.suslin_problem_equivalence. Assuming the cited characterisation of the real line,
Suslin's Problem holds exactly when no Suslin line exists. -/
theorem suslin_problem_iff_no_suslin_line
    (hC : Halbeisen.Cited.cantor_characterisation.{u}) :
    SuslinProblem.{u} ↔ ¬ ∃ (P : Type u) (_ : LinearOrder P), IsSuslinLine P := by
  constructor
  · rintro hS ⟨P, inst, hSusp⟩
    unfold IsSuslinLine at hSusp
    obtain ⟨hD, hU, hCo, hCCC, hNs⟩ := hSusp
    exact hNs ((suslin_problem_iff_ccc_implies_separable hC).1 hS P hD hU hCo hCCC)
  · intro h
    rw [suslin_problem_iff_ccc_implies_separable hC]
    intro P inst hD hU hCo hCCC
    by_contra hns
    exact h ⟨P, inst, by unfold IsSuslinLine; exact ⟨hD, hU, hCo, hCCC, hns⟩⟩

end Halbeisen
