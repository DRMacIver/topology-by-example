---
name: Exchanging two copies of a connected rigid space without closed points
kind: general
concerns:
  properties: [connected, rigid, has-closed-point, finite-homeomorphism-group,
    abelian-homeomorphism-group, homeomorphism-fixed-point-property]
  operators: [sum]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.doubled
---
## Statement

Let $X$ be [connected](../properties/connected.md) and
[rigid](../properties/rigid.md), without
[closed points](../properties/has-closed-point.md).
The sum $X\sqcup X$ has a finite abelian homeomorphism group and
a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md).
It has no closed points, and has a nonempty countable closed set
exactly when $X$ does.

## Proof

The exchange of the copies has no fixed point. Finiteness follows
from the [finite group theorem for sums](sum-connected-finite-homeomorphism-group.md),
and commutativity from [rigidity of both summands](sum-rigid-abelian.md).
A closed point in the sum would be closed in its own copy of $X$.
Each nonempty countable closed set has a nonempty countable closed
trace on some copy. Conversely each such set in one copy is closed
in the sum. $\blacksquare$
