/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Iteration
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.SplittingCompacta.Internal
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FreeBook.Splitting
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.FreeHechler.Separation
import TopologyByExample.Forcing.FreeHechler.Souslin
import TopologyByExample.Forcing.FreeHechler.Splitting
import TopologyByExample.Forcing.FreeHechler.Unpredictability
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.Preservation.Continuum

/-!
# Free or bounded sets with a large power set of the countable ordinals

Over CH the size and chain condition of the iteration bound the continuum by ℵ₂. The
Hechler stages force equality, while a larger ground power set of ω₁ remains larger.
The common thin relations give free or bounded sets and hence Souslin's hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel Hechler CoherentNormality UniverseProfile

/-- The prepared model yields free or bounded sets together with separation,
unpredictability, supported splitting, `𝔰 = ℵ₁ < 𝔟, cov(ℳ)` and `𝔠 = ℵ₂ < 2^ℵ₁`. -/
theorem exists_profile {M : CTM.{u}} (hCH : CHIn M.carrier)
    (hl : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) (h : Prepared M) :
    ∃ N : CTM.{u}, (withoutTree true true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      SplittingCompacta.SupportedSplittingIn N.carrier := by
  obtain ⟨B, A, ha, hg, hcof, hf⟩ := exists_free_hechler M hCH h
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  obtain ⟨X, hX, hx⟩ := exists_eventuallySplits hCH
  obtain ⟨hb, hcov⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering M B.mem B.func
    hX hx hcof hG
  have h0 := mt chIn_implies_boundingNumberEqAleph1In hb
  have hccc : HasCCC M.carrier (B.poset B.index_top) :=
    fsIter_hasCCC M B.mem B.func _ B.index_top
  have hc := continuumEqAleph2In_of_ccc hCH hccc hasInjectionIn_fsDomain_aleph2 hG h0
  have hp := not_powerAleph1EqContinuumIn_of_extension M _ hG
    (ccc_alephNatIn_eq M _ hccc hG) hc.2 hl
  have hF := hf G hG
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  refine ⟨M.extend _ hG, ?_, hc, hF, ha.separation hg hG, ha.unpredictability hg hG,
    supportedSplittingIn ha hg hG hc.2⟩
  exact (InvariantValues.of_large (iff_of_true rfl (ha.splitting hg hG)) (iff_of_true rfl hb)
    (iff_of_true rfl hcov) (iff_of_true rfl hn) hd
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)).holds_withoutTree h0 (iff_of_true rfl hp)
      hF.not_existsBinarySouslinTreeIn fun hQ ↦ hp hQ.powerAleph1EqContinuumIn

assert_standard_axioms exists_profile

end TopologyByExample.Forcing.FreeBook
