/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.no_volume_function: there is no volume function on all subsets of ℝ³

The item concludes that no volume function can be defined on all subsets of three-dimensional space. Its
justification is that a unit ball is equidecomposable with two disjoint unit balls, which the book proves
as Robinson's decomposition (7.S.robinson_two_balls); that fact is not a hypothesis of the statement and
is used only in the proof, which is not yet written. The statement says that no total function `μ` from
the subsets of `ℝ³` to the reals satisfies `IsVolumeFunction` (the glossary's definition of a volume
function, 7.D.volume_function), which is the book's reading of "μ is not defined for all subsets". No
degenerate-case hypothesis is added.

The item's aside that the same conclusion follows from Hausdorff's result is not formalized as a separate
claim: it is a remark pointing to the Hausdorff partition of the sphere and is not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 7.S.no_volume_function. No function `μ` on all subsets of `ℝ³` is a volume function. -/
theorem not_exists_isVolumeFunction : ¬ ∃ μ : Set R3 → ℝ, IsVolumeFunction μ := by
  sorry

end Halbeisen
