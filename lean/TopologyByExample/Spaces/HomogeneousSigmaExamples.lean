/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaProfiles
public import TopologyByExample.Spaces.HomogeneousSigmaComb
public import TopologyByExample.Spaces.HomogeneousSigmaConsequences
public import TopologyByExample.Spaces.HomogeneousSigmaObstructions
public import TopologyByExample.Spaces.HomogeneousSigmaReal
public import TopologyByExample.Spaces.HomogeneousSigmaSubproducts
public import TopologyByExample.Spaces.HomogeneousSigmaVariation
public import TopologyByExample.Spaces.HomogeneousSigmaWeight
public import TopologyByExample.Operators.WedgePointed
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.TinyBundle031
import TopologyByExample.Theorems.CorkscrewDispersionTree
import TopologyByExample.Theorems.SparseTwin022
import TopologyByExample.Theorems.PairPointed
import TopologyByExample.ForbiddenTriples.LocalPaths

/-!
# Homogeneous Σ-products from four factors

The complete Erdős dispersion space gives an example with fixed
points and an unbounded continuous function. The interval, the comb
and the Stone–Čech compactification of the integers separate several
compactness and homotopy properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open Cardinal LocalHomotopy

/-- Continuum index size dominates a second countable T₁ factor. -/
theorem small_factor {X : Type} [TopologicalSpace X] [SecondCountableTopology X] [T1Space X] :
    max #X #ℝ = 𝔠 := by
  rw [mk_real, max_eq_right cardinal_mk_le_continuum_of_secondCountable_t0]

/-- A T₁ dispersion point rules out nonconstant paths. -/
theorem erdos_pathless : TotallyPathDisconnectedSpace CompleteErdosInfinity :=
  totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint

/-- The dispersion space is nontrivial. -/
instance erdos_nontrivial : Nontrivial CompleteErdosInfinity := by
  rcases subsingleton_or_nontrivial CompleteErdosInfinity with h | h
  · exact (erdos_not_pseudocompact inferInstance).elim
  exact h

/-- There is at least one point of the comb to which no pointed contraction exists. -/
theorem comb_not_pointed : ¬Pointed CombSpace := by
  intro h
  apply ForbiddenTriples.a5_2 CombSpace (PointedContractions.lc h)
  exact fun _ ↦ CombSpace.not_locallyConnectedSpace inferInstance

/-- The comb contracts, so all maps into it from spheres contract. -/
theorem comb_weak : WeakContractible CombSpace := weakContractible_of_contractible

/-- The interval admits all pointed contractions. -/
theorem interval_pointed : Pointed unitInterval := unitInterval_pointed_contraction

/-- Two different points give different principal ultrafilters. -/
instance ultrafilter_nontrivial {X : Type*} [Nontrivial X] : Nontrivial (Ultrafilter X) :=
  Ultrafilter.pure_injective.nontrivial

/-- The large factor determines the number of coordinates for βℕ. -/
theorem beta_size : max #(Ultrafilter ℕ) #ℝ = 2 ^ 𝔠 := by
  rw [mk_real, UltrafilterCardinalities.stoneCech, max_eq_left (cantor _).le]

/-- The identity embeds βℕ into the factor. -/
theorem beta_contains : ContainsBetaNat (Ultrafilter ℕ) := ⟨_, IsEmbedding.id⟩

end TopologyByExample.HomogeneousSigma
