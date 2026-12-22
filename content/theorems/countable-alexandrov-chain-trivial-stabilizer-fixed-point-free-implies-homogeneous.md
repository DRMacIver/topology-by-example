---
name: Countable linear orders with a trivial stabilizer and a homeomorphism without fixed points are homogeneous
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, countable, finitely-many-orbits, ~nontrivial-point-stabilizers, ~homeomorphism-fixed-point-property]
conclusion: homogeneous
status: lean
lean: TopologyByExample.ChainSpace.homogeneousSpace_of_trivial_stabiliser
---
## Statement

Let $X$ be a [countable](../properties/countable.md), [hereditarily
connected](../properties/hereditarily-connected.md), [Alexandrov](../properties/alexandrov.md),
[T₀](../properties/t0.md) space with [finitely many homeomorphism
orbits](../properties/finitely-many-orbits.md) in which [some point is fixed by no
homeomorphism other than the identity](../properties/nontrivial-point-stabilizers.md). If $X$
does not have the [homeomorphism fixed-point
property](../properties/homeomorphism-fixed-point-property.md), then it is
[homogeneous](../properties/homogeneous.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md), and its homeomorphisms are the automorphisms of the
order. So [$X$ is finite or consists of a convex copy of $\mathbb{Z}$ and finitely many further
points](countable-linear-order-trivial-stabiliser.md). By hypothesis some automorphism has no
fixed point.

The space is not empty, since it contains the point in the hypothesis. The only automorphism of
a finite linear order is the identity, so $X$ is infinite. Let $Z$ be the convex copy of
$\mathbb{Z}$. If there are points above $Z$, there are finitely many of them, so there is a
greatest element of $X$. It is fixed by every automorphism, a contradiction. In the same way
there are no points below $Z$. So $X$ is isomorphic to $\mathbb{Z}$, whose translations carry
any point to any other. $\blacksquare$
