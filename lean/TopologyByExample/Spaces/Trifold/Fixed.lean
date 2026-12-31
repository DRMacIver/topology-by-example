/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Self
public import TopologyByExample.Spaces.Trifold.Euler
public import TopologyByExample.Spaces.Trifold.Motion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed points on the triple quotient

The Lefschetz number of any homeomorphism equals the negative
Euler characteristic. In contrast the retraction to the base
provides a self-map with no fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

attribute [local instance] compact cw t2

theorem homeomorphism_fixed : HomeomorphismFixedPointProperty Space := by
  constructor
  intro f
  apply Lefschetz.lefschetz f.toContinuousMap
  rw [Lefschetz.number_homotopic (self f)]
  exact negative.ne

theorem separation : HomeomorphismFixedPointProperty Space ∧ ¬FixedPointProperty Space :=
  ⟨homeomorphism_fixed, not_fpp⟩

assert_standard_axioms separation

end TopologyByExample.TriangleGroups.Trifold
