/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# A regular MCP space from one measurable cardinal

Good and Knight assume regularity throughout their paper on measurable cardinals and
monotone countable paracompactness. The grid for TBE-OP-11171 is Hausdorff but fails
regularity at the extra point.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open scoped Cardinal
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.RegularMcpQuestion

/-- Does one measurable cardinal suffice for a regular Hausdorff monotonically countably
paracompact space that fails to be collectionwise Hausdorff?
[pearl-2007-open-problems-ii, Ch. 63, Question 3.1, p. 685, regular variant] -/
@[expose] public def SingleMeasurableRegularNonCwhMcp : Prop :=
  (∃ (κ : Type) (U : Ultrafilter κ),
    ℵ₀ < #κ ∧ (∀ x : κ, U ≠ pure x) ∧
    ∀ A : ℕ → Set κ, (∀ n, A n ∈ U) → (⋂ n, A n) ∈ U) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      T3Space X ∧ IsMonotonicallyCountablyParacompact X ∧ ¬ IsCollectionwiseHausdorff X

end TopologyByExample.OpenProblems.RegularMcpQuestion
