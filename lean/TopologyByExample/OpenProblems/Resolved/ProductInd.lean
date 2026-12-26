/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
import TopologyByExample.OpenProblems.Resolved.SmallInd

/-!
# Products of compacta of small inductive dimension one

For compact Hausdorff spaces with `ind X ≤ 1` and `ind Y ≤ 1` we have `ind (X × Y) ≤ 2`: the
boundary of a rectangle is a union of two closed sets of dimension at most one whose intersection
is zero-dimensional. So the value three does not occur.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.SmallInd

/-- The small inductive dimension of a product of two one-dimensional compacta is not three. -/
theorem op1177 : ¬ ContinuaAndDimension.CompactProductSmallIndExceedsSum := by
  rintro ⟨X, Y, _, _, _, _, _, _, hX, -, hY, -, -, h⟩
  exact h (prod_le_two hX hY)

end TopologyByExample.OpenProblems.Resolved.SmallInd
