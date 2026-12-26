/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.PseudonormalLimitPoints
import Mathlib.Tactic.TypeStar

/-!
# Feeble compactness, pseudonormality and extremal disconnectedness

Local finiteness of families of open sets links pseudocompactness
to feeble compactness and feeble compactness to limit point compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FeeblyCompactSpace

variable {X : Type*} [TopologicalSpace X]

/-- Extremally disconnected pseudocompact spaces are feebly compact. -/
theorem of_extremallyDisconnected [ExtremallyDisconnected X] [PseudocompactSpace X] :
    FeeblyCompactSpace X :=
  iff_locallyFinite.mpr fun _ ↦ finite_nonempty_locallyFinite_open_of_extremallyDisconnected

/-- Pseudonormal feebly compact spaces are limit point compact. -/
theorem limitPointCompact [PseudonormalSpace X] (h : FeeblyCompactSpace X) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  PseudonormalSpace.limitPointCompact_of_finite_locallyFinite (iff_locallyFinite.mp h)

end TopologyByExample.FeeblyCompactSpace
