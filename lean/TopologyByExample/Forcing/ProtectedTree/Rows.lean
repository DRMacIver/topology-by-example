/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedRows.Protected
public import TopologyByExample.Forcing.PartitionLocalization.SplittingMiller
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.MixedRows.Classical
import TopologyByExample.Forcing.MixedRows.Pairs
import TopologyByExample.Forcing.MixedRows.Partitions
import TopologyByExample.Forcing.MixedRows.Splitting

/-!
# Separation and unpredictability in the absence of Souslin trees

Each of the following applications uses the same even stages as its
ladder uniformisation counterpart. At odd stages mark with the coherent
tree as guide. In every case the branch extension removes the last
Souslin tree and the optional collapse preserves both principles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProtectedTree

open TransitiveModel UniverseProfile CoherentNormality

/-- Miller forcing gives bounded localisation and `non(ℳ) = ℵ₁ < 𝔡`. -/
theorem miller (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ BoundedLocalizationIn N.carrier :=
  MixedRows.miller.separation_with power

/-- Laver forcing gives Borel’s conjecture with `𝔰 = ℵ₁`. -/
theorem laver (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ BoundedLocalizationIn N.carrier :=
  MixedRows.laver.separation_with power

/-- Mathias forcing gives Borel’s conjecture with `𝔰 > ℵ₁`. -/
theorem mathias (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ BoundedLocalizationIn N.carrier :=
  MixedRows.mathias.separation_with power

/-- Hechler forcing gives `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`. -/
theorem hechler (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  MixedRows.hechler.separation power

/-- Narrow sets give `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`. -/
theorem narrow (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  MixedRows.narrow.separation power

/-- Sacks forcing gives the slalom property and a closed partition. -/
theorem sacks (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ SlalomPropertyIn N.carrier :=
  MixedRows.sacks.separation_with power

/-- Forcing with promises gives the slalom property without a closed partition. -/
theorem promise (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ SlalomPropertyIn N.carrier :=
  MixedRows.promise.separation_with power

/-- Wide trees give `𝔡 = ℵ₁ < non(ℳ)` with a closed partition. -/
theorem wide (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  MixedRows.wide.separation power

/-- Cohen reals give `non(ℳ) = ℵ₁ < cov(ℳ)`. -/
theorem cohen (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  MixedRows.cohen.separation power

/-- Filter Miller forcing gives `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`. -/
theorem bigFamilies (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  MixedRows.bigFamilies.separation power

/-- Mathias and Cohen forcing give `𝔰, 𝔟, cov(ℳ) > ℵ₁`. -/
theorem mathias_cohen (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  MixedRows.mathias_cohen.separation power

/-- Filter Miller and Cohen forcing give `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`. -/
theorem bigFamilies_cohen (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  MixedRows.bigFamilies_cohen.separation power

/-- Promises and wide trees give `𝔡 = ℵ₁ < non(ℳ)` without a closed partition. -/
theorem promise_wide (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  MixedRows.promise_wide.separation power

/-- Miller forcing and splitting posets give `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`. -/
theorem splitting_miller (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ OneBoundLocalizationIn N.carrier :=
  MixedRows.splitting_miller.separation_with power

end TopologyByExample.Forcing.ProtectedTree

assert_standard_axioms TopologyByExample.Forcing.ProtectedTree.sacks
assert_standard_axioms TopologyByExample.Forcing.ProtectedTree.splitting_miller
