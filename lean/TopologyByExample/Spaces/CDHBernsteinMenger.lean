/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinOpen
public import TopologyByExample.Spaces.CDHBernsteinSelection

/-!
# Bernstein subspaces are not Menger

A nonempty perfect set in a Polish space contains a copy of Cantor
space, so no such set is contained in the complement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal CoverGames

variable {V : Type} [TopologicalSpace V] [PolishSpace V] {X : Set V}

/-- A nonempty perfect subset of a Polish space is uncountable. -/
theorem perfect_uncountable {K : Set V} (hk : Perfect K) (hne : K.Nonempty) :
    ¬K.Countable := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable V
  obtain ⟨f, hr, _, hi⟩ := hk.exists_nat_bool_injection hne
  intro hc
  have h := le_aleph0_iff_set_countable.mpr (hc.mono hr)
  rw [mk_range_eq _ hi, card_bits] at h
  exact aleph0_lt_continuum.not_ge h

/-- Neither side of a Bernstein partition in a nonempty perfect Polish
space is Menger. -/
theorem Bernstein.not_menger [Nonempty V] [PerfectSpace V] (hX : Bernstein X) :
    ¬ Wins .point .fin .sequence X := by
  intro h
  obtain ⟨K, hk, hne, hs⟩ := remainder h hX.dense hX.compl.dense
  exact perfect_uncountable hk hne (hX.compl.closed_countable hk.isClosed hs)

end TopologyByExample.CDHBernstein
