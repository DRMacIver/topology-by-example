/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Baire.BaireMeasurable
import TopologyByExample.Theorems.Consolidated.OcaTrivial

/-!
# Residual sections for the finite hierarchy

Apply the horizontal section form of Kuratowski–Ulam from Lucas Wiman's
formalization of the open coloring axiom argument.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Miller

/-- A generic section of a residual binary predicate is residual. -/
public theorem sections {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology X] {P : X → Y → Prop}
    (h : ∀ᵇ p : X × Y, P p.1 p.2) : ∀ᵇ y : Y, ∀ᵇ x : X, P x y :=
  Solutions.OcaTrivial.residual_sections_of_mem_residual' (Q := {p | P p.1 p.2}) h

end TopologyByExample.OpenProblems.Resolved.Miller
