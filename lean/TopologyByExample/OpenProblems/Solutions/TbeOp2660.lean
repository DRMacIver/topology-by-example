/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.Solutions.LSigmaGroup.Group

/-!
# Topological groups of class `LΣ(≤ n)` have a countable network

Every Hausdorff topological group that is an `LΣ(≤ n)`-space for some `n : ℕ` has a countable
network. Such a group is completely regular; it has a point that is a `G_δ` set (proved by
induction on `n`), hence `{1}` is a `G_δ` set; it is Lindelöf; and countably many translates of
small neighbourhoods of `1` separate its points, which together with the upper semicontinuous
map gives a countable network.

Source of the question: O. Okunev, `LΣ(κ)`-spaces, in Open Problems in Topology II (E. Pearl,
ed.), Elsevier 2007, Chapter 6, Problem 4, p. 48. The positive answer is Corollary 7 of
O. Okunev and A. Hernández Rendón, On `LΣ(n)`-spaces: `G_δ`-points and tightness, Topology Appl.
157 (2010) 1491–1494. Their proof finds a `G_δ` point through a decomposition of an `LΣ(≤ n)`-space
into `n` pieces of countable pseudocharacter (their Theorem 3, by induction on `n` using the
intersections of pairs of values). A topological group with a `G_δ` point is submetrizable; being
Lindelöf, it then admits a continuous bijection onto a second-countable space, and a theorem of
Arhangel'skii on Lindelöf `Σ`-spaces gives the countable network.

The proof here is different: the `G_δ` point comes from an induction on the sizes of the traces
of the values on closed `G_δ` sets, using countably many separating continuous functions, and the
countable network comes directly from a countable family of translates that separates points. This
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2660

/-- Every Hausdorff topological group of class `LΣ(≤ n)` for some `n : ℕ` has a countable
network. -/
theorem proved : LSigmaFiniteGroupCountableNetwork := by
  intro G _ _ _ _ ⟨n, hn⟩
  exact TopologyByExample.OpenProblems.Solutions.LSigmaGroup.exists_countable_network_of_group hn

end TopologyByExample.OpenProblems.Solutions.TbeOp2660
