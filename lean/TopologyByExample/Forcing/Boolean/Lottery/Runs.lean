/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lottery.Atomic
public import TopologyByExample.Forcing.Boolean.Tower.Flatten
public import TopologyByExample.Forcing.Boolean.Replay

/-!
# One presentation of the endpoint of a run

The identity step provides a uniform starting point even for an
empty history. Every positive-length strict recipe gives a proper
extension by one ground forcing at a suitable generic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace CTM

variable {M N K : CTM.{u}} {φ : CTM.{u} → Prop}

/-- Present the entire run as an extension of its initial ground. -/
def History.flatten (t : History M N) : Step M N := (Step.unit M).flatten t

theorem History.flatten_append (s : History M N) (t : History N K) :
    (s.append t).flatten = s.flatten.flatten t :=
  Step.flatten_append _ _ _

/-- Retrieve an arbitrary intermediate generic using the final filter. -/
theorem History.recover (s : History M N) (r : Step N K) {L : CTM.{u}} (t : History K L) :
    let j := s.flatten.join r
    j.projection.push (j.stage.second ((j.result.initial t).preimage
      (s.append (.cons r t)).flatten.filter)) = r.filter := by
  rw [flatten_append]
  exact Step.recover s.flatten r t

theorem History.StrictBoolean.strict {t : History M N} (ht : t.StrictBoolean) (hn : 0 < t.length) :
    M.carrier ⊂ N.carrier := by
  cases t with
  | nil => exact (Nat.not_lt_zero _ hn).elim
  | cons s rest => exact ⟨s.subset.trans rest.subset, fun h => ht.1.2 (rest.subset.trans h)⟩

theorem Recipe.strict_run {n : ℕ} (r : Recipe φ (n + 1) M) :
    ∃ N, M.carrier ⊂ N.carrier ∧ φ N ∧ Nonempty (History M N) := by
  obtain ⟨N, h, t, hl, ht⟩ := r.boolean_isBoolean.run
  exact ⟨N, ht.strict (hl.symm ▸ Nat.succ_pos n), h, ⟨t⟩⟩

end CTM

end TopologyByExample.Forcing
