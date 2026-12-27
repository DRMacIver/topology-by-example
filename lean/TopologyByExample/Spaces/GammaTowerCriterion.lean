/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerExamples
public import TopologyByExample.Spaces.GammaTowerNormal
public import TopologyByExample.Spaces.GammaTowerReflection

/-!
# An exact Q-set criterion for the normal successor subspace

The criterion persists even with the requirement that the entire
space fail complete normality. Countable compactness can also be
retained when already available in a counterexample.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Cardinal


/-- Stretching the score example separates the two normality requirements. -/
def splitExample (h : LargeQ) := sparse.stretch (decodable h).choose

theorem split_missing (h : LargeQ) : ¬(splitExample h).Hits :=
  fun hh ↦ sparse_missing ((sparse.stretch_hits _).mp hh)

theorem split_successors (h : LargeQ) : NormalSpace (splitExample h).increments.Space :=
  sparse.stretch_normal (decodable h).choose_spec

theorem split_not_completelyNormal (h : LargeQ) :
    ¬CompletelyNormalSpace (splitExample h).Space :=
  fun hh ↦ sparse_not_completelyNormal (sparse.reflect_completelyNormal _ hh)

theorem successor_criterion :
    (∃ C : Chain, NormalSpace C.increments.Space) ↔ LargeQ :=
  ⟨fun ⟨C, h⟩ ↦ C.largeQ_of_normal h, fun h ↦ ⟨_, split_successors h⟩⟩

theorem separation_criterion :
    (∃ C : Chain, NormalSpace C.increments.Space ∧ ¬ CompletelyNormalSpace C.Space) ↔ LargeQ :=
  ⟨fun ⟨C, h, _⟩ ↦ C.largeQ_of_normal h,
    fun h ↦ ⟨_, split_successors h, split_not_completelyNormal h⟩⟩

theorem compact_successor_criterion :
    (∃ C : Chain, CountablyCompactSpace C.Space ∧ NormalSpace C.increments.Space) ↔
      𝔱 = ℵ₁ ∧ LargeQ := by
  refine ⟨fun ⟨C, hc, hn⟩ ↦ ⟨C.least_of_hits (C.countably_compact.mp hc),
    C.largeQ_of_normal hn⟩, ?_⟩
  rintro ⟨ht, h⟩
  obtain ⟨r, hr⟩ := decodable h
  exact ⟨canonical.stretch r, (canonical.stretch r).countably_compact.mpr
    ((canonical.stretch_hits r).mpr (canonical_hits.mpr ht)), canonical.stretch_normal hr⟩

theorem realisable_successor_criterion :
    (∃ C : Chain, C.Realisable ∧ NormalSpace C.increments.Space) ↔ LargeQ := by
  refine ⟨fun ⟨C, _, hn⟩ ↦ C.largeQ_of_normal hn, fun h ↦ ?_⟩
  obtain ⟨r, hr⟩ := decodable h
  refine ⟨canonical.stretch r, (canonical.stretch r).realise_iff.mpr ?_,
    canonical.stretch_normal hr⟩
  rw [canonical.stretch_hits, canonical_hits]
  exact ne_or_eq _ _

theorem stretch_obstruction (h : LargeQ) {C : Chain}
    (hc : CountablyCompactSpace C.Space) (hn : ¬CompletelyNormalSpace C.Space) :
    ∃ D : Chain, CountablyCompactSpace D.Space ∧ NormalSpace D.increments.Space ∧
      ¬ CompletelyNormalSpace D.Space := by
  obtain ⟨r, hr⟩ := decodable h
  exact ⟨C.stretch r, (C.stretch r).countably_compact.mpr
    ((C.stretch_hits _).mpr (C.countably_compact.mp hc)), C.stretch_normal hr,
    fun he ↦ hn (C.reflect_completelyNormal _ he)⟩

end TopologyByExample.GammaTowers
