---
name: Adjoining isolated points to a dispersion set gives a dense set in a locally connected space
kind: general
concerns:
  properties: [locally-connected, totally-disconnected, has-countable-dispersion-set, has-isolated-point]
status: lean
lean: TopologyByExample.DispersionIsolated.dense_union
---
## Statement

Let $X$ be [locally connected](../properties/locally-connected.md) and
let $I$ be its set of [isolated points](../properties/has-isolated-point.md).
If $D\subseteq X$ has [totally disconnected](../properties/totally-disconnected.md)
complement, then $D\cup I$ is dense in $X$.

## Proof

Every nonempty open set contains a nonempty connected open set $V$.
If $V$ misses $D$, then $V$ is a connected subset of $X\setminus D$,
so it has just one point. Since $V$ is open, that point belongs to $I$.
Thus every nonempty open set meets $D\cup I$. $\blacksquare$
