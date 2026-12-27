---
name: 'The π-weight of a Knaster–Kuratowski bouquet'
kind: general
concerns:
  properties: [countable-pi-weight, countable, separable]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.piWeight_eq
---
## Statement

For the [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
$B$ over $X$,
$$\pi w(B)=\max(\aleph_0,|X|).$$

## Proof

The lower bound follows from [the density formula](knaster-bouquet-network-weight.md).
If $X$ is empty, $B$ is a singleton. Otherwise the
[open petals have dense union](knaster-bouquet-petal-closure.md).
Take a countable base of nonempty sets in each of them. Their
combined family is a $\pi$-base of the required size. $\blacksquare$
