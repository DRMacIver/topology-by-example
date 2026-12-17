/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Stratifiability of the Markov free topological group

TBE-OP-1567 includes the Tychonoff hypothesis in the definition of freeness.
TBE-OP-0664 assumes it separately. The universal properties agree after moving
the quantifier over the continuous map past the target group's hypotheses.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.FreeGroupStratifiability

/-- Both formulations ask whether the Markov functor preserves stratifiability. -/
public theorem op1567 :
    RecentProgress2.ArhangelskiiFreeGroupStratifiableIsStratifiable ↔
      ArhangelskiiTkachenkoGroups2.StratifiableSpaceFreeGroupStratifiable := by
  constructor
  · intro h X G _ _ _ ι ht hs hf
    obtain ⟨hg, h₂, he, hu⟩ := hf
    refine h X G ι hs ⟨ht, hg, h₂, he, ?_⟩
    intro H _ _ f hH hT
    exact hu H hH hT f
  · intro h X G _ _ _ ι hs hf
    obtain ⟨ht, hg, h₂, he, hu⟩ := hf
    refine h X G ι ht hs ⟨hg, h₂, he, ?_⟩
    intro H _ _ hH hT f
    exact hu H f hH hT

end TopologyByExample.OpenProblems.Solutions.FreeGroupStratifiability
