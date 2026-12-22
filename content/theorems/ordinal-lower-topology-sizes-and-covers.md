---
name: Local sizes and covers in the lower set topology on an ordinal
kind: general
concerns:
  properties: [artinian, t0, hereditarily-connected, toronto, locally-finite, locally-countable, compact, lindelof]
status: lean
lean: TopologyByExample.LowerOrdinal.properties
---
## Statement

For an ordinal $\alpha$, let $L(\alpha)$ have the ordinals below $\alpha$
as points and all lower sets as open sets. Then $L(\alpha)$ is an
[Artinian](../properties/artinian.md), [hereditarily connected](../properties/hereditarily-connected.md)
[T₀](../properties/t0.md) space of cardinality $|\alpha|$.

Write $\operatorname{cf}(\alpha)$ for the least cardinality of a cofinal
subset of $\alpha$. The following criteria hold.

- $L(\alpha)$ is [Toronto](../properties/toronto.md) if and only if
  $\alpha$ is the least ordinal of cardinality $|\alpha|$.
- It is [locally finite](../properties/locally-finite.md) if and only if
  $\alpha\leq\omega$.
- It is [locally countable](../properties/locally-countable.md) if and only if
  $\alpha\leq\omega_1$.
- It is [compact](../properties/compact.md) if and only if
  $\operatorname{cf}(\alpha)<\aleph_0$.
- It is [Lindelöf](../properties/lindelof.md) if and only if
  $\operatorname{cf}(\alpha)\leq\aleph_0$.

## Proof

The [well-order description](hereditarily-connected-scattered-well-order.md)
gives hereditary connectedness and scatteredness, hence
[T₀](scattered-implies-t0.md) and the
[Artinian property](hereditarily-connected-scattered-implies-artinian.md).
The cardinality follows from the underlying set. The
[Toronto criterion](toronto-lower-sets-well-order.md) says precisely that
every smaller ordinal has smaller cardinality.

The least open neighbourhood of $\xi<\alpha$ is $[0,\xi]$. All such
neighbourhoods are finite exactly when every $\xi<\alpha$ is finite, and
they are all countable exactly when every $\xi<\alpha$ is countable.

Finally, the least neighbourhoods of the points in a set $S$ cover the
space exactly when $S$ is cofinal. By the criteria for
[compactness](lower-set-compact-iff.md) and the
[Lindelöf property](lower-set-lindelof-iff.md) in a lower set topology,
a finite or countable cofinal set, respectively, is necessary and
sufficient. $\blacksquare$
