/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.IteratedStrongPPoint
public import TopologyByExample.Forcing.MillerModels.Models
public import TopologyByExample.Forcing.BorelGuesses.Steps
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.JointProfiles.MathiasStrongPPoint
import TopologyByExample.Forcing.JointProfiles.RandomCohen
import TopologyByExample.Forcing.JointProfiles.StrongPPointCollapse
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.MillerModels.Grouping
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.TreeNormality.Iterations
import TopologyByExample.Forcing.TreeNormality.Reals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.Unpredictable.LastStep
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.RandomExtension.Model
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Models with a Souslin tree in which Borel guesses are missed

The profiles with a Souslin tree and without uncountable `Q`-sets are realised by models in which
Borel guesses are missed. Where a theorem has the parameter `power`, it says whether `2^ℵ₁ > 𝔠`. If
`2^ℵ₁ > 𝔠` the principle holds by counting, and the model for `2^ℵ₁ = 𝔠` is obtained from this one
by a collapse which adds no functions on `ω₁`. In the last two models the principle holds because
the last step is forcing with a Souslin tree. In all these models `𝔠 = ℵ₂`, and each theorem also
gives the separation and unpredictability principles and the other principles known in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CoherentNormality SplittingCompacta

/-- A model of `2^ℵ₁ > 𝔠 = ℵ₂` with a property which survives a last step without new functions on
`ω₁` gives models in which Borel guesses are missed, with either value of `2^ℵ₁ > 𝔠`. -/
private theorem exists_row {s b d c n B P : Bool} (power : Bool) {Φ : CTM.{u} → Prop}
    (h : ∃ N : CTM.{u}, (withTree true s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Φ N)
    (hΦ : ∀ {W N : CTM.{u}}, LastStep W N → NoNewAleph1Sequences W.carrier N.carrier →
      ContinuumEqAleph2In W.carrier → Φ W → Φ N) :
    ∃ N : CTM.{u}, (withTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧ Φ N := by
  obtain ⟨W, hW, hc, hΦW⟩ := h
  obtain ⟨N, hL, hN, hv, hcN, hB⟩ := exists_borelGuessesMissedIn_of_power power W rfl hW hc
  exact ⟨N, hv, hcN, hB, hΦ hL hN hc hΦW⟩

/-- **The profile of the Laver model with a Souslin tree.** `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, Borel's
conjecture, bounded localisation and small hitting families; the separation and unpredictability
principles hold, and Borel guesses are missed. -/
theorem realised_laver_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧
      SmallHittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_laver_separation.{u} true) fun hL hN hc ⟨h1, h2, h3, h4⟩ ↦
    ⟨hL.boundedLocalizationIn h1, (hL.smallHittingIn_iff hc).mpr h2,
      hN.separationPrincipleIn h3, hN.unpredictabilityPrincipleIn h4⟩

/-- **The profile of the Mathias model with a Souslin tree.** `cov(ℳ) = ℵ₁ < 𝔰, 𝔟`, Borel's
conjecture, no strong P-points, bounded localisation and Miller grouping; the separation and
unpredictability principles hold, and Borel guesses are missed. -/
theorem realised_mathias_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      NoStrongPPointIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_mathias_tree_noStrongPPoint.{u} true) fun hL hN hc ⟨h1, h2, h3, h4, h5⟩ ↦
    ⟨hL.noStrongPPointIn hc h1, hL.boundedLocalizationIn h2,
      (hL.millerGroupingIn_iff hc).mpr h3, hN.separationPrincipleIn h4,
      hN.unpredictabilityPrincipleIn h5⟩

/-- **The profile of the Miller model with a Souslin tree.** `non(ℳ) = ℵ₁ < 𝔡`, bounded localisation
and the three Miller principles; the separation and unpredictability principles hold, and Borel
guesses are missed. -/
theorem realised_miller_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧
      MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_miller_separation.{u} true) fun hL hN hc ⟨h1, h2, h3, h4, h5, h6⟩ ↦
    ⟨hL.boundedLocalizationIn h1, hL.millerReapingIn_iff.mpr h2,
      (hL.millerGroupingIn_iff hc).mpr h3, (hL.millerApproximationIn_iff hc).mpr h4,
      hN.separationPrincipleIn h5, hN.unpredictabilityPrincipleIn h6⟩

/-- **The profile of the Sacks model with a Souslin tree.** `𝔡 = non(ℳ) = ℵ₁`, a partition of Cantor
space into `ℵ₁` closed sets, the slalom property and bounded localisation; the separation and
unpredictability principles hold, and Borel guesses are missed. -/
theorem realised_sacks_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_sacks_separation.{u} true) fun hL hN _ ⟨h1, h2, h3, h4⟩ ↦
    ⟨hL.slalomPropertyIn h1, hL.boundedLocalizationIn h2, hN.separationPrincipleIn h3,
      hN.unpredictabilityPrincipleIn h4⟩

/-- **The profile of the filter Miller model with a Souslin tree.** `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` and Miller
reaping; the separation and unpredictability principles hold, and Borel guesses are missed. -/
theorem realised_filterMiller_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      MillerReapingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_filterMiller_separation.{u} true) fun hL hN _ ⟨h1, h2, h3⟩ ↦
    ⟨hL.millerReapingIn_iff.mpr h1, hN.separationPrincipleIn h2,
      hN.unpredictabilityPrincipleIn h3⟩

/-- **Small invariants without partitions, with a Souslin tree.** `𝔡 = non(ℳ) = ℵ₁`, no partition of
Cantor space into `ℵ₁` closed sets, the slalom property and bounded localisation; the separation and
unpredictability principles hold, and Borel guesses are missed. -/
theorem realised_noPartition_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_noPartition_separation.{u} true) fun hL hN _ ⟨h1, h2, h3, h4⟩ ↦
    ⟨hL.slalomPropertyIn h1, hL.boundedLocalizationIn h2, hN.separationPrincipleIn h3,
      hN.unpredictabilityPrincipleIn h4⟩

/-- **`𝔡 = ℵ₁ < non(ℳ)` without partitions, with a Souslin tree.** Cantor space has no partition
into `ℵ₁` closed sets; the separation and unpredictability principles hold, and Borel guesses are
missed. -/
theorem realised_noPartition_uniformity_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_noPartition_uniformity_separation.{u} true) fun _ hN _ ⟨h1, h2⟩ ↦
    ⟨hN.separationPrincipleIn h1, hN.unpredictabilityPrincipleIn h2⟩

/-- **The profile of the Cohen model with a Souslin tree.** `𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)`, there
are splitting reals with supports; the separation and unpredictability principles hold, and Borel
guesses are missed. -/
theorem realised_cohen_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_cohen_separation.{u} true) fun _ hN _ ⟨h1, h2, h3⟩ ↦
    ⟨hN.supportedSplittingIn h1, hN.separationPrincipleIn h2,
      hN.unpredictabilityPrincipleIn h3⟩

/-- **The profile of the random model with a Souslin tree.** `𝔡 = ℵ₁ < non(ℳ)`, there is a partition
of Cantor space into `ℵ₁` closed sets and there are splitting reals with supports; the separation
and unpredictability principles hold, and Borel guesses are missed. -/
theorem realised_random_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_random_separation.{u} true) fun _ hN _ ⟨h1, h2, h3⟩ ↦
    ⟨hN.supportedSplittingIn h1, hN.separationPrincipleIn h2,
      hN.unpredictabilityPrincipleIn h3⟩

/-- **The profile of random reals over Cohen reals, with a Souslin tree.** `𝔟 = cov(ℳ) = ℵ₁ < 𝔡,
non(ℳ)`, there are splitting reals with supports; the separation and unpredictability principles
hold, and Borel guesses are missed. -/
theorem realised_random_cohen_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_random_cohen_separation.{u} true) fun _ hN _ ⟨h1, h2, h3⟩ ↦
    ⟨hN.supportedSplittingIn h1, hN.separationPrincipleIn h2,
      hN.unpredictabilityPrincipleIn h3⟩

/-- **The profile of the finite support iteration of random forcing, with a Souslin tree.** `𝔰 = 𝔟 =
ℵ₁ < cov(ℳ), non(ℳ)`, there are splitting reals with supports; the separation and unpredictability
principles hold, and Borel guesses are missed. -/
theorem realised_fsRandom_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_fsRandom_separation.{u} true) fun _ hN _ ⟨h1, h2, h3⟩ ↦
    ⟨hN.supportedSplittingIn h1, hN.separationPrincipleIn h2,
      hN.unpredictabilityPrincipleIn h3⟩

/-- **Large splitting number and small bounding number, with a Souslin tree.** `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`;
the separation and unpredictability principles hold, and Borel guesses are missed. -/
theorem realised_canjar_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_canjar_separation.{u} true) fun _ hN _ ⟨h1, h2⟩ ↦
    ⟨hN.separationPrincipleIn h1, hN.unpredictabilityPrincipleIn h2⟩

/-- **The profile of the Hechler model with a Souslin tree.** `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`; the separation
and unpredictability principles hold, and Borel guesses are missed. -/
theorem realised_hechler_borelGuessesMissed (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_row power (exists_hechler_separation.{u} true) fun _ hN _ ⟨h1, h2⟩ ↦
    ⟨hN.separationPrincipleIn h1, hN.unpredictabilityPrincipleIn h2⟩

/-- **Random reals over a model of `𝔟 > ℵ₁`, followed by a Souslin tree.** `𝔰 = cov(ℳ) = ℵ₁` and
`𝔟, 𝔡, non(ℳ) > ℵ₁`; the separation and unpredictability principles hold, and Borel guesses are
missed, with `2^ℵ₁ = 𝔠`. -/
theorem realised_random_bounding_borelGuessesMissed :
    ∃ N : CTM.{u}, (withTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨V, hV, hc, hb, hB⟩ := exists_treeBase_large_bounding.{u} false
  obtain ⟨G, hG, -⟩ := exists_generic V (randomAleph2 V) (randomAleph2 V).one_mem_P
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hR := randomAleph2_profile V hG hc.2 hV.tree
  have hd' := mt (randomPoset_dominatingNumberEqAleph1In_iff V _ _ hG).mp hd
  have hv : InvariantValues (V.extend _ hG).carrier true true true false true false false :=
    ⟨iff_of_true rfl hR.splitting,
      iff_of_true rfl (mt (randomPoset_boundingNumberEqAleph1In_iff V _ _ hG).mp hb),
      iff_of_true rfl hd', iff_of_false Bool.false_ne_true (not_not_intro hR.covering),
      iff_of_true rfl hR.uniformity,
      iff_of_false Bool.false_ne_true (randomPoset_not_borelIn V _ _ hG hB),
      iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd')⟩
  have ht : HasTrees (V.extend _ hG).carrier false :=
    hV.hasTrees (randomPoset_hasCCC _ _) hG (randomAleph2_power_iff V hG hc.2) fun T hT hTS ↦
      randomPoset_preserves_binarySouslinTree V aleph2In_mem _ hG hT hTS
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_pair _
    (hv.cell_withTree false hR.continuum ht.power_iff) (ht.pair rfl) (by simp) (by simp)
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum, hN.borelGuessesMissedIn,
    hN.separationPrincipleIn, hN.unpredictabilityPrincipleIn⟩

/-- **Martin's axiom for σ-centred posets, followed by a Souslin tree.**
`𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, Miller grouping and the separation and unpredictability principles
hold, and Borel guesses are missed, with `2^ℵ₁ = 𝔠`. -/
theorem realised_all_large_borelGuessesMissed :
    ∃ N : CTM.{u}, (withTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      MillerGroupingIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨W, ⟨T, hT, hTS, hN⟩, hc, hp, hMA, hCH, ht, hb⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  have hcov := martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hv : InvariantValues W.carrier false true true true true false false :=
    .of_large (iff_of_false Bool.false_ne_true
        (mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht))
      (iff_of_true rfl hb) (iff_of_true rfl hcov)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb)) hd
      (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  obtain ⟨N, hWN, h⟩ := exists_treeExtension_of_pair W
    (hv.cell_withTree false hc (iff_of_false Bool.false_ne_true (not_not_intro hp)))
    (hN W.carrier subset_rfl rfl hTS) (by simp) (by simp)
  exact ⟨N, h, hWN.continuumEqAleph2In hc, hWN.borelGuessesMissedIn,
    hWN.treeStep.millerGroupingIn_iff.mpr (millerGroupingIn_of_not_towerNumberEqAleph1In ht),
    hWN.separationPrincipleIn, hWN.unpredictabilityPrincipleIn⟩

assert_standard_axioms realised_laver_borelGuessesMissed
assert_standard_axioms realised_mathias_borelGuessesMissed
assert_standard_axioms realised_miller_borelGuessesMissed
assert_standard_axioms realised_sacks_borelGuessesMissed
assert_standard_axioms realised_filterMiller_borelGuessesMissed
assert_standard_axioms realised_noPartition_borelGuessesMissed
assert_standard_axioms realised_noPartition_uniformity_borelGuessesMissed
assert_standard_axioms realised_cohen_borelGuessesMissed
assert_standard_axioms realised_random_borelGuessesMissed
assert_standard_axioms realised_random_cohen_borelGuessesMissed
assert_standard_axioms realised_fsRandom_borelGuessesMissed
assert_standard_axioms realised_canjar_borelGuessesMissed
assert_standard_axioms realised_hechler_borelGuessesMissed
assert_standard_axioms realised_random_bounding_borelGuessesMissed
assert_standard_axioms realised_all_large_borelGuessesMissed

end TopologyByExample.Forcing.UniverseProfile
