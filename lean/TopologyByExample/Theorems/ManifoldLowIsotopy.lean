/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldHighIsotopy
public import TopologyByExample.Theorems.ManifoldLowHomology
import TopologyByExample.Theorems.CwManifoldAcyclic
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.SingularHomologyHurewicz
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A dimension bound from homeomorphism fixed points

A compact connected manifold with a CW structure, Euler characteristic zero,
trivial integral first homology and the homeomorphism fixed-point property
must have dimension three. Its integral homology is torsion-free.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

open FixedPointIndex LocalModels Fundamental

variable {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
  [PreconnectedSpace X] [hχ : EulerCharacteristicZeroSpace X]
  [hf : HomeomorphismFixedPointProperty X] [TrivialFirstHomologySpace X]

/-- A closed connected CW manifold with zero Euler characteristic, trivial
first homology and no fixed-point-free homeomorphism is three-dimensional. -/
theorem dimension_three_of_homeomorphismFixedPointProperty {d : ℕ}
    (h : ∀ x : X, At x (Fin d → ℝ)) : d = 3 := by
  obtain ⟨x, -⟩ := hf.out (.refl X)
  have : ConnectedSpace X := ⟨⟨x⟩⟩
  have : T2Space X := CWComplexSpace.t2
  have : MetrizableSpace X := cw_compact_metrizable
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  match d with
  | 0 =>
    have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun y ↦ by
      obtain ⟨e, he⟩ := (show At y (Fin 0 → ℝ) from h y)
      have heq : e.source = {y} := Subset.antisymm
        (fun _ hy ↦ e.injOn hy he (Subsingleton.elim _ _)) (singleton_subset_iff.mpr he)
      exact heq ▸ e.open_source
    have : Subsingleton X := subsingleton_of_preconnected_totallyDisconnected
    have : ContractibleSpace X := nonempty_subsingleton_contractible
    have : RationallyAcyclicSpace X := contractible_rationallyAcyclic
    exact (rationallyAcyclic_not_eulerCharacteristicZero hχ).elim
  | 1 =>
    let := metrizableSpaceMetric X
    exact ((not_nontrivial_iff_subsingleton.mpr TrivialFirstHomologySpace.out)
      (curve_top ℤ h)).elim
  | 2 =>
    have he : (2 : ℤ) = 0 := (euler_two h).zero_iff.mp hχ
    omega
  | 3 => rfl
  | n+4 => exact (not_homeomorphismFixedPointProperty_of_four (by omega) h hχ hf).elim

/-- Trivial first homology forces torsion-free integral homology in the
homogeneous case with zero Euler characteristic and homeomorphism fixed points. -/
theorem cw_homogeneous_hfpp_eulerZero_trivialFirstHomology_torsionFree
    [HomogeneousSpace X] : TorsionFreeHomologySpace X := by
  obtain ⟨d, h⟩ := (cw_compact_homogeneous_manifold (X := X)).1.out
  obtain rfl := dimension_three_of_homeomorphismFixedPointProperty h
  obtain ⟨x, -⟩ := hf.out (.refl X)
  have : ConnectedSpace X := ⟨⟨x⟩⟩
  have : T2Space X := CWComplexSpace.t2
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  exact low_torsionFree (n := 2) (by decide) le_rfl h

assert_standard_axioms dimension_three_of_homeomorphismFixedPointProperty
assert_standard_axioms cw_homogeneous_hfpp_eulerZero_trivialFirstHomology_torsionFree

end TopologyByExample.CWComplexes
