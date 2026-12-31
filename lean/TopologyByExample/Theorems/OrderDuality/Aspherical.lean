/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Filling
public import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Asphericity from local duality in dimension three

Work on a simply connected cover. One end and local integration of cycles
on vertex stars give vanishing of second homology. The top homology
vanishes because a top cycle would have constant oriented coefficients on
infinitely many tetrahedra. The height bound handles the remaining degrees
above three. The acyclic form of Hurewicz finishes the argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology
open TopologyByExample.FiniteT0.Lefschetz (Chain)

namespace TopologyByExample.FinitePoset.Dual

open OrderHomologyR

universe u

variable {P : Type u} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
  [T0Space P] [SimplyConnectedSpace P] {G : Type*} [Group G] [Infinite G]

/-- Local hypotheses on the three-dimensional order complex of a cover.
The local integration condition is only needed for two-cycles. -/
structure ThreeCover (P : Type u) [PartialOrder P] [TopologicalSpace P] (G : Type*) [Group G] where
  /-- Every point has a finite open neighbourhood. -/
  small : ∀ x : P, ∃ V : Set P, IsOpen V ∧ x ∈ V ∧ V.Finite
  /-- No strictly increasing chain has five vertices. -/
  height : FiniteT0.NoSpecializationChain P 4
  /-- Tetrahedra and their shared triangles. -/
  facets : Chambers P (Chain P 4) (Chain P 3)
  /-- Dual graph connectivity about vertices and edges. -/
  links : facets.Links
  /-- Oriented incidence formula for the order boundary. -/
  orient : facets.Orientation (boundary ℤ P 3)
  /-- The action on tetrahedra. -/
  deck : facets.Deck G
  /-- Every two-cycle integrates in each vertex star. -/
  localExact : ∀ z : ChainSpace ℤ P 3, boundary ℤ P 2 z = 0 →
    ∀ x, ∃ p, facets.LocalPrimitive (fun r ↦ orient.weight r * z r) x p

theorem ThreeCover.acyclic (D : ThreeCover P G)
    (ends : ∀ u : G → ℤ, (∀ h, {g | u g ≠ u (g * h)}.Finite) → ∃ k, {g | u g ≠ k}.Finite) :
    AcyclicSpace P where
  pathConnected := inferInstance
  vanish n hn := by
    by_cases hi : 4 ≤ n
    · exact FiniteT0.singularHomology_subsingleton_of_finite_nhds D.small ℤ D.height hi
    interval_cases n
    · exact (simplyConnected_trivialFirstHomology (X := P)).out
    · apply subsingleton_of_locally_finite ℤ D.small 1
      intro z hz
      exact D.facets.fill D.links D.orient D.deck ends z (D.localExact z hz)
    · apply subsingleton_of_locally_finite ℤ D.small 2
      intro b hb
      rw [D.facets.top D.links D.orient D.deck b hb]
      exact zero_mem _

/-- A space admitting such a simply connected cover is aspherical. -/
theorem ThreeCover.aspherical {X : Type u} [TopologicalSpace X] {π : P → X}
    (D : ThreeCover P G) (hπ : IsCoveringMap π) (surj : Function.Surjective π)
    (ends : ∀ u : G → ℤ, (∀ h, {g | u g ≠ u (g * h)}.Finite) → ∃ k, {g | u g ≠ k}.Finite) :
    AsphericalSpace X where
  out x n hn := by
    obtain ⟨p, rfl⟩ := surj x
    have := (hurewiczAcyclic P (D.acyclic ends) inferInstance).out p n hn
    exact (CWComplexes.coveringHomotopyGroupEquiv hπ p hn).symm.injective.subsingleton

assert_standard_axioms ThreeCover.aspherical

end TopologyByExample.FinitePoset.Dual
