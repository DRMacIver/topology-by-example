/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SmallIncomparables.Model
public import TopologyByExample.OpenProblems.Resolved.SmallIncomparables.Incomparable
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Forcing.Principles.Coding

/-!
# Small incomparable ultrafilters with a small dominating family

Read the levels of sets of finite ordinals as families of subsets of the
natural numbers. The short mixed iteration gives the levels and the small
dominating family simultaneously in a model where CH fails.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallIncomparables

open TransitiveModel


open Cardinal Set UniverseCode MillerBridge
open TopologyByExample.OpenProblems.Resolved.SmallIncomparables

private theorem almost {A B : Set ℕ} (h : AlmostSubset (R.enc A) (R.enc B)) :
    TopologyByExample.AlmostSubset A B := by
  obtain ⟨k, hk⟩ := almost_iff.mp h
  exact (finite_Iio k).subset fun n hn ↦ mem_Iio.mpr (lt_of_not_ge fun hkn ↦
    hn.2 (hk n hn.1 hkn))

private theorem complement (B : Set ℕ) : ZFSet.omega \ R.enc B = R.enc Bᶜ := by
  ext x
  rw [ZFSet.mem_sdiff]
  constructor
  · rintro ⟨hx, hn⟩
    obtain ⟨i, rfl⟩ := (nat.mem_iff _).mp hx
    exact nat.enc_mem.mpr (fun h ↦ hn (nat.enc_mem.mpr h))
  · intro hx
    obtain ⟨i, hi, rfl⟩ := nat.mem_subsetCode.mp hx
    exact ⟨nat.mem i, fun h ↦ hi (nat.enc_mem.mp h)⟩

theorem levels (h : LevelsIn U) : ∃ F, Levels F := by
  let e : UniverseCode W (aleph1In U) := ord (o := (ℵ₁ : Cardinal.{0}).ord) (by
    rw [ord_aleph, aleph1In_univ])
  obtain ⟨S, -, hc, hr⟩ := h
  let F (a : W) := {B : Set ℕ | ZFSet.pair (e.enc a) (R.enc B) ∈ S}
  refine ⟨F, fun B ↦ ?_, fun a A ha ↦ ?_⟩
  · obtain ⟨b, hb, hB⟩ := hc _ (mem_univ _) (nat.subsetCode_subset B)
    obtain ⟨a, he⟩ := (e.mem_iff _).mp hb
    refine ⟨a, ?_⟩
    change ZFSet.pair (e.enc a) (R.enc B) ∈ S
    rw [he]
    exact hB
  · obtain ⟨x, -, hs, hi, hd⟩ := hr _ (e.mem a) _ (mem_univ _) (infinite_iff.mpr ha)
    obtain ⟨B, rfl⟩ := (R.mem_iff _).mp (mem_powersetIn_univ.mpr hi.1)
    refine ⟨B, subset_iff.mp hs, infinite_iff.mp hi, fun C hc ↦ ?_⟩
    have hh := hd (R.enc C) (mem_univ _) (nat.subsetCode_subset C) hc
    rw [complement] at hh
    exact hh.imp almost almost

/-- A joint hypothesis furnishing the small ultrafilters. -/
def Hypothesis : Prop :=
  (𝔠 : Cardinal.{0}) ≠ ℵ₁ ∧ CardinalCharacteristics.dominatingNumber = ℵ₁ ∧ LevelsIn U

/-- The level cover and `𝔡 = ℵ₁ < 𝔠` can hold simultaneously. -/
def consistent : ConsistentWithZFC Hypothesis := Classical.choice <| by
  obtain ⟨M, hc, hd, hl⟩ := model.{0}
  have h₁ : M.Witnesses ((𝔠 : Cardinal.{0}) ≠ ℵ₁) :=
    CTM.Witnesses.of_sentence (HasSentence.not (Q := fun M _ => CHIn M)
      ⟨chSentence, isSentence_chSentence, fun _ _ ↦ satisfies_chSentence_iff⟩)
      (not_congr chIn_univ_iff) hc
  have h₂ : M.Witnesses (CardinalCharacteristics.dominatingNumber = ℵ₁) :=
    CTM.Witnesses.of_sentence (R := DominatingNumberEqAleph1In)
      ⟨dominatingNumberEqAleph1Sentence, isSentence_dominatingNumberEqAleph1Sentence,
        fun _ _ ↦ satisfies_dominatingNumberEqAleph1Sentence_iff⟩
      dominatingNumberEqAleph1In_univ_iff hd
  exact (h₁.and (h₂.and (CTM.Witnesses.of_sentence levels_sentence Iff.rfl hl))).consistent

end TopologyByExample.Forcing.SmallIncomparables
