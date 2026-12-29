/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.CCCClubs
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Guessing a subclub after ccc forcing

In a ccc extension of a model of diamond-star each club contains a ground
club. The old lists guess the initial segments of that smaller club on a
club of stages. Only countability of the lists and this restricted guessing
property will be used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.ClubLabels

open Forcing Forcing.TransitiveModel

/-- Countable lists on ω₁ that guess initial segments of a subclub. -/
@[expose] def Guesses (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ D ∈ M, (∀ a ∈ aleph1In M, IsCountableIn M (Forcing.apply D a)) ∧
    ∀ A ∈ M, IsClubIn M A → ∃ B ∈ M, IsClubIn M B ∧ B ⊆ A ∧
      ∃ C ∈ M, IsClubIn M C ∧ ∀ a ∈ C, B ∩ a ∈ Forcing.apply D a

/-- The restricted guessing property is expressed by a closed sentence. -/
theorem sentence : HasSentence.{0} Guesses :=
  HasSentence.of_uniform (by unfold Guesses; uform_auto)

/-- The original lists suffice for all new clubs. -/
theorem extension (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hd : DiamondStarIn M.carrier) (hc : HasCCC M.carrier P) (hg : IsGeneric P G) :
    Guesses (M.extend P hg).carrier := by
  obtain ⟨D, hD, -, hd, hguess⟩ := hd
  have hup := subset_genericExtension P hg.one_mem
  have he := ccc_aleph1In_eq M P hc hg
  refine ⟨D, hup hD, ?_, fun A hA hcl ↦ ?_⟩
  · intro a ha
    obtain ⟨f, hf, hi⟩ := (hd a (he ▸ ha)).1
    exact ⟨f, hup hf, hi⟩
  obtain ⟨B, hB, hb, hsub⟩ := ccc_club_contains_ground_club M P hc hg hA hcl
  obtain ⟨C, hC, hcc, hh⟩ := hguess B ((mem_powersetIn aleph1In_mem).mpr ⟨hB, hb.1⟩)
  exact ⟨B, hup hB, by simpa only [IsClubIn, he] using hb, hsub,
    C, hup hC, by simpa only [IsClubIn, he] using hcc, hh⟩

end TopologyByExample.OpenProblems.Resolved.ClubLabels
