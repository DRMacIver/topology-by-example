/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval

/-!
# Ordered configurations of two points of the Hilbert cube

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.HilbertPairs

/-- The Hilbert cube. -/
abbrev Cube := ℕ → unitInterval

/-- Two distinct points of the Hilbert cube, in order. -/
abbrev Total := {p : Cube × Cube // p.1 ≠ p.2}

end TopologyByExample.HilbertPairs
