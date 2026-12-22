---
name: A finite lower summand beneath an infinite Artinian space
kind: general
concerns:
  properties: [artinian, t0, finite, ultraconnected, completely-normal, hereditarily-connected,
    extremally-disconnected, has-generic-point, locally-finite, locally-countable, compact,
    countably-compact, lindelof, coherent, has-closed-point]
status: lean
lean: TopologyByExample.ArtinianEnds.End.finite_lower
---
## Statement

Let $Z$ be a nonempty finite [T₀](../properties/t0.md) space and $T$
an infinite [Artinian](../properties/artinian.md) T₀ space. Form the
[ordered sum](artinian-ordinal-sum-properties.md) $Z+T$, with open sets
the open subsets of $Z$ and the sets $Z\cup V$ for $V$ open in $T$.

The sum is Artinian and T₀, with the cardinality of $T$. It agrees
with $T$ on ultraconnectedness, local finiteness, local countability,
compactness, countable compactness, the Lindelöf property,
[coherence](../properties/coherent.md) and existence of a closed point.

The sum is [completely normal](../properties/completely-normal.md)
exactly when $Z$ is completely normal and $T$ is hereditarily connected.
It is [extremally disconnected](../properties/extremally-disconnected.md)
exactly when $Z$ has a generic point.

## Proof

The [covering arguments for ordered sums](artinian-ordinal-sum-properties.md)
apply without an initial chain. The lower summand here is finite,
hence compact and coherent, so the
[coherence test](ordinal-sum-coherence.md) reduces to coherence of $T$.

Write $x\le y$ if $y\in\overline{\{x\}}$. By the
[point closure test](alexandrov-completely-normal-point-closures.md),
complete normality means that each point closure is totally ordered.
The closure of $z\in Z$ consists of its old closure followed by all of
$T$. Thus we need complete normality of $Z$ and totality of the order
on $T$, which also ensures totality on each remaining point closure.
Totality is precisely hereditary connectedness since two incomparable
points form a discrete pair and any comparable pair is connected.

A generic point of $Z$ is generic in the sum, so every nonempty open
set is dense. Otherwise $Z$ has two distinct minimal points. Their
open singletons have closures meeting throughout $T$, precluding
extremal disconnectedness. $\blacksquare$
