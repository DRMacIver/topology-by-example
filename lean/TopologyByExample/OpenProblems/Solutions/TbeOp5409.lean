/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep29FWitnesses

/-!
# TBE-OP-5409: the real line times the Hilbert cube as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA4x057PathConnectedAndNotFixedPointPropertyAndLocallyComH722DF3`:
there is a completely metrizable separable space that is path connected, not fixed-point property,
locally compact, not countable-dimensional.

The witness is `ℝ × Q`, the product of the real line with the Hilbert cube `Q = [0, 1]^ℕ`. It
is Polish, locally compact, and contractible, hence path connected. It lacks the fixed-point
property (a translation of the first factor has no fixed point), and it is neither
finite-dimensional nor countable-dimensional, since it contains closed copies of the Hilbert cube,
which is not weakly infinite-dimensional. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5409

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5409 holds: the product of the real line with the Hilbert cube is a completely metrizable
separable space that is path connected, not fixed-point property, locally compact, not
countable-dimensional. -/
theorem proved :
    PolishSpacesRowMUA4x057PathConnectedAndNotFixedPointPropertyAndLocallyComH722DF3 :=
  ⟨ℝ × (ℕ → unitInterval), inferInstance,
    inferInstance,
    Sweep29FWitnesses.realHc_not_countableDimensional,
    Sweep29FWitnesses.realHc_not_fixedPointProperty,
    inferInstance,
    Sweep29FWitnesses.realHc_pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5409
