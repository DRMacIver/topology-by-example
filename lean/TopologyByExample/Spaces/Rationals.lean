/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.RatLemmas

/-!
# The rational numbers are not weakly locally compact

Mathlib shows that a compact subset of `ℚ` has empty interior
(`Rat.interior_compact_eq_empty`); so no point of `ℚ` has a compact neighbourhood.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

namespace TopologyByExample.Rationals

/-- `ℚ` is not weakly locally compact: a compact neighbourhood of `0` would have nonempty
interior. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace ℚ := fun h ↦ by
  obtain ⟨K, hK, hK0⟩ := h.exists_compact_mem_nhds (0 : ℚ)
  rw [← mem_interior_iff_mem_nhds, Rat.interior_compact_eq_empty hK] at hK0
  exact hK0

end TopologyByExample.Rationals
