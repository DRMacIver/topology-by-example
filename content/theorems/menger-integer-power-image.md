---
name: Menger spaces cannot map continuously onto integer sequence space
kind: general
concerns:
  properties: [menger]
status: lean
lean: TopologyByExample.MichaelModification.not_menger_of_surjective
---
## Statement

A space admitting a continuous surjection onto $\mathbb Z^{\mathbb N}$
with the product of discrete topologies is not
[Menger](../properties/menger.md).

## Proof

Let $f$ be the surjection. At turn $n$ use the open cover by sets
$\{x:f(x)(n)<k\}$ for $k\in\mathbb Z$. Given finite selections,
take an upper bound $b(n)$ on the finitely many chosen thresholds
at that turn, using zero if there were none. A point with image $b$
is missed by every selection. $\blacksquare$
