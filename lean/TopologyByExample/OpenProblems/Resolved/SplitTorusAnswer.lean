/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.SplitTorus.Properties

/-!
# A homogeneous compact Hausdorff space without all interchanges

Let `α` be a transcendental number between `0` and `1`. A homeomorphism of the split torus carries
the leaf of height `t` to the leaf of height `l * t + c`. Here multiplication by `l` and by the
inverse of `l` preserves the group `ℤ + αℤ`, so `l` is `1` or `-1`. If upper sides are carried to
upper sides, then `l = 1`. So a homeomorphism that interchanges the upper sides of two points of
heights `0` and `β` exists only if `2β` belongs to `ℤ + αℤ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.SplitTorus

open TopologyByExample.SplitTorus

/-- **TBE-OP-11536.** There is a homogeneous compact Hausdorff space with two points that no
homeomorphism interchanges. -/
theorem op11536 : FrontierMined.HomeomorphismObstructionRowMUA11536 := by
  have := TranscendentalSplitTorus.t2
  exact ⟨TranscendentalSplitTorus, inferInstance, inferInstance,
    TranscendentalSplitTorus.homogeneous, TranscendentalSplitTorus.not_bihomogeneous,
    inferInstance, TranscendentalSplitTorus.compact⟩

end TopologyByExample.OpenProblems.Resolved.SplitTorus
