/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Completion
public import TopologyByExample.Forcing.Extension.Model

/-!
# A single step preserving the clopen algebra condition

The assertion to preserve is evaluated in each intermediate model using
the same ground parameters. The completion supplied by the static
hypotheses may change along the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

/-- An iterand preserving the condition on closed subsets of the completion. -/
def Step (A : Boundary.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  A.Ready N.carrier → A.Holds N.carrier →
    ∀ G (hG : IsGeneric Q G), A.Holds (N.extend Q hG).carrier

end TopologyByExample.Forcing.Tracked.Boundary
