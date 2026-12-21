---
name: A homotopy unit from an isolated point with compact closure
kind: general
concerns:
  properties: [has-isolated-point, cozero-complemented, normal, open-path-components, h-space]
status: lean
lean: TopologyByExample.IsolatedUnit.of_compact
---
## Statement

Let $X$ be [normal](../properties/normal.md) and
[cozero complemented](../properties/cozero-complemented.md), with
[open path components](../properties/open-path-components.md).
If an [isolated point](../properties/has-isolated-point.md) $p$ has compact
closure, then $X$ admits an [H-space structure](../properties/h-space.md).

## Proof

The path component $P$ of $p$ is clopen since every other path component
is open. Every continuous real function is constant on $P$. Indeed, the
union of the cozero sets missing $p$ is open and
[contains the closure of each of its countable subsets](cozero-closure-isolated-point.md).
Its inverse image under a path starting at $p$ is open and sequentially
closed, hence clopen in the unit interval. It misses the initial point,
so it is empty. Apply this to the cozero set of $f-f(p)$.

By Urysohn's lemma, any two nonempty closed subsets of $P$ intersect.
Induction gives the same for every finite family. In particular the
closures of the singletons in $P$ have a common point $e$, by compactness
of $\overline{\{p\}}$. Every neighbourhood of $e$ contains $P$.

Multiply two elements of $P$ by returning $e$. Otherwise return the first
of the two arguments that lies outside $P$. These rules are continuous on
clopen pieces. Both translations by $e$ collapse $P$ to $e$ and fix the
complement. Use this map at time zero and the identity at every positive
time. The neighbourhood property of $e$ makes this a continuous homotopy,
and it fixes $e$ throughout. $\blacksquare$
