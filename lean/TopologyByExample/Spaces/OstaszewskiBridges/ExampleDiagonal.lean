/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Diagonal
public import TopologyByExample.Spaces.OstaszewskiBridges.ExamplePaths

/-!
# Equivalence of the two small diagonal questions

The small diagonal of the connected space is equivalent to the
same property of Ostaszewski's original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

theorem diagonal_iff : SmallDiagonal (Space h) ↔ SmallDiagonal (OstaszewskiSpace h) :=
  Bands.diagonal (layout h) (patches h).layout_basis

end Example

end TopologyByExample.HalfLineBridges
