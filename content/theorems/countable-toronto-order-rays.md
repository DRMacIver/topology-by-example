---
name: The two countably infinite T₀ Toronto spaces failing T₁
kind: characterisation
hypotheses: [toronto, countable, t0, ~t1, ~finite]
spaces: [right-order-naturals, right-order-reverse-naturals]
status: lean
lean: TopologyByExample.TorontoSpace.orders
---
## Statement

Every countably infinite [T₀](../properties/t0.md)
[Toronto space](../properties/toronto.md) failing [T₁](../properties/t1.md)
is homeomorphic to the right order topology on the
[natural numbers](../spaces/right-order-naturals/index.md) or on the
[reversed natural numbers](../spaces/right-order-reverse-naturals/index.md).

## Proof

By the [order classification](toronto-order-classification.md), the
open sets are all upper sets of $\mathbb N$ or all lower sets.
The nonempty proper upper sets are the rays $(n,\infty)$, since the
least element of each is a successor. The proper lower sets are the
sets $[0,n)$, which are the strict final rays in the reverse order.
These give the two right order topologies. $\blacksquare$
