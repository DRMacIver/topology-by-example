/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.PreservingCCC
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.JointProfiles.Power
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.Unpredictable.LastStep

/-!
# Separation after a tree-preserving construction

Over a model of diamond a single Souslin tree codes two with ccc product. A construction
preserving all ground-model Souslin trees preserves this code. Forcing with one tree then
gives separation and unpredictability while the other tree remains Souslin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CoherentNormality

/-- Add a branch after a tree-preserving construction, and choose the size of `2^ℵ₁`.
If the model has no closed partition, require that its dominating number be large. -/
theorem Pattern.Preserving.separation {x : Pattern} (h : x.Preserving.{u})
    (hB : x.borel = true → x.bounding = true)
    (hP : x.partition = false → x.dominating = true) (power : Bool) :
    ∃ N : CTM.{u}, (x.ordinary power false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨W, hW, hWT, hpair⟩ := diamondIn_exists_souslinPair_code hM.diamond
  obtain ⟨P, hP'⟩ := h M hM.ch
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨ha, hc, ht, hs, hb, hd, hcov, hn, hBo, hPa⟩ := hP' G hG
  have hp := not_powerAleph1EqContinuumIn_of_extension M P hG ha hc.2 (hM.large rfl)
  have hT := hpair (M.extend _ hG).carrier (subset_genericExtension _ hG.one_mem)
    (ha 1) (ht W hW hWT)
  obtain ⟨V, hV, hv⟩ := exists_treeExtension_of_pair (M.extend _ hG)
    (power := true) (s := x.splitting) (c := x.covering) (n := x.uniformity)
    ⟨iff_of_false Bool.false_ne_true (continuumEqAleph2In_implies_not_chIn hc),
      iff_of_true rfl hp, hs, hb, hd, hcov, hn, hBo, hPa⟩ hT hB (fun h ↦ .inl (hP h))
  have hc' := hV.continuumEqAleph2In hc
  obtain ⟨N, hN, hVN, h⟩ := hv.choosePower rfl hc' power
  exact ⟨N, h, hN.continuumEqAleph2In hc', hVN.borelGuessesMissedIn hV.borelGuessesMissedIn,
    hVN.separationPrincipleIn hV.separationPrincipleIn,
    hVN.unpredictabilityPrincipleIn hV.unpredictabilityPrincipleIn⟩

/-- A model with a Souslin tree, separation, unpredictability and all five characteristics
`𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ)` strictly above `ℵ₁`, with either size of `2^ℵ₁`. -/
theorem exists_predictions_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier :=
  Pattern.preserving_predictions.separation (fun _ ↦ rfl) (fun _ ↦ rfl) power

end TopologyByExample.Forcing.UniverseProfile

assert_standard_axioms TopologyByExample.Forcing.UniverseProfile.exists_predictions_separation
