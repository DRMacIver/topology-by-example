/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.Constructibility
public import TopologyByExample.Theorems.CantorColouring.Constructible
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions

/-!
# The negative directions of Weiss's Cantor partition questions C1 and C2

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.WeissCantor

open Set Forcing TopologicalSpace CardinalInvariantsAndPartitions

/-- Under constructibility every regular T₁ space fails the arrow. -/
theorem op0520 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ¬WeissPartitionArrowRegularCantorSet := by
  rintro ⟨X, t, hr, ht, ha⟩
  exact (CantorColouring.of_constructible (X := X) hL).not_arrow ha

/-- Under constructibility every metrizable space fails the arrow. -/
theorem op0727 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ¬WeissPartitionArrowMetrizableCantorSet := by
  rintro ⟨X, t, hm, ha⟩
  exact (CantorColouring.of_constructible (X := X) hL).not_arrow ha

end TopologyByExample.OpenProblems.Solutions.WeissCantor
