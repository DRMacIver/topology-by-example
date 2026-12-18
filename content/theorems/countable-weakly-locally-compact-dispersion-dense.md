---
name: Dense neighbourhoods of dispersion points in countable spaces
kind: general
status: lean
lean: TopologyByExample.dense_of_open_dispersion
concerns:
  properties: [countable, weakly-locally-compact, has-dispersion-point]
---
## Statement

In a [countable](../properties/countable.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
space every open neighbourhood of a
[dispersion point](../properties/has-dispersion-point.md) is dense.

## Proof

Let $V$ be an open neighbourhood of a dispersion point $p$. Suppose
$x\notin\overline V$ and choose a compact neighbourhood $K$ of $x$.
Then $D=K\setminus V$ is compact and totally disconnected since it
misses $p$. Being countable as well, it is
[scattered](countable-totally-disconnected-weakly-locally-compact-implies-scattered.md).

The nonempty open set $\operatorname{int}K\setminus\overline V$ lies
in $D$. It therefore has an isolated point $y$, which is isolated in
the whole space because this set is open. The closure of $\{y\}$ is
connected and misses $p$, since $V$ misses $y$. Total disconnectedness
off $p$ makes this closure a singleton. Thus $\{y\}$ is a nonempty
proper clopen set, contradicting connectedness. $\blacksquare$
