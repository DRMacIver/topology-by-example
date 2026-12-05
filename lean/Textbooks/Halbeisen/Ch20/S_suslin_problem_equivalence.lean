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

/-- Halbeisen 20.S.suslin_problem_equivalence. Assuming the cited characterisation of the real line,
Suslin's Problem holds exactly when every dense, unbounded, complete linear order that satisfies the
chain condition is separable. -/
theorem suslin_problem_iff_ccc_implies_separable
    (hC : Halbeisen.Cited.cantor_characterisation.{u}) :
    SuslinProblem.{u} ↔
      ∀ (P : Type u) [LinearOrder P], DenselyOrdered P → IsUnboundedLinOrder P →
        IsCompleteLinOrder P → LinOrderCCC P → IsSeparableLinOrder P := by
  sorry

/-- Halbeisen 20.S.suslin_problem_equivalence. Assuming the cited characterisation of the real line,
Suslin's Problem holds exactly when no Suslin line exists. -/
theorem suslin_problem_iff_no_suslin_line
    (hC : Halbeisen.Cited.cantor_characterisation.{u}) :
    SuslinProblem.{u} ↔ ¬ ∃ (P : Type u) (_ : LinearOrder P), IsSuslinLine P := by
  sorry

end Halbeisen
