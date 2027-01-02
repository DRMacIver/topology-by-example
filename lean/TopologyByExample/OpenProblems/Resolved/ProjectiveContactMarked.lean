/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.Groups.ProjectiveProfile
import TopologyByExample.Spaces.ContactRigid.Marked

/-!
# The projective action with continuous group operations

The projective line over the algebraic closure of the rationals has a
topology for which the full homeomorphism group is doubly transitive
while each homeomorphism has a fixed point.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveAction

open TopologyByExample.ProjectiveAction

/-- TBE-OP-6402. Doubly transitive with fixed points and continuous composition. -/
public theorem op6402 : HomeomorphismProfile00100111101110001101000 := by
  let K := AlgebraicClosure ℚ
  have : Countable K := countable_field
  obtain ⟨t, ht, hp, hc, he, hco⟩ := ContactRigid.marked_action
    (projective K) (Option K) two finite_fixed
  obtain ⟨hcnt, hfo, hna, hnt, hfpp, htwo⟩ := properties hc he
  exact ⟨Option K, t, hcnt, hfo, hna, hnt, hco, hfpp, ht, hp, htwo⟩

end TopologyByExample.OpenProblems.Resolved.ProjectiveAction
