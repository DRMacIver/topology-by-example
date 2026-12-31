/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Manifold
public import TopologyByExample.Spaces.Octagon.Euler
public import TopologyByExample.Spaces.Octagon.Rotation
public import TopologyByExample.Spaces.Octagon.TorsionFree
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An aspherical homogeneous six-manifold of Euler characteristic −4

The octagon has trivial first homology and torsion-free integral homology
in all degrees. A half-turn of the cyclic arrangement, accompanied by an
involution of the common surface, gives a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWOctagon.Octagon

theorem compact : CompactSpace Octagon := inferInstance

theorem pathConnected : PathConnectedSpace Octagon := inferInstance

theorem nontrivial : Nontrivial Octagon := by
  obtain ⟨x⟩ := pathConnected.nonempty
  exact ⟨turn x, x, turn_free x⟩

theorem witness :
    CWComplexSpace Octagon ∧ ConnectedSpace Octagon ∧ CompactSpace Octagon ∧
    HomogeneousSpace Octagon ∧ AsphericalSpace Octagon ∧ TrivialFirstHomologySpace Octagon ∧
    TorsionFreeHomologySpace Octagon ∧ ¬ EulerCharacteristicZeroSpace Octagon ∧
    ¬ HomeomorphismFixedPointProperty Octagon :=
  ⟨cw, inferInstance, compact, homogeneous, aspherical, trivial_first, torsionFreeHomology,
    not_eulerCharacteristicZero, not_homeomorphismFixedPointProperty⟩

assert_standard_axioms nontrivial
assert_standard_axioms witness

end TopologyByExample.CWOctagon.Octagon
