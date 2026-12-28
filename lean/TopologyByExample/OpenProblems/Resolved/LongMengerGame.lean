/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.Spaces.LexicographicRationals.Lindelof
import TopologyByExample.Spaces.LexicographicRationals.Play
import TopologyByExample.Spaces.LexicographicRationals.Selections

/-!
# Separating finite selections from the game at length ω₁

Under CH the lexicographic power of the nonnegative rationals admits single
selections at length ω₁, but ONE wins even against finite replies.

The space is a variant of the compact binary example of Dias and Tall,
*Indestructibility of compact spaces*, arXiv:1211.1719v2, Theorem 1.9, which
concerns single replies. On a compact space TWO wins with finite replies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved

open LexicographicRationals

/-- A CH counterexample to TBE-OP-2169, using a lexicographic rational power. -/
theorem not_op2169_of_ch (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ QagtPartQ1.TallSfinOmegaOneImpliesNoOneWinGfinOmegaOne := by
  classical
  intro h
  refine h Space inferInstance inferInstance lindelof (fun U ho ↦ ?_) first_wins
  obtain ⟨V, hv, hc⟩ := select ch U ho
  exact ⟨fun a ↦ {V a}, fun a W hw ↦ (Finset.mem_singleton.mp hw).symm ▸ hv a,
    by simpa using hc⟩

end TopologyByExample.OpenProblems.Resolved
