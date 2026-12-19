/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionEuler
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.CWWildAttach
import TopologyByExample.Theorems.SparseTwin031

/-!
# Compact complexes with infinitely many orbits and a common fixed point

Taking the product with a square removes all cut points, even when the
initial space is a singleton. Attaching the oscillating cylinder at a
vertex then gives a fixed point for all homeomorphisms and infinitely many
orbits without changing the homotopy type.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds

/-- A homotopy equivalence preserves the Euler characteristic with its value. -/
theorem HasEuler.of_homotopyEquiv {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {z : ℤ} (h : HasEuler X z) (e : ContinuousMap.HomotopyEquiv Y X) : HasEuler Y z := by
  obtain ⟨N, hv, hf, hs⟩ := h
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hv n hn
    exact (homotopyEquivSingularHomologyEquiv ℚ e n).toEquiv.subsingleton
  · have := hf n
    exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ e n).symm
  · rw [← hs]
    apply Finset.sum_congr rfl
    intro n _
    rw [(homotopyEquivSingularHomologyEquiv ℚ e n).finrank_eq]

/-- Preserve the Euler characteristic, simple connectivity and torsion-free
homology while imposing the two required homeomorphism properties. -/
theorem attached {X : Type} [TopologicalSpace X] [h : CWComplexSpace X] [CompactSpace X]
    [SimplyConnectedSpace X] [TorsionFreeHomologySpace X] {z : ℤ} (he : HasEuler X z) :
    ∃ (M : Type) (_ : TopologicalSpace M), CWComplexSpace M ∧ CompactSpace M ∧
      SimplyConnectedSpace M ∧ TorsionFreeHomologySpace M ∧ HasEuler M z ∧
      (¬ FinitelyManyOrbitsSpace M) ∧ HomeomorphismFixedPointProperty M := by
  have := h.t2
  have := unitInterval_cwComplexSpace
  have := PolishSpaces.unitInterval_contractible
  have : CWComplexSpace (X × I) := prod_cwComplex_of_locallyCompact_left
  have : CWComplexSpace ((X × I) × I) := prod_cwComplex_of_locallyCompact_left
  let x := GraphStick.point ((X × I) × I)
  let e : ContinuousMap.HomotopyEquiv (Wild.Attach x) X :=
    ((Wild.attachEquiv x).trans prodHomotopyEquivOfContractibleRight).trans
      prodHomotopyEquivOfContractibleRight
  have hp (p : (X × I) × I) : IsPreconnected ({p}ᶜ : Set ((X × I) × I)) :=
    prod_compl_singleton_isPreconnected p.1 p.2
  exact ⟨Wild.Attach x, inferInstance, Wild.attach_cw, Wild.attach_compact,
    e.simplyConnectedSpace_iff.mpr inferInstance,
    (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr inferInstance,
    he.of_homotopyEquiv e, Wild.attach_infinite hp, Wild.attach_hfpp hp⟩

end TopologyByExample.IndependentProjection
