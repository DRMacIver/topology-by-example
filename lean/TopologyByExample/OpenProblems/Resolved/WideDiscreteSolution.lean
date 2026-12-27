/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.WideDiscreteObstruction

/-!
# The D-property of the first uncountable power of the real line

The power of the discrete naturals with `ω₁` coordinates is not a D-space, by a theorem
of Hirata and Yajima. It is a closed subspace of the power of the real line.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.WideDiscrete

open Cardinal

/-- TBE-OP-0373: the power of the real line with `ω₁` coordinates is not a D-space. -/
theorem op0373 : ¬QagtPartQ2.TkachukRealPowerOmegaOneIsDSpace := by
  have : Uncountable OrdinalCombinatorics.OmegaOne := by
    apply aleph0_lt_mk_iff.mp
    change ℵ₀ < #(Ordinal.omega (0 + 1)).ToType
    rw [mk_toType, Ordinal.card_omega, zero_add]
    exact aleph0_lt_aleph_one
  exact TopologyByExample.WideDiscrete.reals (I := OrdinalCombinatorics.OmegaOne)

end TopologyByExample.OpenProblems.Resolved.WideDiscrete
