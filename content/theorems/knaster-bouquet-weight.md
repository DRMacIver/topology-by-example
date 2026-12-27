---
name: 'The weight of a Knaster–Kuratowski bouquet'
kind: general
concerns:
  properties: [second-countable, countable, countable-network]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.weight_eq
---
## Statement

For the [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
$B$ over $X$,
$$w(B)=\max(|X|,w(X)).$$

## Proof

The weight of $B$ bounds that of its [subspace $X$](knaster-bouquet-closed-base.md)
and its own [network weight](knaster-bouquet-network-weight.md).
For the upper bound take a countable base on each petal,
countably many apex balls with radii tending to zero, and the
collars over a base of $X$ of size at most $w(X)$ with the
same choice of radii. These form a base by the definition of
the bouquet topology. $\blacksquare$
