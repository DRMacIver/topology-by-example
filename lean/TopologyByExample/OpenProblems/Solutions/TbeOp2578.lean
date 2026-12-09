/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Solutions.TbeOp2578.Main

/-!
# TBE-OP-2578: `[0, 1]^{ω₁}` does not have the complete invariance property

Weiss asked (van Mill–Reed, *Open Problems in Topology*, 1990, Chapter 5, Question A3) about the
complete invariance property of uncountable powers of `[0, 1]`; this problem is the case
`[0, 1]^{ω₁}`: is every nonempty closed subset the exact fixed-point set of a continuous
self-map? The answer is no, in ZFC: P. Koszmider, *On the complete
invariance property in some uncountable products*, Canad. Math. Bull. 35 (1992), 221–229,
Theorem 16. This file records the negative answer; the proof is in
`TopologyByExample.CompleteInvariance.not_completeInvariance_omegaOne`.

Koszmider's paper was read in full; the text of the question in van Mill–Reed was not read (its
wording is taken from the catalogue and from Koszmider's introduction). The formal proof follows
Koszmider's plan with simplifications of the agents' own, described in the modules it imports.
This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2578

/-- **TBE-OP-2578 is disproved.** Not every nonempty closed subset of `[0, 1]^{ω₁}` is the
fixed-point set of a continuous self-map (Koszmider 1992). -/
theorem disproved : ¬ Opit1SetTheoretic.WeissUnitIntervalAlephOnePowerCip :=
  CompleteInvariance.not_completeInvariance_omegaOne

end TopologyByExample.OpenProblems.Solutions.TbeOp2578
