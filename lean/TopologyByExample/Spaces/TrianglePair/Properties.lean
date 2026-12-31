/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TrianglePair.Homology
public import TopologyByExample.Theorems.AsphericalMaps.Criterion
public import TopologyByExample.Theorems.TriangleGroups.Classification

/-!
# Self-maps of the triangle fibre product four-manifold

The endomorphisms of its fundamental group give just two possibilities
up to homotopy. Nonvanishing of the Euler characteristic makes the
Lefschetz number nonzero in both cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PairedPlanes

open Letters CWComplexes

attribute [local instance] pathConnected compact cw aspherical

/-- The quotient projection is a universal covering with total space
homeomorphic to four-dimensional real space. -/
theorem universal : IsQuotientCoveringMap project Gamma ∧ ContractibleSpace Cover ∧
    Nonempty (Cover ≃ₜ (Fin 4 → ℝ)) := ⟨covering, contractible, ⟨coordinates⟩⟩

/-- Every continuous self-map is homotopic to a constant or to the identity. -/
theorem selfMap (f : C(Space, Space)) :
    f.Nullhomotopic ∨ f.Homotopic (ContinuousMap.id Space) := by
  obtain ⟨x⟩ := nonempty
  exact TrivialOrInner.selfMap trivial_or_inner x (fundamentalGroup x) f

/-- Every continuous self-map has a fixed point. -/
theorem fixedPoint : FixedPointProperty Space := by
  obtain ⟨x⟩ := nonempty
  exact TrivialOrInner.fixedPoint trivial_or_inner x (fundamentalGroup x) not_eulerZero

assert_standard_axioms universal
assert_standard_axioms selfMap
assert_standard_axioms fixedPoint

end TopologyByExample.TriangleGroups.PairedPlanes
