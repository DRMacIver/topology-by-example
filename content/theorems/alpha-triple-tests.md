---
name: 'The five $\alpha$-properties as tests on triples of ideals'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Triple.selects_iff
---
## Statement

A point $x$ *displays* $(B,H,T)$ if a single disjoint array $s$ at
$x$ has those three ideals. In order, the requirements on a row are
[cofinite capture](alpha-triple-tails.md),
[infinite intersection and nonempty intersection](alpha-triple-infinite.md).
All three families contain the finite sets, are closed under subsets
and finite unions, and satisfy $B\subseteq H\subseteq T$. The *full*
ideal is $\mathcal P(\mathbb N)$.

Each property at $x$ holds exactly when **every** triple displayed
at $x$ passes the indicated test.

| Property | Test |
| --- | --- |
| [$\alpha_1$](../properties/alpha-1.md) | $B$ is full. |
| [$\alpha_{1.5}$](../properties/alpha-1-5.md) | $H$ is full and every disjoint sequence in $B$ has an infinite subunion in $B$. |
| [$\alpha_2$](../properties/alpha-2.md) | $H$ is full. |
| [$\alpha_3$](../properties/alpha-3.md) | $H$ is tall and for every sequence of infinite $T$-sets $b_n$, some $L\in T$ has $b_n\cap L$ infinite for infinitely many indices $n$. |
| [$\alpha_4$](../properties/alpha-4.md) | $T$ is tall. |

An infinite subunion uses infinitely many indices. An ideal is
*tall* if every infinite set contains an infinite member of the ideal.

## Proof

The ideal laws follow by taking finite unions of converging witnesses.
The inclusions use the infinitude of each row.

*The two cofinite requirements.* Fullness of every $B$ is $\alpha_1$
by [tail selection](alpha-triple-tails.md). For $\alpha_{1.5}$ the
same theorem gives exactly the subunion requirement. The additional
fullness of $H$ follows since
[$\alpha_{1.5}$ implies $\alpha_2$](alpha-1-5-implies-alpha-2.md).
This implication works at the given point. In a disjoint array, split
each row into infinitely many disjoint infinite parts and apply
$\alpha_{1.5}$ to the union, for each $n$, of the $n$th parts of the
first $n+1$ rows. Each original row contributes an infinite part
to all sufficiently late unions.

*The two infinite-intersection requirements.* Fullness of every $H$
gives $\alpha_2$ since an arbitrary array has a disjoint thinning,
obtained by taking fresh points on repeated visits to every row.
Conversely $\alpha_2$ applies in particular to disjoint arrays.
The [mixed test for infinitely many successes](alpha-triple-infinite.md)
gives exactly the stated condition for $\alpha_3$.

*Nonempty intersections.* Apply $\alpha_4$ to any infinite subsequence
of a disjoint array to obtain tallness of $T$. Conversely, thin any
array to disjoint rows and take an infinite member of its hit ideal.
The converging witness contains distinct points in the indicated rows.
In all five arguments one may restrict the witness to the union of the
original rows. $\blacksquare$

## Prescribing a single triple

Under [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md)
a prescribed nested triple occurs at some point with a given
$\alpha$-property if and only if it passes the test for that property.
Necessity holds in every space by the table. The
[simultaneous realisation theorem](alpha-triple-realization.md)
provides a point satisfying every property whose test the triple
passes. $\blacksquare$

## Which triples occur?

There is a [criterion in terms of partial functions](alpha-row-choices.md)
in ZFC. It also applies to [overlapping arrays](alpha-row-overlaps.md).
Under $\mathfrak b=\mathfrak c$ the extra requirement beyond nesting
is [a closure condition on the first ideal](alpha-triple-bounding.md).

For a [sufficient condition at the first gap](alpha-hitting-half.md)
one need only consider nonmeagre families. In the other direction,
[optimal realisation gives an example](alpha-scheduled-first-gap.md)
of $\alpha_{1.5}$ without $\alpha_1$.
