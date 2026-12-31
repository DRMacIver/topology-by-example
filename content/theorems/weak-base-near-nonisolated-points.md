---
name: 'Weak bases near a locally countable subspace of nonisolated points'
kind: general
concerns:
  properties: [weakly-first-countable, locally-countable, alpha-4, alpha-1, countable-fan-tightness, first-countable]
status: lean
lean: TopologyByExample.RadialMore.Weak.of_nonisolated
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and the subspace of all its nonisolated points is
[locally countable](../properties/locally-countable.md).
Then [$\alpha_4$](../properties/alpha-4.md) implies
[$\alpha_1$](../properties/alpha-1.md), and
[countable fan tightness](../properties/countable-fan-tightness.md)
implies [first countability](../properties/first-countable.md).

## Proof

Each $x$ has an open neighbourhood $V$ containing only countably many
nonisolated points. At an isolated point take $V=\{x\}$. Elsewhere
lift a countable open neighbourhood in the given subspace.

*Converging sets.* The weak base restricts to $V$ by intersecting its
members with $V$, since $V$ is open. The
[weak base criterion](weak-base-countable-cluster-points.md) applies in
$V$ and gives a countable family of sets witnessing convergence to $x$.
The same family at $x$ works in $X$, since every
infinite set converging to $x$ has all but finitely many points in $V$.
Now use the [consequence of $\alpha_4$](alpha-4-countable-cs-star-no-separation.md).

*Fan tightness.* Fix decreasing weak bases $B_n(y)$. Write $\uparrow A$
for the intersection of all open sets containing $A$. Use the countable
family of $\uparrow B_n(y)$ for nonisolated $y\in V$. We show that
finite unions of these sets with $\uparrow\{x\}$ supply a neighbourhood
base at $x$.

Given an open neighbourhood $W\subseteq V$ of $x$, let $T_i$ be the
union of $\uparrow\{x\}$ and the first $i$ members of the family that
lie in $W$, using all of them if fewer are available. If no $T_i$ is a
neighbourhood, fan tightness gives finite $P_i\subseteq X\setminus T_i$
with $x\in\overline{\bigcup_i P_i}$. Put
$$E=\bigcup_i\bigcup_{z\in P_i}\overline{\{z\}}.$$
Then $x\notin E$, since every $P_i$ misses $\uparrow\{x\}$.

We show $W\setminus E$ is open. At an isolated point use the singleton.
At a nonisolated $y\in W\setminus E$ take $B_n(y)\subseteq W$.
Its saturation lies in $W$, hence in all sufficiently late $T_i$.
For those $i$ the set $B_n(y)$ misses the closures of the singletons
from $P_i$, since $z\in{\uparrow A}$ whenever
$\overline{\{z\}}\cap A\ne\varnothing$. A later weak basic set
also misses the finitely many earlier closures, whose union is closed.
This proves openness by the weak base criterion. Thus $W\setminus E$
is a neighbourhood of $x$ disjoint from $\bigcup_i P_i$, a contradiction. $\blacksquare$
