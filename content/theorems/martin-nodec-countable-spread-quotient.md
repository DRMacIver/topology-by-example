---
name: 'Countable Kolmogorov quotients in nodec spaces of countable spread'
kind: general
concerns:
  properties: [nodec, countable-spread, r1, pseudonormal, collectionwise-hausdorff]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.quotient
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Let $X$ be nodec and of countable
spread. Its Kolmogorov quotient is countable under any of the
following assumptions.

* $X$ is [$R_1$](../properties/r1.md).
* $X$ is [pseudonormal](../properties/pseudonormal.md).
* $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

In the first case, the quotient is
[Hausdorff](kolmogorov-quotient-r1.md),
[nodec](kolmogorov-quotient-nodec.md) and of
[countable spread](kolmogorov-quotient-countable-spread.md).
Hence it is [countable](martin-nodec-countable-spread-hausdorff-countable.md).

In the other cases two distinct closed points admit disjoint open
neighbourhoods. By the [description of the classes](nodec-nonclosed-classes.md),
the closed points form a Hausdorff subspace and the other points
lie in open indistinguishability classes. The subspace of closed
points inherits the nodec property and countable spread, so is
[countable](martin-nodec-countable-spread-hausdorff-countable.md).
There are only countably many open classes since a set choosing
one point from each is discrete. $\blacksquare$
