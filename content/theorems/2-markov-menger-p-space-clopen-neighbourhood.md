---
name: Points of a Hausdorff 2-Markov Menger P-space have clopen neighbourhoods with no other non-isolated point
kind: general
concerns: {properties: [p-space, 2-markov-menger, t2, has-isolated-point]}
status: lean
lean: TopologyByExample.PSpace.clopen_isolation
---
## Statement

In a [Hausdorff](../properties/t2.md) [2-Markov Menger](../properties/2-markov-menger.md)
[P-space](../properties/p-space.md), every point $x$ has a clopen
neighbourhood whose other points are isolated in the whole space.

## Proof

The strategy implies [Lindelöfness](menger-implies-lindelof.md), by
playing a constant cover. Hence the space is
[regular](p-space-lindelof-regular.md) and has a
[clopen base](p-space-regular-zero-dimensional.md).

Use Zorn's lemma to take a maximal pairwise disjoint family of
uncountable clopen sets missing $x$. The union of a chain of such
families is again such a family. By the
[disjoint closed set bound](2-markov-menger-p-space-disjoint-closed.md)
the maximal family is countable, so the complement $U$ of its union
is clopen. Each $y\in U\setminus\{x\}$ has a clopen neighbourhood
inside $U\setminus\{x\}$. Maximality forces this neighbourhood to
be countable. Removing all points other than $y$ leaves an open
singleton since [countable sets in a $T_1$ P-space are closed](t1-p-space-implies-countable-sets-closed.md). $\blacksquare$
