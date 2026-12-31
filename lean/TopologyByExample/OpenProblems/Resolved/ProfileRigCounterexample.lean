/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigPower
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A Raĭkov complete minimal group with nonminimal countable power

A single group can encode the entire sequence of actions from the
nonminimal product of locally compact minimal groups. The restricted
product of affine groups forces the local actions to be trivial on a
uniform tail near the identity. Passing to countably many copies allows
a strictly coarser topology, using one action in each copy.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


/-- A complete minimal group can have a nonminimal countable power. -/
theorem op2001 : ¬ RecentProgress3Part1.CountablePowerOfRaikovCompleteMinimalGroupIsMinimal := by
  obtain ⟨F, t, good, h⟩ := exists_family
  intro hall
  exact Family.power h (hall F.Bundle (Family.complete F) (Family.minimal good))

/-- Consequently arbitrary powers of complete minimal groups can fail
to be minimal. -/
theorem op0469 : ¬ QagtPartQ3.DikranjanHePengArbitraryPowersCompleteMinimalGroups := by
  intro hall
  exact op2001 fun G _ _ hc hm ↦ hall G ℕ hm hc

assert_standard_axioms op2001
assert_standard_axioms op0469

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
