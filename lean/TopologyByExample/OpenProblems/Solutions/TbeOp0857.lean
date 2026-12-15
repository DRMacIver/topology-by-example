/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Spaces.PsiSpaceFrechetGroup

/-!
# A first-countable Tychonoff space with no embedding into a Fréchet-Urysohn group

The Mrówka-Isbell space `Ψ(𝒜)` of an infinite maximal almost-disjoint family `𝒜` on `ℕ` is
first countable and Tychonoff, and has no topological embedding into a Hausdorff
Fréchet-Urysohn topological group (`MADPsiSpace.not_isEmbedding_frechetUrysohnGroup`). This
refutes the general case of Open Problem 4.7.1 of Arhangel'skii and Tkachenko, *Topological
Groups and Related Structures* (2008), as the catalogue states it (TBE-OP-0857). The compact case
of that problem is not addressed.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0857

/-- **TBE-OP-0857**: not every first-countable Tychonoff space embeds in a Hausdorff
Fréchet-Urysohn topological group. The Mrówka-Isbell space of an infinite maximal
almost-disjoint family is a counterexample. -/
theorem not_at471FirstCountableTychonoffEmbedsInFrechetGroup :
    ¬ ArhangelskiiTkachenkoGroups1.At471FirstCountableTychonoffEmbedsInFrechetGroup := by
  intro h
  obtain ⟨G, _, _, e, _, _, _, he⟩ := h MADPsiSpace inferInstance inferInstance
  exact MADPsiSpace.not_isEmbedding_frechetUrysohnGroup e he

end TopologyByExample.OpenProblems.Solutions.TbeOp0857
