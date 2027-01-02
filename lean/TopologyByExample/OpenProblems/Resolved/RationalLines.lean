/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.AffineLineTests.Rational

/-!
# A plane whose homeomorphism group is discrete

The space is `TopologyByExample.RationalLinePlane`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RationalLines

open RationalLinePlane

/-- TBE-OP-11550 holds in the rational plane with cofinite tests on all affine lines. -/
theorem op11550 : FrontierMined.HomeomorphismObstructionRowMUA11550 :=
  ⟨RationalLinePlane, inferInstance, inferInstance, not_torsionHomeomorphismGroup, inferInstance,
    inferInstance, not_t2Space, not_compactSpace⟩

end TopologyByExample.OpenProblems.Resolved.RationalLines
