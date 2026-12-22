---
name: Degrees in graphs on Toronto spaces
kind: general
concerns:
  properties: [toronto, finite]
status: lean
lean: TopologyByExample.TorontoSpace.full_neighbours
---
## Statement

Let $X$ be an infinite [Toronto space](../properties/toronto.md).
Let $R$ be a symmetric irreflexive relation on $X$ with at least one
edge. Suppose every embedding $f:X\to X$ satisfies
$x R y\iff f(x) R f(y)$. Then for every $A\subseteq X$ of size $|X|$
and every $x\in A$ the set $\{y\in A:x R y\}$ has size $|X|$.

## Proof

Every subset of size $|X|$ has an induced graph isomorphic to the
original graph, by a homeomorphism from $X$ onto it. The set $D$ of
endpoints of edges must have size $|X|$, since otherwise its
complement would have that size and no edges. Every vertex of $D$
has a neighbour in $D$. By isomorphism, this is true in $X$ and in
every subset of size $|X|$.

If $x$ had fewer than $|X|$ neighbours in $A$, deleting all of them
from $A$ would leave a subset of size $|X|$ containing $x$ but no
neighbour of $x$. $\blacksquare$
