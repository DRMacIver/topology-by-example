/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.TypeStar

/-!
# Group-valued developments along paths

Each chart assigns a label to each point. Development along a path
accumulates the changes of label over subintervals in single charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.FreeCharts

/-- A development follows the prescribed increments on every subinterval
whose image lies in a chart. The initial value may be arbitrary. -/
@[expose] def Develops {X G ι : Type*} [Group G] (U : ι → Set X) (k : ι → X → G)
    (p : I → X) (D : I → G) : Prop :=
  ∀ (i : ι) (a b : I), a ≤ b → (∀ t ∈ Icc a b, p t ∈ U i) →
    D b = (k i (p b))⁻¹ * k i (p a) * D a

end TopologyByExample.FreeCharts
