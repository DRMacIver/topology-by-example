/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Requests
public import TopologyByExample.Forcing.DowCompacta.Capture

/-!
# The final neighbourhood system

In the final extension the underlying ordinal is still the second
uncountable cardinal. The closed initial segments have colourings
and the block stages capture every countably infinite set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {M : CTM.{u}} {p : Plan M.carrier} {b : Book M} {G : Set ZFSet.{u}}
  {N : ZFSet.{u} → CTM.{u}}

theorem Along.complete (s : Along p.toLayout b G N (aleph2In M.carrier)) :
    Complete (N (aleph2In M.carrier)).carrier (aleph2In M.carrier)
      (history M p.toLayout G (aleph2In M.carrier)) := by
  refine ⟨s.sound.rows, fun _ h ↦ s.special h, ?_⟩
  intro D hD hs hc hi
  have hn : ∃ x, x ∈ D := by
    rcases D.eq_empty_or_nonempty with rfl | h
    · exact (hi isFiniteIn_empty).elim
    exact h
  obtain ⟨d, hd, hb, he⟩ := s.requested hD hs hc hn
  exact s.captured hd hb he hD hi

/-- Any iteration following the neighbourhood instructions yields the full system. -/
theorem Runs.principle (h : Runs p b) (hg : IsGeneric (b.poset b.index_top) G) :
    PrincipleIn (M.extend _ hg).carrier := by
  obtain ⟨N, hl, he⟩ := exists_levels (I := fsFrame M.carrier) (hb := b.mem) (hbf := b.func)
    b.index_top hg
  have s := h.along hl
  have hp : PrincipleIn (N (aleph2In M.carrier)).carrier := by
    rw [PrincipleIn, s.length]
    exact ⟨_, s.history_mem (ZFSet.mem_insert _ _), s.complete⟩
  rw [he] at hp
  exact hp

end TopologyByExample.Forcing.DowCompacta
