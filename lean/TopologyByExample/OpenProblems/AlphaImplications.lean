/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties

/-!
# Universal implications at the top of the α hierarchy

The disjointness requirement in α₁.₅ is part of the question. The
implications from α₂ to α₁ and to α₁.₅ are equivalent over all spaces,
so there is one statement for that pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.AlphaImplications

/-- Does α₁.₅ imply α₁ on all spaces? -/
def halfOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Alpha.Space .half X → Alpha.Space .one X

/-- Does α₂ imply α₁ on all spaces? -/
def twoOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Alpha.Space .two X → Alpha.Space .one X

end TopologyByExample.OpenProblems.AlphaImplications
