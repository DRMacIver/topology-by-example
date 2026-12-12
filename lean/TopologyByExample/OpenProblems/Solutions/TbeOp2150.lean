/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Final
public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Section2Main

/-!
# A closed separable subspace of `ℕ*` that is not a retract of `βℕ`

P. Simon proved in ZFC that some nonempty closed separable subspace of `βℕ`, namely the closure
of a countable subset of `ℕ* = βℕ \ ℕ`, is not a retract of `βℕ` (P. Simon, *A closed separable
subspace of βN which is not a retract*, Trans. Amer. Math. Soc. 299 (1987), 641–655). This
answers positively Question 12 of Chapter 11 of the *Handbook of Set-Theoretic Topology*,
catalogued as `TBE-OP-2150`,
`OpenProblems.EncyclopediaAndHandbook.ZfcSeparableClosedSubspaceOmegaStarNotRetract`.

The proof follows Simon's paper. The countable set is a tree `x φ` of ultrafilters indexed by
finite sequences, each the limit of its children along a continuum-OK ultrafilter `y φ`, built
by a recursion of length continuum over Kunen's independent linked matrix
(`TbeOp2150.Construction`, `TbeOp2150.Final`); the abstract properties used are collected in
`TbeOp2150.SimonSystem`, and the non-retraction argument of Simon's Section 2 is
`TbeOp2150.SimonSystem.not_retract`. The development departs from the paper in its
organisation: Simon's inductive assumption is replaced by the equivalent conjunction of the
limit condition and the independence of every filter, his Lemma 1.5 is proved through a least
fixed point instead of a recursion of countable length, his property (4) is used with a
hypothesis on the levels below `n₀` in place of the finiteness of `U₀ ∩ X_{n₀}`, each stage
decides all members of its scheduled sequence before applying his Lemma 1.6 (so no cofinal
repetition of the schedule is needed), and Section 2 is carried out directly with ultrafilters.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp2150.proved`: the catalogued statement holds.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

/-- In ZFC there is a nonempty closed separable subspace of `ℕ*` that is not a retract of
`βℕ` (Simon). -/
theorem proved : EncyclopediaAndHandbook.ZfcSeparableClosedSubspaceOmegaStarNotRetract :=
  simonSystem.not_retract

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
