/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Conditions
public import TopologyByExample.Spaces.ReflectedPower.Fixed
public import TopologyByExample.Spaces.ReflectedPower.Torsion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The reflected-base permuted power bundle

On this compact homogeneous aspherical manifold, every homeomorphism
is homotopic to the identity and fixes a point. A retraction onto the
reflected base gives a continuous self-map without fixed points.
First homology vanishes but fifth homology has three-torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open Signature CWComplexes

theorem labels : Letters.Realizes second firstLabel secondLabel ∧
    σ.range = Letters.G ∧ ∀ g : second.D, full g.val = σ g :=
  ⟨realizes, range_label, full_even⟩

theorem base_geometry : IsQuotientCoveringMap project Deck ∧ Group.IsPerfect Deck ∧
    CompactSpace Base ∧ CWComplexSpace Base ∧ Dual.Homology Base ∧ HasEuler Base baseEuler :=
  ⟨base_cover, perfect, base_finite.1, base_finite.2, base_homology, base_euler⟩

theorem retract_motion : (∀ m x, projection (diagonal m x) = x) ∧
    ∃ f : Base ≃ₜ Base, ∀ x, f x ≠ x :=
  ⟨projection_diagonal, reflected_motion⟩

theorem alternating : HasEuler Space totalEuler ∧ 1 < totalEuler := ⟨euler, large⟩

theorem marking : IsCoveringMap markedProjection ∧
    (∀ x : Base, Nonempty (Fin 17 ≃ (markedProjection ⁻¹' {x}))) ∧
    ∃ z : SingularHomology ℤ Marked 1, z ≠ 0 ∧ (3 : ℤ) • z = 0 :=
  ⟨seventeen.1, seventeen.2, markedClass⟩

theorem witness :
    CWComplexSpace Space ∧ ConnectedSpace Space ∧ CompactSpace Space ∧
    HomogeneousSpace Space ∧ AsphericalSpace Space ∧ TrivialFirstHomologySpace Space ∧
    ¬TorsionFreeHomologySpace Space ∧ ¬EulerCharacteristicZeroSpace Space ∧
    ¬FixedPointProperty Space ∧ HomeomorphismFixedPointProperty Space :=
  ⟨cw, connected, compact, homogeneous, aspherical, trivial_first, not_torsionFree,
    not_eulerZero, not_fpp, homeomorphism_fixed⟩

assert_standard_axioms labels
assert_standard_axioms base_geometry
assert_standard_axioms retract_motion
assert_standard_axioms alternating
assert_standard_axioms marking
assert_standard_axioms witness

end TopologyByExample.TriangleGroups.Reflected
