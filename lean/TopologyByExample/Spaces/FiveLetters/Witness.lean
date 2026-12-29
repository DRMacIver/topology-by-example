/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Geometry
public import TopologyByExample.Spaces.FiveLetters.Rotation
public import TopologyByExample.Spaces.FiveLetters.First
public import TopologyByExample.Spaces.FiveLetters.Detector
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The five-letter surface bundle

This compact aspherical twenty-six-dimensional manifold has zero
first homology and nonzero two-torsion in second homology. Its
Euler characteristic is −4096, and it admits a free involution.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.FiveLetters

theorem nontrivial : Nontrivial Space := ⟨turn point, point, turn_free point⟩

theorem witness :
    CWComplexSpace Space ∧ ConnectedSpace Space ∧ CompactSpace Space ∧
    HomogeneousSpace Space ∧ AsphericalSpace Space ∧ TrivialFirstHomologySpace Space ∧
    ¬TorsionFreeHomologySpace Space ∧ ¬EulerCharacteristicZeroSpace Space ∧
    ¬HomeomorphismFixedPointProperty Space := by
  have := path_connected
  exact ⟨cw, inferInstance, compact, homogeneous, aspherical, trivial_first, not_torsionFree,
    not_eulerCharacteristicZero, not_homeomorphismFixedPointProperty⟩

assert_standard_axioms nontrivial
assert_standard_axioms second_torsion
assert_standard_axioms witness

end TopologyByExample.FiveLetters
