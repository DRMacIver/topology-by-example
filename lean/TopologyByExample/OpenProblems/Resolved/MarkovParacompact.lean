/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Two formulations of paracompactness for Markov free groups

The perfect map in the definition of a paracompact p-space is already surjective.
The same hypothesis supplies complete regularity and Hausdorff separation in the
formulation of the universal property that asks for them explicitly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions

open ArhangelskiiTkachenkoGroups2 RecentProgress2

/-- Problems 2424 and 1524 ask the same question about the Markov free group. -/
public theorem op2424_iff_op1524 :
    ArhangelskiiFreeGroupParacompactPSpaceParacompact ↔ ParacompactPSpaceFreeGroupParacompact := by
  constructor
  · rintro h X G _ _ _ ι ⟨ht, M, t, f, hm, hp⟩ ⟨hg, h₂, he, hu⟩
    exact h X G ι ⟨ht, M, t, f, hm, hp, hp.2.2.1⟩
      ⟨ht, hg, h₂, he, fun H _ _ g hH hH₂ ↦ hu H hH hH₂ g⟩
  · rintro h X G _ _ _ ι ⟨ht, M, t, f, hm, hp, -⟩ ⟨-, hg, h₂, he, hu⟩
    exact h X G ι ⟨ht, M, t, f, hm, hp⟩
      ⟨hg, h₂, he, fun H _ _ hH hH₂ g ↦ hu H g hH hH₂⟩

end TopologyByExample.OpenProblems.Solutions
