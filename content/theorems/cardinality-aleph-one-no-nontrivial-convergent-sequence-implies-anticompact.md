---
name: 'Anticompactness at cardinality $\aleph_1$'
kind: implication
hypotheses: [cardinality-aleph-one, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.anticompact_of_aleph_one_of_no_sequence
---
## Statement

A space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
without a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

Suppose $K$ is an infinite compact subspace. Given an infinite subset
$A$ of $K$ and a point $p\in K$, some neighbourhood of $p$ misses
infinitely many points of $A$. Otherwise every sequence of distinct
points in $A$ would converge to $p$. Iterating, we can thin $A$ to an
infinite subset whose closure in $K$ misses any prescribed finite set.

A decreasing sequence of infinite closed subsets of $K$ has infinite
intersection. Indeed, take a fresh point from each set in turn. If the
intersection were finite we could thin these points to an infinite set
whose closure misses it. This closure still meets every set in the
sequence, contradicting compactness.

Also, every infinite closed $F\subseteq K$ contains two disjoint infinite
closed sets. Otherwise any two infinite closed subsets of $F$ would have
infinite intersection, since a finite intersection could be avoided by
thinning the first. By induction these sets would have the finite
intersection property and hence a common point. Thinning $F$ to avoid
that point gives a contradiction.

Starting with $K$, split at each successor stage into two disjoint
infinite closed subsets. At each countable limit stage take intersections
along the branches, which remain infinite by the decreasing sequence
argument. Compactness gives a point on each branch of length $\omega_1$.
Distinct branches give distinct points, so $K$ has at least $2^{\aleph_1}$
points, a contradiction. $\blacksquare$
