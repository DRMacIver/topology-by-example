---
name: A continuum bound for quasi-sober hereditarily Lindelöf R₀ spaces
kind: general
concerns:
  properties: [quasi-sober, hereditarily-lindelof, r0, cardinality-at-most-c]
status: lean
lean: TopologyByExample.GenericCovers.of_small_classes
---
## Statement

Let $X$ be [quasi-sober](../properties/quasi-sober.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) and
[R₀](../properties/r0.md). If each class of topologically
indistinguishable points is countable, then $X$ has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

In an R₀ space the closure of each singleton is exactly its class of
indistinguishable points. Taking $U_x=X$ in the
[point closure cover](quasi-sober-hereditarily-lindelof-point-closures.md)
writes $X$ as a union of at most $\mathfrak c$ countable sets.
$\blacksquare$
