/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingHObstructions

/-!
# Reader-facing assertions for Bing's Example H

The closed discrete cover is stated as a single assertion for the exposition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.BingExampleH

/-- The displayed height levels form a countable closed discrete cover. -/
theorem closed_discrete_cover :
    (∀ n, IsClosed (closedLayer n)) ∧ (∀ n, IsDiscrete (closedLayer n)) ∧
      (⋃ n, closedLayer n) = univ :=
  ⟨isClosed_closedLayer, isDiscrete_closedLayer, iUnion_closedLayer⟩

end TopologyByExample.BingExampleH
