/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinNonHereditaryNormal
public import TopologyByExample.Spaces.RudinNonScattered
public import TopologyByExample.Spaces.RudinCardinalCases

/-!
# Reader-facing statements for Rudin's space

This module assembles the exact closed-tail obstruction used in the exposition
and imports the complete main-property profile on the single original carrier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.RudinDowker

/-- The closed tails decrease to the empty set, but every sequence of open
neighbourhoods of them has a common point. -/
theorem closed_tail_obstruction :
    (∀ n, IsClosed (closedTail n)) ∧ Antitone closedTail ∧ (⋂ n, closedTail n) = ∅ ∧
      ∀ U : ℕ → Set Space, (∀ n, IsOpen (U n)) → (∀ n, closedTail n ⊆ U n) →
        (⋂ n, U n).Nonempty :=
  ⟨isClosed_closedTail, closedTail_antitone, iInter_closedTail, iInter_open_closedTail_nonempty⟩

end TopologyByExample.RudinDowker
