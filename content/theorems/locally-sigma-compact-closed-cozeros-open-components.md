---
name: Open components from σ-compact neighbourhoods and closed cozero sets
kind: general
concerns:
  properties: [locally-sigma-compact, open-components]
status: lean
lean: TopologyByExample.FSpace.openComponents_of_locallySigmaCompact_closed_cozero
---
## Statement

In a [locally σ-compact](../properties/locally-sigma-compact.md)
space where every [cozero set](../properties/f-space.md) is closed,
the [components are open](../properties/open-components.md).

## Proof

Fix a point $x$. Let $Q$ be the intersection of all clopen
neighbourhoods of $x$ and take $y\in Q$. Write a neighbourhood
of $y$ as $\bigcup_n K_n$ with each $K_n$ compact. By the
[compact trace argument](closed-cozeros-k1-open-components.md),
for each $n$ there is a clopen set $C_n$ missing $x$ and containing
$K_n\setminus Q$.

The union of the $C_n$ is a cozero set by summing their indicator
functions with weights $2^{-n}$. It is closed by hypothesis. Its open
complement contains $y$ since each $C_n$ misses $Q$. Intersecting
this complement with the interior of $\bigcup_n K_n$ gives an open
neighbourhood of $y$ inside $Q$.

Thus $Q$ is clopen. A disconnection of $Q$ would give a smaller
clopen neighbourhood of $x$, so $Q$ is connected. It equals the
component of $x$, since that component lies in every clopen
neighbourhood of $x$. $\blacksquare$
