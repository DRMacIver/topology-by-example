/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Profiles
public import TopologyByExample.Theorems.AlphaTimingTests.Subunions
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Confining upper failures outside an arbitrary proper ideal

Use the dual ideal of a free ultrafilter at every failed position
and the full ideal at every successful one. This works for every
cut at or above the third property and protects any prescribed
ideal of small supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Labels

open RowSpectrum Triple Timing

/-- Prescribe any profile containing the third property, while retaining
all five properties on all members of a prescribed ideal. -/
theorem protect {I : Set (Set ℕ)} (hi : Law I) {P : Kind → Prop} (hp : FinalSegment P)
    (h₃ : P .three) :
    ∃ W, Laws W ∧ (∀ k, I ⊆ W k) ∧ ∀ k, univ ∈ W k ↔ P k := by
  classical
  obtain ⟨p, hf, he⟩ := Ultra.extend hi
  let W (k : Kind) := if P k then (univ : Set (Set ℕ)) else Ultra.dual p
  have test (k) (A) : A ∈ W k ↔ P k ∨ A ∈ Ultra.dual p := by
    by_cases h : P k
    · simp only [W, ite_eq_left h, mem_univ, h, true_or]
    simp only [W, ite_eq_right h, h, false_or]
  have hh (k) (h : P k) : Frechet (W k) :=
    fun A hn ↦ (hn ((test k A).mpr (.inl h))).elim
  refine ⟨W, ⟨?_, ?_, ?_, hh _ h₃, hh _ (hp _ _ (by decide) h₃)⟩,
    fun k A ha ↦ (test k A).mpr (.inr (he ha)), fun k ↦ (test k univ).trans ?_⟩
  · intro k
    unfold W
    split
    · exact full
    exact Ultra.weak hf
  · intro k l hl A ha
    exact (test l A).mpr (((test k A).mp ha).imp_left (hp _ _ hl))
  · intro L _ a _ ha hd
    by_cases h : P .one
    · exact ⟨_, infinite_univ, (test _ _).mpr (.inl h)⟩
    obtain ⟨S, hs, hm⟩ := Ultra.subunions_infinite p a
      (fun n ↦ ((test _ _).mp (ha n)).resolve_left h) hd
    exact ⟨S, hs, (test _ _).mpr (.inr hm)⟩
  exact or_iff_left (Ultra.law hf).proper

end TopologyByExample.Alpha.Labels
