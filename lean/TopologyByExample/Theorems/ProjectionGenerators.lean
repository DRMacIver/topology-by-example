/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fin.Basic

/-!
# Specifying changes in the 32-property construction

The property labels in the construction table start at one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.IndependentProjection.Generators

/-- Interpret a list of one-based labels as its set of coordinates. -/
def changes (t : List ℕ) (i : Fin 32) : Prop := i.val + 1 ∈ t

end TopologyByExample.IndependentProjection.Generators
