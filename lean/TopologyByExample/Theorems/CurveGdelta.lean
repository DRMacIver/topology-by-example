/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LightDimensionGdelta
public import TopologyByExample.Theorems.FiniteDimensionLight
public import TopologyByExample.Theorems.CurveTestsPower
import all TopologyByExample.Theorems.DispersionLightHomology
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.TinyBundle020

/-!
# Algebraic topology in dimension one with Gδ points

Maps from compact metrizable spaces admit exact monotone–light factorisations
through compact metrizable spaces of dimension at most one. The compact
curve test gives the conclusions for homotopy and singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace Function

namespace TopologyByExample.CurveGdelta

open MonotoneLight

universe u

variable {X : Type*} [TopologicalSpace X] [DimAtMostOneSpace X]
  (hg : ∀ x : X, IsGδ ({x} : Set X))

include hg

/-- A map from a compact metrizable space factors through a compact
metrizable space of dimension at most one, with the second map light. -/
theorem factor {A : Type u} [TopologicalSpace A] [CompactSpace A] [T2Space A]
    [SecondCountableTopology A] (f : C(A, X)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : CompactSpace Y) (_ : T2Space Y)
      (_ : SecondCountableTopology Y) (_ : DimAtMostOneSpace Y) (p : C(A, Y)) (q : C(Y, X)),
      Surjective p ∧ HasConnectedFibers p ∧ (∀ x, IsTotallyDisconnected (q ⁻¹' {x})) ∧
      q.comp p = f := by
  have := t1Space_of_gdeltaPoints hg
  have : FiniteDimensionalSpace X := ⟨1, DimAtMostOneSpace.out⟩
  obtain ⟨Y, t, hk, ht, p, q, hp, hc, hl, he⟩ := factorization_of_dimension f
  have hs : SecondCountableTopology Y := secondCountable_of_compact_surjection p.continuous hp
  exact ⟨Y, t, hk, ht, hs, dimAtMostOne_of_light_gdelta q hl hg, p, q, hp, hc, hl, he⟩

/-- Passing the compact curve test. -/
theorem factors : CurveTests.Factors CurveTests.Curve X := by
  intro A _ _ _ _ _ f
  obtain ⟨Y, t, _, ht, _, hd, p, q, _, _, _, rfl⟩ := factor hg f
  exact ⟨Y, t, ⟨ht, hd⟩, p, q, .refl _⟩

/-- All homotopy groups in degree at least two vanish. -/
theorem aspherical : AsphericalSpace X :=
  (CurveTests.conclusion (factors hg)).1

/-- The fundamental group at every basepoint is torsion-free. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace X :=
  (CurveTests.conclusion (factors hg)).2.1

/-- All integral homology groups are torsion-free and all vanish above degree one. -/
theorem homology : CurveHomology.Conclusion X :=
  (CurveTests.conclusion (factors hg)).2.2

/-- No integral homology group has nonzero torsion. -/
theorem homology_torsionFree : TorsionFreeHomologySpace X :=
  (homology hg).1

/-- Finite generation of the fundamental group in the path-preconnected case
implies finite generation of total homology. -/
theorem homology_fg [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X] :
    FinitelyGeneratedHomologySpace X :=
  CurveRank.fg_homology_of_higher (homology hg).2

/-- For a nonempty path-connected space it suffices to test acyclicity in degree one. -/
theorem acyclic [PathPreconnectedSpace X] [TrivialFirstHomologySpace X]
    (hne : ¬ IsEmpty X) : AcyclicSpace X :=
  acyclic_of_conclusion hne (homology hg)

end TopologyByExample.CurveGdelta
