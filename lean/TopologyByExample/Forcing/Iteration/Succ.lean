/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.SuccRecover

/-!
# Splitting a successor extension in a countable support iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CSIterSucc

namespace Stage

variable (s : Stage.{u}) {p q r : ZFSet.{u}}

/-- Split a successor extension, identifying the actual iterand by an equality
of forcing posets. Conditions with active last coordinate supply members of the
generic filter on the iterand. -/
theorem split {K : Set ZFSet.{u}} (hK : IsGeneric s.pre K) (he : s.K = K)
    {Q : ForcingPoset (s.M.extend s.pre hK).carrier} (hQ : s.Q.eval hK = Q) :
    ∃ H, ∃ hH : IsGeneric Q H,
      s.after.carrier = ((s.M.extend s.pre hK).extend Q hH).carrier ∧
      ∀ p ∈ s.J, s.α ∈ dom p → val K (apply p s.α) ∈ H := by
  subst K Q
  exact ⟨s.H, s.hH, s.after_eq_step, fun _ hp ↦ s.coord_mem hp⟩

end Stage

end CSIterSucc

end TopologyByExample.Forcing
