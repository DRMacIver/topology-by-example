# Noetherian bases below the first inaccessible

The ZFC result for TBE-OP-2267 is Lajos Soukup and Zoltán Szentmiklóssy's
Theorem 1.1 in *Noetherian Properties, Large Cardinals, and Independence
Around ℵω*, [arXiv:2512.10854v1](https://arxiv.org/abs/2512.10854v1),
11 December 2025. The proof also establishes the stronger local Theorem 2.10.
The formal proof uses neither forcing nor any additional set-theoretic axiom.

In `Theorems/NoetherianBase` the proof uses the following results.

- `color_small_sets`, a partition into inclusion antichains for all subsets
  of size at most κ, κ infinite, using at most 2^κ colours. The argument
  develops bof's answer to [MathOverflow 466239](https://mathoverflow.net/q/466239)
  by coding downward closures and colours on strict restrictions.
- `regular_open_antichain`, a family of pairwise incomparable regular opens
  below U of size ρ(U), the cardinality of the regular opens below U, whenever
  U is regular open and this cardinal is infinite. A direct argument with
  homogeneous cells and maximal disjoint refinements gives the required
  antichain without invoking a Boolean independent family theorem.
- `compress` and `combine_outer`, which turn a union of Noetherian families
  into one Noetherian outer base when ρ is locally large enough.
- `Decomposition.level_outer`, `Decomposition.below_outer`,
  `locally_bounded` and `below_inaccessible`. The last applies to every
  regular T₁ space whose cardinality is less than every strongly inaccessible
  cardinal. The preceding theorem requires only a fixed such bound on one
  open neighborhood of each point.
- The separate solution is `TopologyByExample.OpenProblems.Solutions.tbeOp2267`.
  Mathlib regularity gives the small union property in the stated problem.

The preprint uses a maximal family of cells with pairwise disjoint closures,
so a point of finite local trace has trace one. Our cells are only pairwise
disjoint, so a point may have finite local trace greater than one: take the
origin in the real line with the two complementary open rays as cells. We treat the isolated points separately,
prove the fixed-level statement for every finite trace size as well, and
compress the countable union of the finite levels using the infinitude of ρ
at every nonisolated point. At uncountable limit cardinals κ the number of
colours needed for a cofinal family of earlier stages is bounded by 2^ν for
some ν < κ, unless κ is inaccessible.

The 29 modules passed the warning-as-error build and environment lint.
All nine targeted original claims, including the catalogue statement,
passed against the compiled library.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
