/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.Groups.AffineProfile
import TopologyByExample.Spaces.ContactRigid.Marked

/-!
# The rational affine action with continuous group operations

The marked contact construction retains double transitivity and makes the
homeomorphism group a topological group for the compact-open topology.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.AffineProfile

open TopologyByExample.AffineProfile

/-- TBE-OP-6401. Connected and doubly transitive with continuous group operations. -/
public theorem op6401 : HomeomorphismProfile00100111101100001101000 := by
  obtain ⟨t, ht, hp, hc, he, hco⟩ := ContactRigid.marked_action
    (affine ℚ) ℚ two finite_fixed
  obtain ⟨hcnt, hfo, hna, hnt, hnf, htwo, _⟩ := properties hc he
  exact ⟨ℚ, t, hcnt, hfo, hna, hnt, hco, hnf, ht, hp, htwo⟩

end TopologyByExample.OpenProblems.Resolved.AffineProfile
