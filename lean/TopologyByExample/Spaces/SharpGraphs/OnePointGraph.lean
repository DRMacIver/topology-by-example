/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.PrimePieces
public import TopologyByExample.Theorems.HomeomorphismPieces.OnePointHomeomorphisms
import TopologyByExample.Spaces.SharpGraphs.SharpAlgebra

/-!
# The one-point compactification of a uniquely homogeneous graph

We consider the uniquely homogeneous graph over the field with two elements with infinite rows and
without reflected coordinates. Its homeomorphism group is Boolean, and there are homeomorphisms
`s i` and `t i` of order two that converge to the identity, while `s i (t i o)` does not converge
to `o` for some point `o`. So the results on one-point compactifications apply. The one-point
compactification is a compact connected T₁ space, the homeomorphisms of the graph extend uniquely
to it, and they fix the point at infinity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.SharpGraphs

open OnePointHomeomorphisms

/-- The uniquely homogeneous graph over the field with two elements with infinite rows. -/
abbrev BooleanGraph : Type := QuadraticGraph F₂ Unit ℕ Empty

/-- The one-point compactification of the uniquely homogeneous graph over the field with two
elements with infinite rows. -/
abbrev OnePointGraph : Type := OnePoint BooleanGraph

namespace BooleanGraph

instance homogeneousSpace : HomogeneousSpace BooleanGraph :=
  ⟨fun x y ↦ ((QuadraticGraph.uniquelyHomogeneous F₂ Unit ℕ Empty).out x y).exists⟩

instance noncompactSpace : NoncompactSpace BooleanGraph :=
  not_compactSpace_iff.1 (QuadraticGraph.not_compactSpace F₂ Unit ℕ Empty)

/-- Composition of homeomorphisms is not continuous at the identity. -/
theorem discontinuous : Discontinuous BooleanGraph := by
  let p : Nat.Primes := ⟨2, Nat.prime_two⟩
  have hsymm (f : PrimeGraph p ℕ ≃ₜ PrimeGraph p ℕ) : f.symm = f := by
    refine Homeomorph.ext fun x ↦ f.symm_apply_eq.2 ?_
    exact (congrFun (PrimeGraph.exponent p ℕ f) x).symm
  obtain ⟨ι, l, s, t, o, -, -, hs, ht, hst⟩ := PrimeGraph.exists_discontinuous p
  exact ⟨ι, l, s, t, o, hs, hs.congr fun i ↦ by rw [hsymm], ht, ht.congr fun i ↦ by rw [hsymm],
    hst⟩

end BooleanGraph

namespace OnePointGraph

open BooleanGraph

/-- Distinct points have neighbourhoods that do not contain the other point. -/
theorem t1Space : T1Space OnePointGraph := inferInstance

/-- The space is compact. -/
theorem compactSpace : CompactSpace OnePointGraph := inferInstance

/-- The space is connected. -/
theorem preconnectedSpace : PreconnectedSpace OnePointGraph := inferInstance

/-- The graph is not locally compact. Every homeomorphism of the one-point compactification fixes
the point at infinity and restricts to a homeomorphism of the graph, and every homeomorphism of the
graph extends to one that fixes the point at infinity. -/
theorem homeomorphisms : ¬LocallyCompactSpace BooleanGraph ∧
    (∀ f : OnePointGraph ≃ₜ OnePointGraph, f ∞ = ∞ ∧
      ∃ g : BooleanGraph ≃ₜ BooleanGraph, ∀ x : BooleanGraph, f x = g x) ∧
    ∀ g : BooleanGraph ≃ₜ BooleanGraph, ∃ f : OnePointGraph ≃ₜ OnePointGraph, f ∞ = ∞ ∧
      ∀ x : BooleanGraph, f x = g x :=
  ⟨discontinuous.not_locallyCompact,
    fun f ↦ ⟨fixes_infty discontinuous f, exists_eq_congr discontinuous f⟩,
    fun g ↦ ⟨g.onePointCongr, rfl, fun _ ↦ rfl⟩⟩

/-- The homeomorphism group is abelian. -/
theorem abelian : AbelianHomeomorphismGroup OnePointGraph :=
  OnePointHomeomorphisms.abelian discontinuous (QuadraticGraph.abelian _ _ _ _)

/-- The homeomorphism group is periodic. -/
theorem torsion : TorsionHomeomorphismGroup OnePointGraph :=
  OnePointHomeomorphisms.torsion discontinuous
    (QuadraticGraph.torsion _ _ _ ⟨2, two_pos, F₂.two_eq_zero⟩)

/-- The homeomorphism group is uncountable. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup OnePointGraph :=
  not_countable (QuadraticGraph.not_countableHomeo _ _ _ _)

/-- Every homeomorphism fixes the point at infinity. -/
theorem fixedPoint : HomeomorphismFixedPointProperty OnePointGraph :=
  OnePointHomeomorphisms.fixedPoint discontinuous

/-- There are two orbits. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace OnePointGraph :=
  OnePointHomeomorphisms.finitelyManyOrbits

/-- The space is not homogeneous. -/
theorem not_homogeneous : ¬HomogeneousSpace OnePointGraph :=
  OnePointHomeomorphisms.not_homogeneous discontinuous

/-- The orbits are not open. -/
theorem not_openOrbits : ¬OpenOrbitsSpace OnePointGraph :=
  OnePointHomeomorphisms.not_openOrbits discontinuous

/-- The space is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace OnePointGraph :=
  OnePointHomeomorphisms.not_cdh discontinuous
    (not_cdh_of_uniquelyHomogeneous inferInstance inferInstance)

/-- The homeomorphism group is not a topological group in the compact-open topology. -/
theorem not_compactOpen : ¬CompactOpenHomeoGroup OnePointGraph :=
  OnePointHomeomorphisms.not_compactOpen discontinuous

end OnePointGraph

end TopologyByExample.SharpGraphs
