---
name: 'Open quotients with strongly connected fibres preserve and reflect properties of cozero closures'
kind: general
concerns:
  properties: [strongly-connected, f-space, basically-disconnected, cozero-complemented]
status: lean
lean: TopologyByExample.CozeroFibres.open_quotient
---
## Statement

Let $q:X\to Y$ be an open continuous surjection. Suppose every
continuous real function on $X$ is constant on each fibre,
as happens if the fibres are
[strongly connected](../properties/strongly-connected.md).
Then $X$ and $Y$ agree on the
[F-space property](../properties/f-space.md),
[basic disconnectedness](../properties/basically-disconnected.md)
and [cozero complementation](../properties/cozero-complemented.md).

Even without the assumption on the fibres, the first two
properties pass from $X$ to $Y$.

## Proof

For each $V\subseteq Y$,
$$
\overline{q^{-1}V}=q^{-1}\overline V.
$$
Continuity gives the forward inclusion. For the reverse, the
image of any open neighbourhood of a point above $\overline V$
is open and meets $V$. Thus disjointness of the closures of two
[cozero sets](../glossary/zero-and-cozero-sets.md)
or openness of one can be checked after pulling back.

With the additional condition, $q$ is a quotient map along
which [all cozero sets descend](strongly-connected-fibres-zero-separation.md).
This gives the converse assertions and transfers cozero
complementation in both directions since the formula above
also preserves and reflects density of a union. $\blacksquare$
