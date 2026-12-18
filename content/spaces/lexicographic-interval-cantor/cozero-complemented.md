---
value: false
status: lean
lean: TopologyByExample.LexicographicIntervalCantor.not_cozeroComplementedSpace
---
Let $\pi$ be the first projection and choose a countable dense subset $D$
of the unit interval. Each fibre contains a nonempty open interval.
By complete regularity we can choose a nonempty cozero set in each fibre
over $D$. Their countable union $U$ is cozero.

Suppose $V$ is a cozero set disjoint from $U$. Every point of $V$ has an
open order-convex neighbourhood in $V$. If such a neighbourhood met two
different fibres, monotonicity of $\pi$ would force it to contain every
intermediate fibre, so it would meet $U$. Thus $\pi$ is locally constant
on $V$. As a cozero set in a compact space, $V$ is a countable union of
compact sets. Each has finite image, so $\pi(V)$ is countable.

Choose $x$ outside $D\cup\pi(V)$. The interior of the fibre over $x$ is
nonempty and misses $U\cup V$, ruling out density. $\blacksquare$
