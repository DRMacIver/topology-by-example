/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinComplete

/-!
# A weakly continuously Urysohn space

Use all ordered edges on the continuum many reserved pairs of a
selective isolated-twin subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins

open UrysohnSeparators IsolatedTwins

/-- The graph of all distinct pairs over the given subspace. -/
def complete (D : Data) : Graph := ⟨D, fun _ _ ↦ True⟩

theorem full (D : Data) : (complete D).Full := fun _ _ _ ↦ trivial

/-- The complete graph on the reserved codes. -/
abbrev universal := complete allBefore

theorem counterexample : Weak universal.Space ∧ ¬Strong universal.Space :=
  ⟨universal.weak, universal.no_strong (before_selective full_sub)
    (full allBefore) (uncountable_of_full reserve_size)⟩

end TopologyByExample.IncidentTwins
