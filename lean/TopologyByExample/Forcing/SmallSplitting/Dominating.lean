/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Sequence.BinaryAll
public import TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Axioms.Independence.CardinalCharacteristics

/-!
# Dominating families of size at most the second uncountable cardinal

The last Hechler stages of an iteration of cofinality `ℵ₂` supply a family
of this size even if the final continuum is larger.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open Cardinal CardinalCharacteristics TransitiveModel ZFFormula

/-- The model has a dominating family of size at most `ℵ₂`. -/
@[expose] def DominatingNumberLeAleph2In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ D ∈ M, HasInjectionIn M D (aleph2In M) ∧ IsDominatingIn M D

/-- A closed formula for the upper bound on the dominating number. -/
@[expose] def dominatingNumberLeAleph2Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.ex (.and (isOmegaFunsF 3 0)
          (.ex (.and (hasInjectionF 0 2)
            (.and (subset 0 1) (ball 1 (bex 1 (eventuallyLeF 6 1 0)))))))))))))

theorem isSentence_dominatingNumberLeAleph2Sentence :
    dominatingNumberLeAleph2Sentence.IsSentence := rfl

theorem satisfies_dominatingNumberLeAleph2Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M dominatingNumberLeAleph2Sentence ↔ DominatingNumberLeAleph2In M := by
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h2 := aleph2In_mem (M := M)
  have hf := omegaFunsIn_mem (M := M)
  unfold Satisfies dominatingNumberLeAleph2Sentence DominatingNumberLeAleph2In IsDominatingIn
  constructor
  · rintro ⟨w, hw', hω, a, ha, ha', b, hb, hb', W, hW, hW', D, hD, hi, hs, h⟩
    obtain rfl : w = ZFSet.omega := (realize_isOmega_iff ht hw').mp hω
    obtain rfl : a = aleph1In M := (realize_isCardSuccF_omega rfl ha).mp ha'
    obtain rfl : b = aleph2In M := (realize_isCardSuccF_aleph1 rfl hb).mp hb'
    obtain rfl : W = omegaFunsIn M := (realize_isOmegaFunsF rfl hW).mp hW'
    have hsub : D ⊆ omegaFunsIn M := (realize_subset ht hD).mp hs
    refine ⟨D, hD, (realize_hasInjectionF ht hD (by simpa using h2)).mp hi,
      hsub, fun g hg ↦ ?_⟩
    rw [realize_ball_of_transitive ht (by simpa using hf)] at h
    have h' := h g hg
    rw [realize_bex_of_transitive ht (by simpa using hD)] at h'
    obtain ⟨f, hfD, hle⟩ := h'
    rw [realize_eventuallyLeF rfl (by simpa using ht hf hg) (ht hD hfD)
      (mem_omegaFunsIn.mp hg).2 (mem_omegaFunsIn.mp (hsub hfD)).2] at hle
    exact ⟨f, hfD, hle⟩
  · rintro ⟨D, hD, hi, hs, h⟩
    refine ⟨_, hw, (realize_isOmega_iff ht hw).mpr rfl, _, aleph1In_mem,
      (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl, _, h2,
      (realize_isCardSuccF_aleph1 rfl h2).mpr rfl, _, hf, (realize_isOmegaFunsF rfl hf).mpr rfl,
      D, hD, (realize_hasInjectionF ht hD (by simpa using h2)).mpr hi,
      (realize_subset ht hD).mpr hs, ?_⟩
    rw [realize_ball_of_transitive ht (by simpa using hf)]
    intro g hg
    obtain ⟨f, hfD, hle⟩ := h g hg
    rw [realize_bex_of_transitive ht (by simpa using hD)]
    refine ⟨f, hfD, ?_⟩
    rw [realize_eventuallyLeF rfl (by simpa using ht hf hg) (ht hD hfD)
      (mem_omegaFunsIn.mp hg).2 (mem_omegaFunsIn.mp (hs hfD)).2]
    exact hle

/-- The internal dominating family bound agrees with the cardinal inequality. -/
theorem dominatingNumberLeAleph2In_univ_iff :
    DominatingNumberLeAleph2In (Set.univ : Set ZFSet.{0}) ↔ dominatingNumber ≤ ℵ_ 2 := by
  constructor
  · rintro ⟨D, -, hi, hs, hd⟩
    rw [hasInjectionIn_univ_iff, card_aleph2In_univ] at hi
    have h : IsDominating (decodeNatFun '' (D : Set ZFSet.{0})) := by
      intro g
      obtain ⟨f, hf, hgf⟩ := hd (codeNatFun g) (codeNatFun_mem_omegaFunsIn g)
      exact ⟨decodeNatFun f, ⟨f, hf, rfl⟩, eventuallyLe_codeNatFun_iff.mp
        ((codeNatFun_decodeNatFun (hs hf)).symm ▸ hgf)⟩
    exact h.dominatingNumber_le.trans ((card_image_zfSet_le decodeNatFun D).trans hi)
  · intro hd
    obtain ⟨D, hD, hc⟩ := exists_dominating_cardinal_eq
    refine ⟨codeNatFunFamily D, Set.mem_univ _, ?_, codeNatFunFamily_subset D, ?_⟩
    · rwa [hasInjectionIn_univ_iff, card_aleph2In_univ, card_codeNatFunFamily, hc]
    · intro g hg
      obtain ⟨f, hf, hgf⟩ := hD (decodeNatFun g)
      refine ⟨codeNatFun f, codeNatFun_mem_codeNatFunFamily_iff.mpr hf, ?_⟩
      rw [← codeNatFun_decodeNatFun hg, eventuallyLe_codeNatFun_iff]
      exact hgf

end TopologyByExample.Forcing
