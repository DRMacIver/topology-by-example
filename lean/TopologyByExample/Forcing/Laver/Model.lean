/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Laver.Iteration
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# The Laver model

Every Laver real dominates the preceding extension, and a set of at most `ℵ₁` reals belongs to an
earlier extension. So over a model of CH the iteration of Laver forcing gives `𝔠 = 𝔟 = ℵ₂`. There
is a countable transitive model in which the continuum, the bounding number and `2^ℵ₁` are `ℵ₂` and
`2^𝔠` is less than `ℵ_ω`.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration

/-- Over a model of CH, the iteration of Laver forcing adds at least `ℵ₂` reals. -/
theorem laverIter_aleph2_injects_powerset_omega (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    let MG := (M.extend (laverIterPoset M) hG).carrier
    HasInjectionIn MG (aleph2In MG) (powersetIn MG ZFSet.omega.{u}) :=
  (allPic_laver.continuumEqAleph2In hCH hG
    (supplies_laver.mono fun N _ h ↦ h ▸ addsReal_laver N).cofinally).1

/-- A countable transitive model of ZFC in which the continuum, the bounding number and `2^ℵ₁` are
`ℵ₂` and `2^𝔠` is below `ℵ_ω`. -/
theorem exists_ctm_model11_laver :
    ∃ N : CTM.{u},
      ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧
      ¬ CHIn N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn N.carrier := by
  obtain ⟨M, -, hGCH, -, -⟩ := exists_ctm_constructible.{u}
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  let N := M.extend (laverIterPoset M) hG
  obtain ⟨h1, hw, h2⟩ := laverIter_cardinal_upper_bounds M hGCH hG
  have h := laverIter_aleph2_injects_powerset_omega M hCH hG
  have hp : powersetIn N.carrier ZFSet.omega ∈ N.carrier := powersetIn_mem omega_mem
  refine ⟨N, ⟨h, hw⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem hp h1 h,
    fun hc ↦ not_hasInjectionIn_cardSuccIn aleph1In_mem
      (hasInjectionIn_trans aleph2In_mem hp aleph1In_mem h hc),
    allPic_laver.not_bounding hCH hG supplies_laver_addsDominating.cofinally, fun hge ↦ ?_⟩
  exact isCardinalIn_alephOmegaIn.2 (aleph3In N.carrier) (alephNatIn_mem_alephOmegaIn 3)
    (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem hp) aleph3In_mem hge
      (hasInjectionIn_trans (powersetIn_mem hp) (powersetIn_mem aleph2In_mem) aleph3In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hp aleph2In_mem hw) h2))

end TopologyByExample.Forcing
