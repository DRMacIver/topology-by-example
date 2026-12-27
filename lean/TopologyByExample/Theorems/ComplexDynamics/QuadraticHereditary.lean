/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDendrites
public import TopologyByExample.Theorems.PlaneTopology.HereditaryFrontiers
import TopologyByExample.Theorems.SuslinianFamilies
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia

/-!
# Hereditary properties of quadratic Julia sets

A connected quadratic Julia set is locally connected if and only
if it is finitely Suslinian. Outside the connectedness locus finite
Suslinianity holds vacuously. This gives tests for arbitrary connected
subsets as well as a decomposition theorem for compact ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {c : ℂ}

/-- A locally connected quadratic Julia set is finitely Suslinian. -/
theorem isFinitelySuslinian_juliaSet [LocallyConnectedSpace (juliaSet c)] :
    IsFinitelySuslinian (juliaSet c) := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  exact isFinitelySuslinian_frontier (isCompact_filledJuliaSet c)
    isConnected_filledJuliaSet_of_locallyConnectedSpace.isPreconnected
    (isConnected_compl_filledJuliaSet c).isPreconnected

/-- Finite Suslinianity for Julia sets, including those outside the
connectedness locus. -/
theorem isFinitelySuslinian_juliaSet_iff (c : ℂ) :
    IsFinitelySuslinian (juliaSet c) ↔ c ∉ mandelbrotSet ∨ LocallyConnectedSpace (juliaSet c) := by
  constructor
  · intro h
    exact or_iff_not_imp_left.mpr fun hn ↦ h.locallyConnectedSpace (isCompact_juliaSet c)
      (isConnected_juliaSet_of_mem (not_not.mp hn)).isPreconnected
  rintro (hc | hc)
  · rw [juliaSet_eq_filledJuliaSet_of_notMem hc]
    intro r hr 𝒜 _ ha
    apply finite_empty.subset
    intro K hk
    obtain ⟨hs, -, hp, hd⟩ := ha K hk
    have hh := isTotallyDisconnected_filledJuliaSet_of_notMem hc K hs hp.isPreconnected
    rw [diam_subsingleton hh] at hd
    exact (hr.not_ge hd).elim
  exact isFinitelySuslinian_juliaSet

/-- Every connected part of a locally connected Julia set is locally connected. -/
theorem hereditarilyLocallyConnected_juliaSet [LocallyConnectedSpace (juliaSet c)]
    (A : Set (juliaSet c)) (hc : IsConnected A) : LocallyConnectedSpace A :=
  isFinitelySuslinian_juliaSet.hereditarilyLocallyConnected (isCompact_juliaSet c)
    A hc.isPreconnected

/-- The hereditary local connectedness test also works for disconnected
quadratic Julia sets. -/
theorem hereditarilyLocallyConnected_juliaSet_iff (c : ℂ) :
    (∀ A ⊆ juliaSet c, IsPreconnected A → LocallyConnectedSpace A) ↔
      c ∉ mandelbrotSet ∨ LocallyConnectedSpace (juliaSet c) := by
  refine ⟨fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ h _ Subset.rfl
    (isConnected_juliaSet_of_mem (not_not.mp hn)).isPreconnected, ?_⟩
  exact fun h _ ha hp ↦ ((isFinitelySuslinian_juliaSet_iff c).mpr h).locallyConnectedSpace_of_subset
    (isCompact_juliaSet c) ha hp

/-- A locally connected quadratic Julia set has no nondegenerate
indecomposable subcontinuum. -/
theorem hereditarilyDecomposableSpace_juliaSet [LocallyConnectedSpace (juliaSet c)] :
    HereditarilyDecomposableSpace (juliaSet c) :=
  isFinitelySuslinian_juliaSet.hereditarilyDecomposableSpace

/-- Every disjoint collection of nondegenerate subcontinua is countable. -/
theorem countable_subcontinua_juliaSet [LocallyConnectedSpace (juliaSet c)]
    (𝒜 : Set (Set (juliaSet c))) (ha : ∀ A ∈ 𝒜, IsCompact A ∧ IsConnected A ∧ A.Nontrivial)
    (hd : 𝒜.PairwiseDisjoint id) : 𝒜.Countable :=
  isFinitelySuslinian_juliaSet.countable_subcontinua 𝒜 ha hd

end TopologyByExample
