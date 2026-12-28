/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Spaces.DiscreteSourceCardinalities

/-!
# The Katětov extension of the discrete power set of the reals

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.DiscreteSourceCardinalities

theorem katetov_nontrivial : Nontrivial (KatetovExtension PowerSetReals) := by
  have := powerSetReals_uncountable
  exact KatetovExtension.nontrivial_iff.mpr inferInstance

theorem katetov_nonempty : Nonempty (KatetovExtension PowerSetReals) := by
  have := katetov_nontrivial
  exact inferInstance

end TopologyByExample.DiscreteSourceCardinalities
