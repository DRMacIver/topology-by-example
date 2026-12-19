/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Spaces.CWFrameZero

/-!
# TBE-OP-4980: fixed points at Euler characteristic zero

The four-square complex has Euler characteristic eight. Four suspended
complex projective planes, attached at a common point, lower it to zero
while preserving the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open CWFrame FrontierMined

/-- The wedge of five fixed-point complexes answers TBE-OP-4980 affirmatively. -/
public theorem cwEulerFixed :
    CompactConnectedCwComplexesRowMUA2x019EulerCharacteristicZeroAndFixedPoinH99F1BC :=
  ⟨ZeroSpace, inferInstance, zero_compact, zero_connected, zero_cw, zero_euler, zero_fixed⟩

end TopologyByExample.OpenProblems.Resolved
