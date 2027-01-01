---
name: Increasing sequences converging to every point in a Scott space
kind: general
concerns:
  properties: [first-countable, locally-compact, scott]
status: lean
lean: TopologyByExample.FirstCountableScott.greatest_iff_monotone_bounded
---
## Statement

Let $X$ be a partially ordered set whose
[Scott topology](../glossary/scott-topology.md) is
[first countable](../properties/first-countable.md) and
[locally compact](../properties/locally-compact.md).
Suppose some sequence in $X$ converges to every point.
Then the following conditions are equivalent.

1. $X$ has a greatest point.
2. Every increasing sequence in $X$ has an upper bound.

In particular the sequence in the hypothesis has an upper bound
if $X$ is a [dcpo](../glossary/dcpo.md).

## Proof

Write $(p_i)$ for the given sequence. Every nonempty open set
contains a tail, so any two nonempty open sets meet. Hence every
nonempty open set is dense.

List the members of countable open neighbourhood bases at all the
$p_i$ as $G_0,G_1,\ldots$. Each $G_n$ is dense. Conversely every
nonempty open $V$ contains some $p_i$ and therefore contains some
$G_n$. By the [increasing sequence theorem](first-countable-locally-compact-scott-chains.md)
choose $q_0\le q_1\le\cdots$ with $q_n\in G_n$. Since $G_n$ is
upper, it contains $q_m$ for all $m\ge n$. Thus $(q_m)$ converges
to every point.

Any upper bound $z$ of $(q_m)$ belongs to every nonempty open set.
It must be greatest, since otherwise $X\setminus\downarrow z$
would be a nonempty Scott-open set missing $z$. The converse
is immediate, and in a dcpo every increasing sequence has a
supremum. $\blacksquare$

The proof gives an increasing sequence converging to every point
whether or not these conditions hold. It need not be a subsequence
of the given one.
For instance, in the
[Scott powerset of the naturals](../spaces/power-nat-scott/results/compact-antichains.md)
the original terms can be pairwise incomparable.
