/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0508.Vietoris

/-!
# Two hyperspaces of compact subsets

A single parameter specifies whether connectedness is required. This permits a common
proof of the fixed-point property for the two hyperspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0508

/-- Nonempty compact sets, with connectedness imposed when `P` holds. -/
abbrev Family (X : Type) [TopologicalSpace X] (P : Prop) :=
  {A : NonemptyCompacts X // P → IsConnected (A : Set X)}

end TopologyByExample.OpenProblems.Solutions.TbeOp0696
