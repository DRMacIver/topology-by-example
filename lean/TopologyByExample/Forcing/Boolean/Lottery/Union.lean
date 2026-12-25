/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lottery.Coin

/-!
# Finite unions of possible forcing extensions

Given a finite nonempty family over a single ground, take binary
lotteries successively. The equality of outcome sets retains even
individual witnesses with no definability assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Lottery

variable {M : CTM.{u}} {I : Type*} (P : I → ForcingPoset M.carrier)

theorem finite_union {s : Set I} (hs : s.Finite) (hne : s.Nonempty) :
    ∃ Q : ForcingPoset M.carrier, Q.outcomes = ⋃ i ∈ s, (P i).outcomes := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact (Set.not_nonempty_empty hne).elim
  | @insert i s _ _ ih =>
    rw [Set.biUnion_insert]
    by_cases hn : s.Nonempty
    · obtain ⟨Q, hq⟩ := ih hn
      exact ⟨sum (P i) Q, by rw [outcomes_sum, hq]⟩
    · exact ⟨P i, by simp [Set.not_nonempty_iff_eq_empty.mp hn]⟩

theorem boolean_union [Finite I] [Nonempty I] :
    ∃ Q : ForcingPoset M.carrier, Q.booleanPoset.outcomes = ⋃ i, (P i).outcomes := by
  obtain ⟨Q, hq⟩ := finite_union P (Set.finite_univ) Set.univ_nonempty
  exact ⟨Q, by simpa only [ForcingPoset.outcomes_boolean, Set.biUnion_univ] using hq⟩

end Lottery

end TopologyByExample.Forcing
