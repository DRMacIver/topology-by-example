/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Small

/-!
# Nontriviality of the small Boolean completion

The weakest condition supplies a nonzero principal regular open.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.ForcingPoset

universe u

/-- The weakest condition supplies a nonzero principal regular open. -/
theorem nontrivial_smallValues {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) : Nontrivial P.SmallValues := by
  let : Nonempty P.Conditionsᵒᵈ := ⟨P.cond _ P.one_mem_P⟩
  exact P.smallValuesIso.toEquiv.nontrivial

end TopologyByExample.Forcing.ForcingPoset
