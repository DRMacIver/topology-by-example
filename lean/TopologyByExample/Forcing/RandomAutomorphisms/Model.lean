/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.Forcing.SuccessorRandom.Principles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.JointProfiles.RandomValues
import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond
import TopologyByExample.Forcing.RandomAutomorphisms.Base
import TopologyByExample.Forcing.RandomAutomorphisms.FromRigidity
import TopologyByExample.Forcing.RandomSouslin.Models
import TopologyByExample.Forcing.RandomSouslin.StrongLimit
import TopologyByExample.Forcing.SplittingCompacta.Random

/-!
# Induced automorphisms together with supported splitting

Use the same extension by `ℵ₃` random reals both for rigidity over the previous model
and for supported splitting. Since the old continuum is only `ℵ₂`, rigidity gives
induced automorphisms. The profile has a Souslin tree and a large bounding number.
Adding a suitable number of random reals of cofinality `ω₁` gives induced
automorphisms in the corresponding profile with `2^ℵ₁ > 𝔠`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel CoherentNormality Forcing.SplittingCompacta

open Forcing.UniverseProfile

/-- Add `ℵ₃` random reals to a prepared model. In the resulting extension every
automorphism is induced and supported splitting holds. -/
theorem exists_random_bounding_induced :
    ∃ N : CTM.{u}, (withTree false true true true false true false false).Holds N.carrier ∧
      AutomorphismsInducedIn N.carrier ∧ RandomAleph3PropertiesIn N.carrier := by
  obtain ⟨V, hV, ⟨T, hT, hTS⟩, hb, hc, hr⟩ := exists_prepared_base.{u}
  obtain ⟨G, hG, hN⟩ := hV.exists_generic
  have h2 := aleph2In_subset_aleph3In V.carrier
  have h1 := (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In).trans h2
  have hv := randomPoset_values_of_not_covering V (b := true) (iff_of_true rfl hb) hc
    aleph3In_mem isOrdinal_aleph3In (omega_subset_alephNatIn 3) h2 hG
  have hcell : (withTree false true true true false true false false).Cell
      (V.extend _ hG).carrier :=
    ⟨iff_of_false Bool.false_ne_true hN.not_chIn,
      iff_of_false Bool.false_ne_true (not_not_intro hN.powerAleph1), hv.splitting,
      hv.bounding, hv.dominating, hv.covering, hv.uniformity, hv.borel, hv.partition⟩
  have hQ := randomPoset_not_existsQSetIn V _ _ h1 hG
  have ht : ExistsBinarySouslinTreeIn (V.extend _ hG).carrier :=
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      randomPoset_preserves_binarySouslinTree V _ _ hG hT hTS⟩
  exact ⟨_, hcell.holds ht hQ (UniverseProfile.tower hQ) rfl rfl rfl rfl,
    hr.automorphismsInducedIn (isCardinalIn_alephNatIn 3) aleph2In_mem isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
      (alephNatIn_mem_of_lt (M := V.carrier) (m := 2) (n := 3) (by decide))
      hV.continuum.2 hG,
    hN.randomAleph3 hG⟩

/-- Add random reals at a cardinal above the old continuum and of cofinality `ω₁`.
The resulting extension has induced automorphisms, `2^ℵ₁ > 𝔠` and the indicated
splitting, measure and separation principles in the same model. -/
theorem exists_random_bounding_power_induced :
    ∃ N : CTM.{u}, (withTree true true true true false true false false).Holds N.carrier ∧
      AutomorphismsInducedIn N.carrier ∧ SupportedSplittingIn N.carrier ∧
      NullCoveringEqContinuumIn N.carrier ∧ NullUniformityEqAleph1In N.carrier ∧
      SplittingDiamondIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨V, hV, ⟨T, hT, hTS⟩, hb, hc, hr⟩ := exists_prepared_base_for_cardinals.{u}
  obtain ⟨κ, hκ, hcard, h2mem, hF, hle, t, ht, htf, htd, htc, hts⟩ :=
    exists_strong_limit_above_aleph2 V.carrier
  have h2 := hcard.1.isTransitive _ h2mem
  have h1 := (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In).trans h2
  have hω := omega_subset_aleph1In.trans h1
  have hωmem := h1 omega_mem_aleph1In
  have hu : ¬ IsCountableIn V.carrier κ := fun h ↦ not_isCountableIn_aleph1In
    (isCountableIn_of_subset aleph1In_mem hκ h1 h)
  let P := randomPoset V.carrier κ hκ hω
  obtain ⟨G, hG, -⟩ := exists_generic V P (ForcingPoset.one_mem_P P)
  have hp := not_power_of_short_union V hκ hcard hω hF hle ht htf htd htc hts hG
  have hv := randomPoset_values_of_not_covering V (b := true) (iff_of_true rfl hb) hc
    hκ hcard.1 hω h2 hG
  have hcell : (withTree true true true true false true false false).Cell
      (V.extend P hG).carrier :=
    ⟨iff_of_false Bool.false_ne_true
      (mt chIn_implies_dominatingNumberEqAleph1In (hv.dominating.mp rfl)),
      iff_of_true rfl hp, hv.splitting, hv.bounding, hv.dominating, hv.covering, hv.uniformity,
      hv.borel, hv.partition⟩
  have hQ := randomPoset_not_existsQSetIn V _ _ h1 hG
  have htree : ExistsBinarySouslinTreeIn (V.extend P hG).carrier :=
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      randomPoset_preserves_binarySouslinTree V _ _ hG hT hTS⟩
  exact ⟨_, hcell.holds htree hQ (UniverseProfile.tower hQ) rfl rfl rfl rfl,
    (hr _ hκ hcard hωmem hω).automorphismsInducedIn hcard aleph2In_mem
      isCardinalIn_aleph2In (omega_subset_alephNatIn 2) h2mem hV.continuum.2 hG,
    randomPoset_cardinal_supportedSplittingIn V hκ hcard h2 hω hF hle hG,
    randomPoset_cardinal_nullCoveringEqContinuumIn V hκ hω hcard hωmem hF hle hG,
    (randomPoset_existsSierpinskiSetIn V hκ hω h1
      (hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hω) hG).nullUniformityEqAleph1In,
    randomPoset_splittingDiamondIn V hκ hω hcard (h2 aleph1In_mem_aleph2In) hG,
    randomPoset_separationPrincipleIn hκ hω hu hG,
    randomPoset_unpredictabilityPrincipleIn hκ hω hu hG⟩

assert_standard_axioms exists_random_bounding_power_induced

end TopologyByExample.RandomAutomorphisms
