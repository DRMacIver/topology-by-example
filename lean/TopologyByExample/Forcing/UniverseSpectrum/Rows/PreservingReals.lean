/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Preserving
import TopologyByExample.Forcing.Bridge.BorelIn
import TopologyByExample.Forcing.FilterMiller.Model
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.LargePower.Models
import TopologyByExample.Forcing.Laver.Splitting
import TopologyByExample.Forcing.Mathias.Model
import TopologyByExample.Forcing.Miller.Uniformity
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Proper iterations which keep the trees

The Mathias and Laver models satisfy Borel's conjecture. The two Miller models
have `𝔟 = ℵ₁ < 𝔡` and `cov(ℳ) = ℵ₁`. In each pair it is the value of `𝔰` that
determines the remaining entries.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.LargePower.Models`, `Forcing.Mathias.Model`, `Forcing.FilterMiller.Model` and
`Forcing.Universe.Realised`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- Mathias forcing at every stage. -/
theorem preserving_mathias : (largeB false false true).Preserving.{u} := by
  intro M hCH
  refine ⟨mathiasIterPoset M, fun G hG ↦ ?_⟩
  exact ⟨csIter_alephNatIn_eq _ hCH (mathiasIterSpec_allProper M) (mathiasIterSpec_isoFixed M) hG,
    Mathias.continuumEqAleph2In M hG hCH, fun _ hT hTS ↦
      mathiasIter_preserves_binarySouslinTree M hT hTS hG,
    fits_borel (iff_of_false Bool.false_ne_true (Mathias.not_splittingNumberEqAleph1In M hG hCH))
      (Mathias.not_boundingNumberEqAleph1In M hG hCH)
      (BorelIn.of_sparseAgreement (Mathias.sparseAgreementIn M hG hCH))⟩

/-- Laver forcing at every stage. -/
theorem preserving_laver : (largeB true false true).Preserving.{u} := by
  intro M hCH
  refine ⟨laverIterPoset M, fun G hG ↦ ?_⟩
  exact ⟨csIter_alephNatIn_eq _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG,
    ⟨laverIter_aleph2_injects_powerset_omega M hCH hG,
      csIter_continuum_le _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG⟩,
    fun _ hT hTS ↦ laverIter_preserves_binarySouslinTree M hT hTS hG,
    fits_borel (iff_of_true rfl (smallHittingIn_laver M hCH hG).splittingNumberEqAleph1In)
      (not_boundingNumberEqAleph1In_laver M hCH hG)
      (BorelIn.of_sparseAgreement (sparseAgreementIn_laver M hCH hG))⟩

/-- Miller forcing at every stage. -/
theorem preserving_miller : (splitBD true false false).Preserving.{u} := by
  intro M hCH
  refine ⟨millerIterPoset M, fun G hG ↦ ?_⟩
  have h := millerPrinciplesIn_miller M hCH hG
  have hn := miller_meagreUniformityEqAleph1In M hCH hG
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  exact ⟨csIter_alephNatIn_eq _ hCH (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG,
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
      aleph1In_mem h.2.2.not_chIn,
      csIter_continuum_le _ hCH (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG⟩,
    fun _ hT hTS ↦ millerIter_preserves_binarySouslinTree M hT hTS hG,
    fits_splitBD (iff_of_true rfl hs) h.1.boundingNumberEqAleph1In
      h.2.2.not_dominatingNumberEqAleph1In
      (iff_of_false Bool.false_ne_true (not_not_intro h.1.meagreCoveringEqAleph1In))
      (iff_of_false Bool.false_ne_true (not_not_intro hn))⟩

/-- Miller forcing with big families. -/
theorem preserving_filterMiller : (splitBD false false true).Preserving.{u} := by
  intro M hCH
  refine ⟨FilterMiller.iterPoset M, fun G hG ↦ ?_⟩
  have hr := FilterMiller.iter_reaping M hCH hG
  have hs := FilterMiller.not_splittingNumberEqAleph1In M hG hCH
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  exact ⟨csIter_alephNatIn_eq _ hCH (FilterMiller.iterSpec_allProper M)
      (FilterMiller.iterSpec_isoFixed M) hG,
    FilterMiller.continuumEqAleph2In M hG hCH,
    fun _ hT hTS ↦ FilterMiller.iter_souslin M hT hTS hG,
    fits_splitBD (iff_of_false Bool.false_ne_true hs) hr.boundingNumberEqAleph1In hd
      (iff_of_false Bool.false_ne_true (not_not_intro hr.meagreCoveringEqAleph1In))
      (iff_of_true rfl hn)⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
