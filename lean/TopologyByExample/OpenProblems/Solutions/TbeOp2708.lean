/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Solutions.TbeOp2708.JSSSpace

/-!
# A subspace of a `Σ`-product of first countable spaces without a point-countable `π`-base

Problem TBE-OP-2708 (Tkachuk, Problem 58, first clause) asks whether every Tychonoff space that
embeds in a `Σ`-product of first countable spaces has a point-countable `π`-base. The answer is
no. A first countable space `X` is itself such a `Σ`-product with a single factor: the map
`X → (Unit → X)` is a homeomorphism, and every point has countable (indeed at most one-point)
support. The Juhász–Soukup–Szentmiklóssy space `JSSSpace` is first countable
and Tychonoff, and has no point-countable `π`-base.

## References and sources

* I. Juhász, L. Soukup and Z. Szentmiklóssy, "First countable spaces without point-countable
  π-bases", *Fundamenta Mathematicae* 196 (2007), 139–149, Theorem 2 (read, in the arXiv
  preprint math/0703728): a first countable, zero-dimensional Hausdorff space whose π-bases all
  have order at least `ℵ_ω`. The space is theirs; the proof that it has no point-countable
  π-base reorganizes their counting into a direct argument.
* V. V. Tkachuk, "Sixteen years of `C_p`-theory", *Questions and Answers in General Topology*
  35 (2017), Problem 58, p. 32 (read), whose first clause asks whether every space embedding in
  a `Σ`-product of first countable spaces has a point-countable π-base; a first countable space
  is itself such a `Σ`-product with one factor.

This answers the first clause of Problem 58 as printed, via the one-factor embedding, using
the example of Juhász, Soukup and Szentmiklóssy. The question for topological groups (the
second clause, which covers spaces `C_p(X)` and other function spaces) is not addressed.

The observation that a single factor suffices was made by an AI model (OpenAI's Codex, GPT-6.2
Astra) asked for help on this problem, and checked by the agents and by Lean. Not claimed as
new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2708

open TopologyByExample.OpenProblems.QagtPartQ2

/-- A first countable space embeds in a `Σ`-product of first countable spaces with one
factor. -/
theorem embedsInSigmaProdFirstCountable_of_firstCountable (X : Type) [TopologicalSpace X]
    [FirstCountableTopology X] [Nonempty X] : EmbedsInSigmaProdFirstCountable X :=
  ⟨Unit, fun _ => X, fun _ => inferInstance, fun _ => Classical.arbitrary X,
    (Homeomorph.funUnique Unit X).symm, fun _ => inferInstance,
    (Homeomorph.funUnique Unit X).symm.isEmbedding, fun _ => Set.to_countable _⟩

/-- The Juhász–Soukup–Szentmiklóssy space has no point-countable `π`-base. -/
theorem not_hasPointCountablePiBase_jssSpace : ¬ HasPointCountablePiBase JSSSpace :=
  JSSSpace.not_hasPointCountablePiBase

/-- Tkachuk's question has a negative answer: the Juhász–Soukup–Szentmiklóssy space is a
Tychonoff space embedding in a `Σ`-product of first countable spaces without a point-countable
`π`-base. -/
theorem disproved :
    ¬ OpenProblems.QagtPartQ2.TkachukSubspaceSigmaProdFirstCountablePointCountablePiBase :=
  fun h => not_hasPointCountablePiBase_jssSpace
    (h JSSSpace inferInstance (embedsInSigmaProdFirstCountable_of_firstCountable JSSSpace))

end TopologyByExample.OpenProblems.Solutions.TbeOp2708
