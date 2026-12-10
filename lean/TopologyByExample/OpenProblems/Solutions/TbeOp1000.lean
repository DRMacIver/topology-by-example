/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1000.QNtoAlpha
public import TopologyByExample.OpenProblems.Solutions.TbeOp1000.AlphaToQN

/-!
# TBE-OP-1000: `X` is a `QN`-space if and only if `C_p(X)` is an `α₁`-space

We prove `RecentProgress2.ScheepersQNSpaceImpliesCpAlpha1`: for every Tychonoff space `X`, the
space `X` is a `QN`-space (every sequence of continuous real functions converging pointwise to
`0` converges quasi-normally) if and only if `C_p(X)` is an `α₁`-space. The question is
recorded by D. Shakhmatov in *Recent Progress in General Topology II* (2002), Question 5.7.
The Tychonoff hypothesis is not used: the equivalence holds for every topological space.

*Source.* The result is Theorem 11 of L. Bukovský and J. Haleš, *QN-spaces, wQN-spaces and covering
properties*, Topology and its Applications 154 (2007), 848–858 (pp. 853–854), which proves it for
every topological space; the implication from `α₁` to `QN` is attributed there also to Scheepers.
The proofs formalized here are direct variants that differ in detail from that paper's: the
reference and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. In the formalization the agents
simplified both constructions: for `QN ⇒ α₁` the combined sequence is indexed directly by the
pairing function, taking the limit function itself at the unused indices, and for `α₁ ⇒ QN` the
control sequence is defined by a greatest-index function rather than by explicit blocks. Not claimed
as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1000

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

/-- For every Tychonoff space `X`, `X` is a `QN`-space iff `C_p(X)` is an `α₁`-space. -/
theorem proved : ScheepersQNSpaceImpliesCpAlpha1 := fun _ _ _ =>
  ⟨alpha1_of_qn, qn_of_alpha1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1000
