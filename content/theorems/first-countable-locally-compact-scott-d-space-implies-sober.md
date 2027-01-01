---
name: First-countable locally compact dcpos in the Scott topology are sober
kind: implication
hypotheses: [first-countable, locally-compact, scott, d-space]
conclusion: sober
status: lean
lean: TopologyByExample.FirstCountableScott.soberSpace
references:
  - {source: he-2026-locally-compact-dcpo, locator: "Problem 4.6", note: "The question answered here."}
  - {source: he-zhang-2026-scott, locator: "Lemma 4.1 and Theorem 4.13", note: "The subsequence lower bound and the second-countable case."}
---
## Statement

Every [first-countable](../properties/first-countable.md)
[locally compact](../properties/locally-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) is [sober](../properties/sober.md).

## Proof

*The Baire property.* Let $G_0,G_1,\ldots$ be dense open sets in
$X$ and let $O$ be any nonempty open set. By the
[increasing sequence theorem](first-countable-locally-compact-scott-chains.md)
there are points
$$
x_0\le x_1\le\cdots,\qquad x_0\in O,\qquad x_i\in G_i
$$
in the [specialisation order](../glossary/specialisation-preorder.md).
The sequence has a supremum $p$ since $X$ is a $d$-space.
Open sets are upper sets, so $p$ belongs to $O$ and to every $G_i$.
Thus $X$ is [Baire](../properties/baire.md).

*Closed subspaces.* Every closed subspace is again a
[$d$-space with the Scott topology](closed-subspace-scott-d-space.md).
It inherits first countability. It also inherits local compactness,
since intersecting a compact neighbourhood with the closed subspace
gives a compact neighbourhood there. The argument just given
therefore applies to every closed subspace.

By the [Baire criterion for sobriety](first-countable-d-space-sobriety-baire.md),
this proves sobriety. Indeed, in an irreducible closed subspace every
nonempty relatively open set is dense. Given two points there, all
the members of their two countable neighbourhood bases have a common
point. Such a point is an upper bound of the pair. The subspace is
therefore directed, and its supremum is its generic point. $\blacksquare$

In particular, if a sequence converges to every point of $X$, then
$X$ has a greatest point. Any two nonempty open sets contain a common
tail, so $X$ itself is irreducible. Its generic point lies above every
point of $X$. $\blacksquare$

For this last conclusion it even suffices to assume that
[every increasing sequence has an upper bound](scott-increasing-universal-sequence.md)
in place of directed completeness.

The terms can still be pairwise incomparable. In the
[Scott powerset of the naturals](../spaces/power-nat-scott/results/compact-antichains.md)
there is a compact Cantor antichain below each term, with every
nonempty open set eventually containing these copies in full.
In fact every [uncountable compact antichain](compact-antichain-dichotomy.md)
in a first-countable space has cardinality $\mathfrak c$.
In [another first-countable example](scott-bounded-sequence-antichains.md)
the chosen antichains [contain no Cantor copy](scott-antichains-without-cantor-copies.md)
and admit no countable family of open sets
distinguishing every ordered pair of distinct points.

Nevertheless, whenever every nonempty open set contains an
uncountable compact antichain below each sufficiently late term,
one can [choose pairwise disjoint Cantor antichains](scott-uniform-cantor-antichains.md)
below the same terms, independently of the open set.

Replacing first countability by
[countable $\pi$-weight](../properties/countable-pi-weight.md)
gives a false statement.
[He's locally compact Scott dcpo](../spaces/he-dcpo/index.md)
has a [countable $\pi$-base](../spaces/he-dcpo/countable-pi-weight.md)
and an [unbounded sequence converging to every point](../spaces/he-dcpo/results/universal-sequence.md).
In fact [each of the four hypotheses is necessary](scott-sequence-hypotheses.md)
even to ensure that such a sequence is bounded.
