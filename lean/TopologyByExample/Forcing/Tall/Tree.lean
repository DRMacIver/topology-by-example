/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowSplitting.Reaping
public import TopologyByExample.Forcing.NarrowColumns.Tree
public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.SmallSplitting.PairRow
public import TopologyByExample.Forcing.TreeNormality.Extension
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.FSRandom.Bounding

/-!
# A last extension by a Souslin tree

The last step adds no reals. The chain condition also controls new families of reals and
preserves the power bounds. The large tower number is needed only before the last step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel _root_.TopologyByExample.Forcing.SplittingColumns CoherentNormality

/-- Joint consequences of forcing with a Souslin tree after the narrow iteration. -/
theorem tree_values (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)
    (ht : ¬ TowerNumberEqAleph1In M.carrier) (hs : SplitsSmall M.carrier)
    (hc : ContinuumEqAleph3In M.carrier) (hp : PowerAleph2LeContinuumIn M.carrier)
    (h₂ : SplittingNumberLeAleph2In M.carrier)
    (hv : BoundedTestsIn M.carrier (aleph2In M.carrier)) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      BorelGuessesMissedIn (M.extend _ hG).carrier ∧
      SeparationPrincipleIn (M.extend _ hG).carrier ∧
      UnpredictabilityPrincipleIn (M.extend _ hG).carrier ∧
      SplittingNumberLeAleph2In (M.extend _ hG).carrier ∧
      SplittingColumnsIn (M.extend _ hG).carrier ∧
      ContinuumEqAleph3In (M.extend _ hG).carrier ∧
      PowerAleph2LeContinuumIn (M.extend _ hG).carrier ∧
      SplitsSmall (M.extend _ hG).carrier := by
  have hcc := b3SouslinTreePoset_hasCCC S hS hT
  have h1 := aleph1In_mem (M := M.carrier)
  have h3 := aleph3In_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hi : HasInjectionIn M.carrier S (aleph3In M.carrier) :=
    hasInjectionIn_trans hS h1 h3 (souslinTree_small hS hT) (hasInjectionIn_of_subset h1
      (isOrdinal_aleph3In.isTransitive _ (alephNatIn_mem_of_lt (m := 1) (n := 3) (by decide))))
  have hp' := preserve_power (hasInjectionIn_trans (powersetIn_mem aleph2In_mem)
    (powersetIn_mem hw) h3 hp hc.2) hcc hi hG
  have he : TreeExtension M (M.extend _ hG) := .mk hS hT hG
  refine ⟨fun h ↦ ht (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In
      ((souslinTree_splittingNumberEqAleph1In_iff M hS hT hG).mp h)),
    fun h ↦ ht (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
      ((souslinTree_boundingNumberEqAleph1In_iff M hS hT hG).mp h)),
    fun h ↦ ht (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In
      ((souslinTree_meagreCoveringEqAleph1In_iff M hS hT hG).mp h)),
    he.borelGuessesMissedIn, he.separationPrincipleIn, he.unpredictabilityPrincipleIn,
    h₂.souslinTree M hS hT hG, splittingColumnsIn_souslin_aleph3 hv hc hp hS hT hG,
    (hs.souslinTree M hS hT hG).values hp'⟩

assert_standard_axioms tree_values

end TopologyByExample.Forcing.Tall
