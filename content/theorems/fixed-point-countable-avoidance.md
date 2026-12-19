---
name: Avoiding countably many points in a space with the fixed-point property
kind: general
concerns: {properties: [completely-metrizable, locally-path-connected, fixed-point-property, compact, connected]}
status: lean
lean: TopologyByExample.FixedPointProperty.exists_continuum_avoiding_countable
---
## Statement

Let $X$ be [completely metrizable](../properties/completely-metrizable.md)
and [locally path connected](../properties/locally-path-connected.md),
with the [fixed-point property](../properties/fixed-point-property.md).
Suppose $a,b$ can be joined by a path in an open set $U$.
Let $D$ be countable. If for each $z\in D$ there is a path from $a$
to $b$ missing $z$, then some compact connected subset of
$U\setminus D$ contains $a,b$.

## Proof

If $D$ is empty the original path image suffices. Otherwise list its
points as $z_n$, allowing repetitions. In every open $V\subseteq U$
where the endpoints can be joined by a path, they can also be joined
in $V\setminus\{z_n\}$ by the [local cut theorem](fixed-point-local-cut.md).
Apply [simultaneous avoidance](continuum-avoiding-closed-sets.md)
to the closed sets $\{z_n\}$. $\blacksquare$
