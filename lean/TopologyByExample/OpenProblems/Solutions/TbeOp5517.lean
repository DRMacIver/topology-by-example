/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep29FWitnesses

/-!
# TBE-OP-5517: disjoint cubes plus a Cantor set as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA6x167NotLocallyConnectedAndNotCompactAndLocallyCompactAH504CC8`:
there is a completely metrizable separable space that is not locally connected, not compact, locally
compact, not has an isolated point, not finite-dimensional, weakly infinite-dimensional.

The witness is the topological sum of `DisjointCubes`, the disjoint union of the cubes
`[0, 1]^n` (`n ≥ 1`), with the Cantor set. It is Polish and locally compact, not compact, has no
isolated point, is not locally connected (the Cantor set is not), is countable-dimensional and
hence weakly infinite-dimensional, and is not finite-dimensional (it contains closed copies of every
cube). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5517

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5517 holds: the sum of the disjoint union of the cubes `[0, 1]^n` with the Cantor set is
a completely metrizable separable space that is not locally connected, not compact, locally compact,
not has an isolated point, not finite-dimensional, weakly infinite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA6x167NotLocallyConnectedAndNotCompactAndLocallyCompactAH504CC8 :=
  ⟨DisjointCubes ⊕ (ℕ → Bool), inferInstance,
    Sweep29FWitnesses.cubesCantor_not_compact,
    Sweep29FWitnesses.cubesCantor_completelyMetrizable,
    Sweep29FWitnesses.cubesCantor_not_finiteDimensional,
    Sweep29FWitnesses.cubesCantor_not_hasIsolatedPoint,
    Sweep29FWitnesses.cubesCantor_locallyCompact,
    Sweep29FWitnesses.cubesCantor_not_locallyConnected,
    inferInstance,
    Sweep29FWitnesses.cubesCantor_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5517
