/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Extremal disconnectedness and the one-point compactification

A space is an open subspace of its one-point compactification, and extremal disconnectedness
passes to open subspaces, so if `OnePoint X` is extremally disconnected, so is `X`.

## Main results

* `TopologyByExample.extremallyDisconnected_of_onePoint`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If the one-point compactification of `X` is extremally disconnected, so is `X`, an open
subspace of it. -/
theorem extremallyDisconnected_of_onePoint [ExtremallyDisconnected (OnePoint X)] :
    ExtremallyDisconnected X :=
  ExtremallyDisconnected.of_isOpenEmbedding OnePoint.isOpenEmbedding_coe

end TopologyByExample
