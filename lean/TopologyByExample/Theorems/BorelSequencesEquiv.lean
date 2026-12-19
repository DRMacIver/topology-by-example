/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelSequencesCantor
public import TopologyByExample.Theorems.BorelSequencesDyadic

/-!
# Borel's conjecture is equivalent to the nested sequence principle

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Cardinal

namespace TopologyByExample.SelectionPrinciples

/-- The nested finite partition formulation is equivalent to Borel's conjecture. -/
theorem borelSequences_iff_borelConjecture : BorelSequences ↔ BorelConjecture :=
  ⟨BorelSequences.borelConjecture, BorelConjecture.borelSequences⟩

/-- Sparse agreement gives the nested sequence principle directly. Once two
members separate, the corresponding classes stay disjoint at every finer level. -/
theorem SparseAgreement.borelSequences (h : SparseAgreement) : BorelSequences := by
  intro x hb hn hh hx
  let I := (Ordinal.omega 1 : Ordinal.{0}).ToType
  have hs (a b : I) (hab : a ≠ b) :
      ∃ k : ℕ, ∀ c d, x c k = x a k → x d k = x b k → ∀ i ≥ k, x c i ≠ x d i := by
    have hne : x a ≠ x b := fun he ↦ hab (hx he)
    obtain ⟨k, hk⟩ := Function.ne_iff.mp hne
    exact ⟨k, fun c d hc hd i hi he ↦ hk (hc.symm.trans ((hn c d k i hi he).trans hd))⟩
  obtain ⟨f, hf⟩ := h x hb hs
  obtain ⟨g, j, hg⟩ := hh f
  have hI : (univ : Set I).Countable :=
    ((hf g).union (hf j)).mono fun a _ ↦ frequently_or_distrib.mp (hg a)
  have : Countable I := countable_univ_iff.mp hI
  have hle : #I ≤ ℵ₀ := mk_le_aleph0
  unfold I at hle
  rw [mk_toType, Ordinal.card_omega] at hle
  exact aleph0_lt_aleph_one.not_ge hle

end TopologyByExample.SelectionPrinciples
