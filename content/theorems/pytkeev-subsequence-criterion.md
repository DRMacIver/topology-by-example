---
name: A subsequence criterion for the Pytkeev property
kind: general
concerns:
  properties: [t1, countable-tightness, pytkeev]
status: lean
lean: TopologyByExample.PytkeevSpace.of_subsequence
---
## Statement

Suppose $X$ is a [$T_1$](../properties/t1.md) space of
[countable tightness](../properties/countable-tightness.md). Assume that
for every injective sequence, every open neighbourhood of any cluster
point of the sequence contains a limit of a subsequence. Then $X$ has
the [Pytkeev property](../properties/pytkeev.md).

## Proof

Let $x\in\overline A\setminus A$. By countable tightness choose a
countable set $B\subseteq A$ with $x\in\overline B$. Every neighbourhood
of $x$ meets $B$ in infinitely many points, since we can delete any
finite subset of $B$ and still have a neighbourhood of $x$.

Enumerate $B$ without repetition. By hypothesis $x$ belongs to the
closure of the set of all subsequential limits of this enumeration.
Apply countable tightness again to find a countable set $C$ of these
limits such that $x\in\overline C$.

For each $y\in C$ choose a subsequence converging to $y$. The ranges
of all tails of all these subsequences form a countable family of
infinite subsets of $A$. Each open neighbourhood of $x$ contains
some $y\in C$, hence the range of some tail of the corresponding
subsequence. $\blacksquare$
