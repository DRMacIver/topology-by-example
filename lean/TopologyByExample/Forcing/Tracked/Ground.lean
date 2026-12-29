/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Lines
public import TopologyByExample.Forcing.Tracked.Persists
public import TopologyByExample.Forcing.Tracked.Saturation
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Tracked.Diamond
import TopologyByExample.Forcing.Tracked.Construction
import TopologyByExample.Forcing.Tracked.Extension
import TopologyByExample.Forcing.Tracked.Good
import TopologyByExample.Forcing.Tracked.Avoidance

/-!
# The ground-model compactification from diamond

In the ground model the guessed terminal sets give the required countable
adherence along each branch. All the remaining properties are preserved
by extensions with the same first uncountable ordinal and no new countable
subsets of old sets. In particular, new closed subsets of the remainder
can still be avoided by the tracks of the ground-model construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {H : ZFSet.{u}}

private theorem transfer_lines (ho : aleph1In W = aleph1In V)
    (hr : branches W = branches V) (ht : space W H = space V H)
    (hl : Lines V H (aleph1In V)) : Lines W H (aleph1In W) := by
  have hB : base W H (aleph1In W) = base V H (aleph1In V) := congrArg Space.B ht
  unfold Lines
  rw [hB, ho]
  intro d hd hne p hp i hi hn
  unfold nodes at hp
  rw [hr] at hp
  exact hl d hd hne p hp i hi hn

/-- A saturated table with continuous lines keeps all its compactification
properties when there are no new countable subsets of old sets. -/
theorem Splits.persists (h : Splits V H (aleph1In V)) (hs : Saturated V H)
    (hl : Lines V H (aleph1In V)) : (space V H).Persists V := by
  intro W _ hsub ho hn
  obtain ⟨he, hw, hs', hr, -⟩ := transfer hsub ho hn h hs
  have hl' := transfer_lines ho hr he hl
  rw [← he]
  exact hw.good hs' (hl'.track hs' hw) exists_end

/-- Construct a compactification in a model of diamond. Only the countable
adherence conclusion `T.Close` requires a separate preservation argument. -/
theorem exists_space (hd : DiamondIn V) (hc : CHIn V) :
    ∃ T : Space.{u}, T.Good V ∧ T.Close V ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W → aleph1In W = aleph1In V →
        (∀ A ∈ V, ∀ x ∈ W, x ⊆ A → IsCountableIn W x → x ∈ V) → T.WithTracks W := by
  obtain ⟨g, hg⟩ := exists_guesses hd hc
  obtain ⟨H, h, hf, ht⟩ := exists_construction hg
  have hl := hf.lines h aleph1In_mem subset_rfl isOrdinal_aleph1In
  have hs := hg.saturated h ht
  exact ⟨_, (h.good hs (hl.track hs h) exists_end).toGood, hg.close h ht, h.persists hs hl⟩

end TopologyByExample.Forcing.Tracked
