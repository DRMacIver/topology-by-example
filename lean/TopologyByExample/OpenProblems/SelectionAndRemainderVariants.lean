/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Discrete extensions and infinite character

The character in TBE-OP-0951 is bounded below by ℵ₀. This follow-up to
TBE-OP-2958 uses the same convention for discrete extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.SelectionAndRemainderVariants

/-- Bella's Question 3.2 with infinite cardinal invariants [qagt-v36n2-p69-bella, p. 72].
Can every infinite H-Lindelöf space occur as the remainder of a dense discrete subspace
of an H-Lindelöf space of the same size and character? -/
def BellaHLindelofRemainderInfiniteCharacter : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → QagtPartQ2.IsHLindelof X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      QagtPartQ2.IsHLindelof Y ∧ IsEmbedding e ∧ Dense (range e)ᶜ ∧ IsDiscrete (range e)ᶜ ∧
      #Y = #X ∧ max ℵ₀ (topCharacter Y) = max ℵ₀ (topCharacter X)

end TopologyByExample.OpenProblems.SelectionAndRemainderVariants
