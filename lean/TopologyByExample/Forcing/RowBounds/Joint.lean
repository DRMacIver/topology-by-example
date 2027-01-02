/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Product
public import TopologyByExample.Forcing.RowBounds.Category
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Matching the category cardinals

The two hypotheses for comparing row ideals have certificates with
the same small uniformity number and large covering number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

open CardinalCharacteristics
open scoped Cardinal

/-- The row bounds are consistent with small uniformity and large covering. -/
theorem with_category : Nonempty (ConsistentWithZFC (Hypothesis ∧
    meagreUniformityNumber = ℵ₁ ∧ ℵ₁ < meagreCoveringNumber)) := by
  obtain ⟨K, hp, hc, hu, hv⟩ := model_with_category.{0}
  exact positive_certificate K hp hc hu hv

assert_standard_axioms with_category

end TopologyByExample.Forcing.RowBounds

end
