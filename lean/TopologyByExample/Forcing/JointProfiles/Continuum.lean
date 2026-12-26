/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.CanjarQSet.Model
import TopologyByExample.Forcing.HechlerQSet.Model
import TopologyByExample.Forcing.MixedIteration.Model
import TopologyByExample.Forcing.NoNewReals.Main
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.RandomTreeIteration.QSet
import TopologyByExample.Forcing.TowerQSet.Model
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.JointProfiles.CreatureQSets
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.JointProfiles.NoPartition
import TopologyByExample.Forcing.JointProfiles.RandomCohen
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# The profiles together with the value of the continuum

For each profile realised by a countable transitive model we give one model which has the profile
and whose continuum is known. In all these models `𝔠 = ℵ₂`, except in the models of the continuum
hypothesis and in the two random extensions with `𝔠 < 2^ℵ₁` and without Souslin trees, in which
`𝔠 > ℵ₂`.

The theorems which also give the ground models, the posets and the generic filters are in the other
files of this directory. For the `Q`-sets added by finite support iterations, and for the profiles
of Martin's axiom and of a large tower number, only the last model is given.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- The value of the continuum is kept by the last step. -/
private theorem exists_of_lastStep {v : UniverseProfile} {W N : CTM.{u}} (h : LastStep W N)
    (hc : ContinuumEqAleph2In W.carrier) (hv : v.Holds N.carrier) :
    ∃ N : CTM.{u}, v.Holds N.carrier ∧ ContinuumEqAleph2In N.carrier :=
  ⟨N, hv, h.continuumEqAleph2In hc⟩

/-- `𝔰, 𝔟, non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_cohen_continuum : ∃ N : CTM.{u},
    (withTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_cohen_tree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_cohen_power_continuum : ∃ N : CTM.{u},
    (withTree true true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_cohen_tree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and a partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_random_continuum : ∃ N : CTM.{u},
    (withTree false true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_random_tree.{u} false
  exact exists_of_lastStep hN hc.continuum h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and a partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_random_power_continuum : ∃ N : CTM.{u},
    (withTree true true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_random_tree.{u} true
  exact exists_of_lastStep hN hc.continuum h

/-- `𝔰, 𝔟, cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_random_cohen_continuum : ∃ N : CTM.{u},
    (withTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, hc, hN, h⟩ := exists_random_cohen_tree.{u} false
  exact exists_of_lastStep hN hc.continuum h

/-- `𝔰, 𝔟, cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_random_cohen_power_continuum : ∃ N : CTM.{u},
    (withTree true true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, hc, hN, h⟩ := exists_random_cohen_tree.{u} true
  exact exists_of_lastStep hN hc.continuum h

/-- `𝔰, cov(ℳ) = ℵ₁` and `𝔟, 𝔡, non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_random_bounding_continuum : ∃ N : CTM.{u},
    (withTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, hc, hN, h⟩ := exists_random_bounding_tree.{u} false
  exact exists_of_lastStep hN hc.continuum h

/-- `𝔰, cov(ℳ) = ℵ₁` and `𝔟, 𝔡, non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_random_bounding_power_continuum : ∃ N : CTM.{u},
    (withTree true true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, hc, hN, h⟩ := exists_random_bounding_tree.{u} true
  exact exists_of_lastStep hN hc.continuum h

/-- `𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_fsRandom_continuum : ∃ N : CTM.{u},
    (withTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, hc, hN, h⟩ := exists_fsRandom_tree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_fsRandom_power_continuum : ∃ N : CTM.{u},
    (withTree true true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, hc, hN, h⟩ := exists_fsRandom_tree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰 = ℵ₁` and `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_hechler_continuum : ∃ N : CTM.{u},
    (withTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, hc, hN, h⟩ := exists_hechler_tree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰 = ℵ₁` and `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_hechler_power_continuum : ∃ N : CTM.{u},
    (withTree true true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, hc, hN, h⟩ := exists_hechler_tree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_canjar_continuum : ∃ N : CTM.{u},
    (withTree false false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hc, hN, h⟩ := exists_canjar_tree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_canjar_power_continuum : ∃ N : CTM.{u},
    (withTree true false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hc, hN, h⟩ := exists_canjar_tree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_all_large_continuum : ∃ N : CTM.{u},
    (withTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, hc, hN, h⟩ := exists_all_large_tree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_all_large_power_continuum : ∃ N : CTM.{u},
    (withTree true false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, hc, hN, h⟩ := exists_all_large_tree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔟, cov(ℳ) = ℵ₁` and `𝔰, 𝔡, non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_filterMiller_continuum : ∃ N : CTM.{u},
    (withTree false false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_filterMiller_tree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔟, cov(ℳ) = ℵ₁` and `𝔰, 𝔡, non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_filterMiller_power_continuum : ∃ N : CTM.{u},
    (withTree true false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_filterMiller_tree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) = ℵ₁` and no partition of the Cantor space into `ℵ₁` closed sets, with
`𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_noPartition_continuum : ∃ N : CTM.{u},
    (withTree false true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, hc, hN, h⟩ := exists_noPartition_tree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) = ℵ₁` and no partition of the Cantor space into `ℵ₁` closed sets, with
`𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_noPartition_power_continuum : ∃ N : CTM.{u},
    (withTree true true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, hc, hN, h⟩ := exists_noPartition_tree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and no partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and a Souslin tree. -/
theorem realised_noPartition_uniformity_continuum : ∃ N : CTM.{u},
    (withTree false true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_noPartition_uniformity_tree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and no partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and a Souslin tree. -/
theorem realised_noPartition_uniformity_power_continuum : ∃ N : CTM.{u},
    (withTree true true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_noPartition_uniformity_tree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_mathias_cohen_noTree_power_continuum : ∃ N : CTM.{u},
    (withoutTree true false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_mathias_cohen_noTree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔟, cov(ℳ) = ℵ₁` and `𝔰, 𝔡, non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_filterMiller_noTree_continuum : ∃ N : CTM.{u},
    (withoutTree false false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_filterMiller_noTree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔟, cov(ℳ) = ℵ₁` and `𝔰, 𝔡, non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_filterMiller_noTree_power_continuum : ∃ N : CTM.{u},
    (withoutTree true false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_filterMiller_noTree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰 = ℵ₁` and `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_hechler_noTree_power_continuum : ∃ N : CTM.{u},
    (withoutTree true true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_hechler_souslinFree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_narrow_noTree_power_continuum : ∃ N : CTM.{u},
    (withoutTree true true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_narrow_noTree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_noSouslin_narrow_continuum : ∃ N : CTM.{u},
    (withoutTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_narrow_noTree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_noSouslin_cohen_continuum : ∃ N : CTM.{u},
    (withoutTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_cohen_noTree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_noSouslin_cohen_power_continuum : ∃ N : CTM.{u},
    (withoutTree true true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_cohen_noTree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_bigFamilies_cohen_noTree_continuum : ∃ N : CTM.{u},
    (withoutTree false false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_bigFamilies_cohen_noTree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_bigFamilies_cohen_noTree_power_continuum : ∃ N : CTM.{u},
    (withoutTree true false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_bigFamilies_cohen_noTree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) = ℵ₁` and no partition of the Cantor space into `ℵ₁` closed sets, with
`𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_noPartition_noTree_continuum : ∃ N : CTM.{u},
    (withoutTree false true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, hc, hN, h⟩ := exists_noPartition_noTree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) = ℵ₁` and no partition of the Cantor space into `ℵ₁` closed sets, with
`𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_noPartition_noTree_power_continuum : ∃ N : CTM.{u},
    (withoutTree true true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, hc, hN, h⟩ := exists_noPartition_noTree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and no partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_noPartition_uniformity_noTree_continuum : ∃ N : CTM.{u},
    (withoutTree false true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_noPartition_uniformity_noTree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and no partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_noPartition_uniformity_noTree_power_continuum : ∃ N : CTM.{u},
    (withoutTree true true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_noPartition_uniformity_noTree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and a partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and no Souslin trees. -/
theorem realised_partition_uniformity_noTree_continuum : ∃ N : CTM.{u},
    (withoutTree false true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_partition_uniformity_noTree.{u} false
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and a partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and no Souslin trees. -/
theorem realised_partition_uniformity_noTree_power_continuum : ∃ N : CTM.{u},
    (withoutTree true true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, hN, h⟩ := exists_partition_uniformity_noTree.{u} true
  exact exists_of_lastStep hN hc h

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂` and no Souslin trees. -/
theorem realised_all_large_noTree_continuum : ∃ N : CTM.{u},
    (withoutTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, hc, hN, h⟩ := exists_all_large_noTree.{u}
  exact exists_of_lastStep hN hc h

/-- `𝔰 = ℵ₁` and `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂` and no Souslin trees. -/
theorem realised_hechler_noTree_continuum : ∃ N : CTM.{u},
    (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, hc, hN, h⟩ := exists_hechler_noTree.{u}
  exact exists_of_lastStep hN hc h

/-- `𝔰, cov(ℳ) = ℵ₁` and `𝔟, 𝔡, non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂` and no Souslin trees. -/
theorem realised_random_martin_continuum : ∃ N : CTM.{u},
    (withoutTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, hc, h⟩ := exists_random_martin.{u}
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂` and no Souslin trees. -/
theorem realised_random_keeping_continuum : ∃ N : CTM.{u},
    (withoutTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, hc, h⟩ := exists_random_keeping.{u}
  exact ⟨_, h, hc⟩

/-- `𝔰, cov(ℳ) = ℵ₁` and `𝔟, 𝔡, non(ℳ) > ℵ₁`, with `ℵ₂ < 𝔠 < 2^ℵ₁` and no Souslin trees. -/
theorem realised_random_martin_power_continuum : ∃ N : CTM.{u},
    (withoutTree true true true true false true false false).Holds N.carrier ∧
      ContinuumGtAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_random_martin_power.{u}
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with `ℵ₂ < 𝔠 < 2^ℵ₁` and no Souslin trees. -/
theorem realised_random_keeping_power_continuum : ∃ N : CTM.{u},
    (withoutTree true true false true false true false false).Holds N.carrier ∧
      ContinuumGtAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_random_keeping_power.{u}
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) = ℵ₁` and no partition of the Cantor space into `ℵ₁` closed sets, with
`𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_noPartition_continuum : ∃ N : CTM.{u},
    (withQSet true false false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_noPartition.{u} false
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) = ℵ₁` and no partition of the Cantor space into `ℵ₁` closed sets, with
`𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no Souslin trees. -/
theorem realised_qSet_noPartition_noSouslin_continuum : ∃ N : CTM.{u},
    (withQSet true false false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_noPartition.{u} true
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) = ℵ₁` and a partition of the Cantor space into `ℵ₁` closed sets, with
`𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_partition_continuum : ∃ N : CTM.{u},
    (withQSet true false false false false false true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_partition.{u} false
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) = ℵ₁` and a partition of the Cantor space into `ℵ₁` closed sets, with
`𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no Souslin trees. -/
theorem realised_qSet_partition_noSouslin_continuum : ∃ N : CTM.{u},
    (withQSet true false false false false false true true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_partition.{u} true
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and no partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_noPartition_uniformity_continuum : ∃ N : CTM.{u},
    (withQSet true false false false true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_noPartition_uniformity.{u} false
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and no partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no Souslin trees. -/
theorem realised_qSet_noPartition_noSouslin_uniformity_continuum : ∃ N : CTM.{u},
    (withQSet true false false false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_noPartition_uniformity.{u} true
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and a partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_partition_uniformity_continuum : ∃ N : CTM.{u},
    (withQSet true false false false true false true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_partition_uniformity.{u} false
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁` and a partition of the Cantor space into `ℵ₁` closed
sets, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no Souslin trees. -/
theorem realised_qSet_partition_noSouslin_uniformity_continuum : ∃ N : CTM.{u},
    (withQSet true false false false true false true true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_partition_uniformity.{u} true
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a
Souslin tree. -/
theorem realised_qSet_splitting_continuum : ∃ N : CTM.{u},
    (withQSet true false true false true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_splitting.{u} false
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no
Souslin trees. -/
theorem realised_qSet_splitting_noSouslin_continuum : ∃ N : CTM.{u},
    (withQSet true false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_splitting.{u} true
  exact ⟨_, h, hc⟩

/-- `𝔟, cov(ℳ) = ℵ₁` and `𝔰, 𝔡, non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a
Souslin tree. -/
theorem realised_qSet_unsplit_continuum : ∃ N : CTM.{u},
    (withQSet false false true false true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_unsplit.{u} false
  exact ⟨_, h, hc⟩

/-- `𝔟, cov(ℳ) = ℵ₁` and `𝔰, 𝔡, non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no
Souslin trees. -/
theorem realised_qSet_unsplit_noSouslin_continuum : ∃ N : CTM.{u},
    (withQSet false false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_unsplit.{u} true
  exact ⟨_, h, hc⟩

/-- `cov(ℳ) = ℵ₁` and `𝔰, 𝔟, 𝔡, non(ℳ) > ℵ₁` and Borel's conjecture, with `𝔠 = 2^ℵ₁ = ℵ₂`, an
uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_borel_continuum : ∃ N : CTM.{u},
    (withQSet false true true false true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_borel.{u} false
  exact ⟨_, h, hc⟩

/-- `cov(ℳ) = ℵ₁` and `𝔰, 𝔟, 𝔡, non(ℳ) > ℵ₁` and Borel's conjecture, with `𝔠 = 2^ℵ₁ = ℵ₂`, an
uncountable `Q`-set and no Souslin trees. -/
theorem realised_qSet_borel_noSouslin_continuum : ∃ N : CTM.{u},
    (withQSet false true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_borel.{u} true
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, cov(ℳ), non(ℳ) = ℵ₁` and `𝔡 > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a
Souslin tree. -/
theorem realised_qSet_coding_continuum : ∃ N : CTM.{u},
    (withQSet true false true false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_coding.{u} false
  exact ⟨_, h, hc⟩

/-- `𝔰, 𝔟, cov(ℳ), non(ℳ) = ℵ₁` and `𝔡 > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no
Souslin trees. -/
theorem realised_qSet_coding_noSouslin_continuum : ∃ N : CTM.{u},
    (withQSet true false true false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hc, h⟩ := exists_qSet_coding.{u} true
  exact ⟨_, h, hc⟩

/-- `𝔰, cov(ℳ) = ℵ₁` and `𝔟, 𝔡, non(ℳ) > ℵ₁` and Borel's conjecture, with `𝔠 = 2^ℵ₁ = ℵ₂`, an
uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_measured_continuum : ∃ N : CTM.{u},
    (withQSet true true true false true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, hc, h⟩ := exists_qSet_measured.{u} false
  exact ⟨_, h, hc⟩

/-- `𝔰, cov(ℳ) = ℵ₁` and `𝔟, 𝔡, non(ℳ) > ℵ₁` and Borel's conjecture, with `𝔠 = 2^ℵ₁ = ℵ₂`, an
uncountable `Q`-set and no Souslin trees. -/
theorem realised_qSet_measured_noSouslin_continuum : ∃ N : CTM.{u},
    (withQSet true true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, _, _, _, _, _, _, hc, h⟩ := exists_qSet_measured.{u} true
  exact ⟨_, h, hc⟩

/-- If `cov(ℳ) > ℵ₁`, then the other invariants determine the profile with an uncountable
`Q`-set. -/
private theorem exists_qSet_of_covering {s b n sh : Bool} (N : CTM.{u})
    (hc : ContinuumEqAleph2In N.carrier) (hQ : ExistsQSetIn N.carrier)
    (ht : TowerNumberEqAleph1In N.carrier) (hcov : ¬ MeagreCoveringEqAleph1In N.carrier)
    (hs : s ↔ SplittingNumberEqAleph1In N.carrier) (hb : b ↔ ¬ BoundingNumberEqAleph1In N.carrier)
    (hn : n ↔ ¬ MeagreUniformityEqAleph1In N.carrier)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) :
    ∃ N : CTM.{u}, (withQSet s b true true n false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier :=
  ⟨N, (InvariantValues.of_large hs hb (iff_of_true rfl hcov) hn
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)).holds_withQSet hc hQ ht hT, hc⟩

/-- `𝔰, 𝔟, non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a
Souslin tree. -/
theorem realised_qset_tree_continuum : ∃ N : CTM.{u},
    (withQSet true false true true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hc, -, hQ, hcov, hn, hT⟩ := exists_ctm_qset_souslinTree.{u}
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  exact exists_qSet_of_covering N hc hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) hcov
    (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (iff_of_false Bool.false_ne_true (not_not_intro hT))

/-- `𝔰, 𝔟, non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no
Souslin trees. -/
theorem realised_qset_noTree_continuum : ∃ N : CTM.{u},
    (withQSet true false true true false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hc, -, hQ, hcov, hn, hT⟩ := exists_ctm_qset_not_souslinTree.{u}
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  exact exists_qSet_of_covering N hc hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) hcov
    (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (iff_of_true rfl hT)

/-- `𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a
Souslin tree. -/
theorem realised_qset_narrow_tree_continuum : ∃ N : CTM.{u},
    (withQSet true false true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hc, -, hQ, hcov, hn, hb, hs, hT⟩ := exists_ctm_qset_smallBounding_souslinTree.{u}
  exact exists_qSet_of_covering N hc hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) hcov
    (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hn)
    (iff_of_false Bool.false_ne_true (not_not_intro hT))

/-- `𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no
Souslin trees. -/
theorem realised_qset_narrow_noTree_continuum : ∃ N : CTM.{u},
    (withQSet true false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hc, -, hQ, hcov, hn, hb, hs, hT⟩ := exists_ctm_qset_smallBounding_noSouslin.{u}
  exact exists_qSet_of_covering N hc hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) hcov
    (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hn)
    (iff_of_true rfl hT)

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a Souslin
tree. -/
theorem realised_tower_qset_tree_continuum : ∃ N : CTM.{u},
    (withQSet false true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hc, -, ht, hs, hb, hcov, hQ, hT⟩ := Tower.exists_ctm_qset.{u} (false = true)
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact exists_qSet_of_covering N hc hQ ht hcov
    (iff_of_false Bool.false_ne_true hs) (iff_of_true rfl hb) (iff_of_true rfl hn) hT

/-- `𝔰 = ℵ₁` and `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a
Souslin tree. -/
theorem realised_hechler_qset_tree_continuum : ∃ N : CTM.{u},
    (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hc, -, hs, hb, hcov, hQ, hT⟩ := Avoid.exists_ctm_qset.{u} (false = true)
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact exists_qSet_of_covering N hc hQ (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs)
    hcov (iff_of_true rfl hs) (iff_of_true rfl hb) (iff_of_true rfl hn) hT

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a
Souslin tree. -/
theorem realised_qset_largeSplitting_tree_continuum : ∃ N : CTM.{u},
    (withQSet false false true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hc, -, hQ, hcov, hb, hs, hT⟩ :=
    CanjarQSet.exists_ctm_qset_largeSplitting.{u} (false = true)
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  exact exists_qSet_of_covering N hc hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) hcov
    (iff_of_false Bool.false_ne_true hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_true rfl hn) hT

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no Souslin
trees. -/
theorem realised_tower_qset_noTree_continuum : ∃ N : CTM.{u},
    (withQSet false true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hc, -, ht, hs, hb, hcov, hQ, hT⟩ := Tower.exists_ctm_qset.{u} (true = true)
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact exists_qSet_of_covering N hc hQ ht hcov
    (iff_of_false Bool.false_ne_true hs) (iff_of_true rfl hb) (iff_of_true rfl hn) hT

/-- `𝔰 = ℵ₁` and `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no
Souslin trees. -/
theorem realised_hechler_qset_noTree_continuum : ∃ N : CTM.{u},
    (withQSet true true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hc, -, hs, hb, hcov, hQ, hT⟩ := Avoid.exists_ctm_qset.{u} (true = true)
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact exists_qSet_of_covering N hc hQ (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs)
    hcov (iff_of_true rfl hs) (iff_of_true rfl hb) (iff_of_true rfl hn) hT

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no
Souslin trees. -/
theorem realised_qset_largeSplitting_noTree_continuum : ∃ N : CTM.{u},
    (withQSet false false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hc, -, hQ, hcov, hb, hs, hT⟩ :=
    CanjarQSet.exists_ctm_qset_largeSplitting.{u} (true = true)
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  exact exists_qSet_of_covering N hc hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) hcov
    (iff_of_false Bool.false_ne_true hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_true rfl hn) hT

/-- Martin's axiom at `ℵ₁` and `𝔠 = ℵ₂`. -/
theorem realised_martinAxiom_continuum : ∃ N : CTM.{u},
    martinAxiom.Holds N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  obtain ⟨V, -, hc, -, -, -, -, -, -, -, -, -, -, hMA⟩ :=
    exists_ctm_model4_ma_aleph1_profile.{u}
  exact ⟨V, holds_martinAxiom hMA, hc⟩

/-- `𝔱 > ℵ₁` and a Souslin tree, with `𝔠 = ℵ₂`. -/
theorem realised_largeTowerNumber_tree_continuum : ∃ N : CTM.{u},
    (largeTowerNumber false).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  obtain ⟨M, hT, hMA, hCH, hc, -, -, -, -, ht, -, hM, -⟩ :=
    exists_ctm_model7a_st_ma_sigma_centred.{u}
  exact ⟨M, holds_largeTowerNumber ht
      (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In
    hMA hCH) hM false (iff_of_false Bool.false_ne_true (not_not_intro hT)), hc⟩

/-- `𝔱 > ℵ₁` and no Souslin trees, without `MA(ℵ₁)` and with `𝔠 = ℵ₂`. -/
theorem realised_largeTowerNumber_noTree_continuum : ∃ N : CTM.{u},
    (largeTowerNumber true).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, ht, hT, hM, hc, -, hcov⟩ := exists_ctm_noTower_noSouslin_notMartinAxiom.{u}
  exact ⟨N, holds_largeTowerNumber ht hcov hM true (iff_of_true rfl hT), hc⟩

/-- The continuum hypothesis with a Souslin tree; so the continuum is not `ℵ₂`. -/
theorem realised_continuumHypothesis_tree_continuum : ∃ N : CTM.{u},
    (continuumHypothesis false).Holds N.carrier ∧ ¬ ContinuumEqAleph2In N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  exact ⟨M, holds_continuumHypothesis hCH false (iff_of_false Bool.false_ne_true
    (not_not_intro (diamondIn_implies_existsBinarySouslinTreeIn hD))),
    fun h ↦ continuumEqAleph2In_implies_not_chIn h hCH⟩

/-- The continuum hypothesis with no Souslin trees; so the continuum is not `ℵ₂`. -/
theorem realised_continuumHypothesis_souslinHypothesis_continuum : ∃ N : CTM.{u},
    (continuumHypothesis true).Holds N.carrier ∧ ¬ ContinuumEqAleph2In N.carrier := by
  obtain ⟨N, hCH, hT⟩ := NoNewReals.exists_ctm_ch_souslinHypothesis.{u}
  exact ⟨N, holds_continuumHypothesis hCH true (iff_of_true rfl hT),
    fun h ↦ continuumEqAleph2In_implies_not_chIn h hCH⟩

assert_standard_axioms realised_cohen_continuum
assert_standard_axioms realised_cohen_power_continuum
assert_standard_axioms realised_random_continuum
assert_standard_axioms realised_random_power_continuum
assert_standard_axioms realised_random_cohen_continuum
assert_standard_axioms realised_random_cohen_power_continuum
assert_standard_axioms realised_random_bounding_continuum
assert_standard_axioms realised_random_bounding_power_continuum
assert_standard_axioms realised_fsRandom_continuum
assert_standard_axioms realised_fsRandom_power_continuum
assert_standard_axioms realised_hechler_continuum
assert_standard_axioms realised_hechler_power_continuum
assert_standard_axioms realised_canjar_continuum
assert_standard_axioms realised_canjar_power_continuum
assert_standard_axioms realised_all_large_continuum
assert_standard_axioms realised_all_large_power_continuum
assert_standard_axioms realised_filterMiller_continuum
assert_standard_axioms realised_filterMiller_power_continuum
assert_standard_axioms realised_noPartition_continuum
assert_standard_axioms realised_noPartition_power_continuum
assert_standard_axioms realised_noPartition_uniformity_continuum
assert_standard_axioms realised_noPartition_uniformity_power_continuum
assert_standard_axioms realised_mathias_cohen_noTree_power_continuum
assert_standard_axioms realised_filterMiller_noTree_continuum
assert_standard_axioms realised_filterMiller_noTree_power_continuum
assert_standard_axioms realised_hechler_noTree_power_continuum
assert_standard_axioms realised_narrow_noTree_power_continuum
assert_standard_axioms realised_noSouslin_narrow_continuum
assert_standard_axioms realised_noSouslin_cohen_continuum
assert_standard_axioms realised_noSouslin_cohen_power_continuum
assert_standard_axioms realised_bigFamilies_cohen_noTree_continuum
assert_standard_axioms realised_bigFamilies_cohen_noTree_power_continuum
assert_standard_axioms realised_noPartition_noTree_continuum
assert_standard_axioms realised_noPartition_noTree_power_continuum
assert_standard_axioms realised_noPartition_uniformity_noTree_continuum
assert_standard_axioms realised_noPartition_uniformity_noTree_power_continuum
assert_standard_axioms realised_partition_uniformity_noTree_continuum
assert_standard_axioms realised_partition_uniformity_noTree_power_continuum
assert_standard_axioms realised_all_large_noTree_continuum
assert_standard_axioms realised_hechler_noTree_continuum
assert_standard_axioms realised_random_martin_continuum
assert_standard_axioms realised_random_keeping_continuum
assert_standard_axioms realised_random_martin_power_continuum
assert_standard_axioms realised_random_keeping_power_continuum
assert_standard_axioms realised_qSet_noPartition_continuum
assert_standard_axioms realised_qSet_noPartition_noSouslin_continuum
assert_standard_axioms realised_qSet_partition_continuum
assert_standard_axioms realised_qSet_partition_noSouslin_continuum
assert_standard_axioms realised_qSet_noPartition_uniformity_continuum
assert_standard_axioms realised_qSet_noPartition_noSouslin_uniformity_continuum
assert_standard_axioms realised_qSet_partition_uniformity_continuum
assert_standard_axioms realised_qSet_partition_noSouslin_uniformity_continuum
assert_standard_axioms realised_qSet_splitting_continuum
assert_standard_axioms realised_qSet_splitting_noSouslin_continuum
assert_standard_axioms realised_qSet_unsplit_continuum
assert_standard_axioms realised_qSet_unsplit_noSouslin_continuum
assert_standard_axioms realised_qSet_borel_continuum
assert_standard_axioms realised_qSet_borel_noSouslin_continuum
assert_standard_axioms realised_qSet_coding_continuum
assert_standard_axioms realised_qSet_coding_noSouslin_continuum
assert_standard_axioms realised_qSet_measured_continuum
assert_standard_axioms realised_qSet_measured_noSouslin_continuum
assert_standard_axioms realised_qset_tree_continuum
assert_standard_axioms realised_qset_noTree_continuum
assert_standard_axioms realised_qset_narrow_tree_continuum
assert_standard_axioms realised_qset_narrow_noTree_continuum
assert_standard_axioms realised_tower_qset_tree_continuum
assert_standard_axioms realised_hechler_qset_tree_continuum
assert_standard_axioms realised_qset_largeSplitting_tree_continuum
assert_standard_axioms realised_tower_qset_noTree_continuum
assert_standard_axioms realised_hechler_qset_noTree_continuum
assert_standard_axioms realised_qset_largeSplitting_noTree_continuum
assert_standard_axioms realised_martinAxiom_continuum
assert_standard_axioms realised_largeTowerNumber_tree_continuum
assert_standard_axioms realised_largeTowerNumber_noTree_continuum
assert_standard_axioms realised_continuumHypothesis_tree_continuum
assert_standard_axioms realised_continuumHypothesis_souslinHypothesis_continuum

end TopologyByExample.Forcing.UniverseProfile
