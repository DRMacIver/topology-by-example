---
name: Countable linear orders with a trivial stabilizer and no generic point have the Scott topology
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, countable, finitely-many-orbits, ~nontrivial-point-stabilizers, ~has-generic-point]
conclusion: scott
status: lean
lean: TopologyByExample.ChainSpace.scottTopologySpace_of_trivial_stabiliser
---
## Statement

Let $X$ be a [countable](../properties/countable.md), [hereditarily
connected](../properties/hereditarily-connected.md), [Alexandrov](../properties/alexandrov.md),
[T₀](../properties/t0.md) space with [finitely many homeomorphism
orbits](../properties/finitely-many-orbits.md) in which [some point is fixed by no
homeomorphism other than the identity](../properties/nontrivial-point-stabilizers.md). If $X$
has no [generic point](../properties/has-generic-point.md), then it has the [Scott
topology](../properties/scott.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md), and its homeomorphisms are the automorphisms of the
order. So [$X$ is finite or consists of a convex copy of $\mathbb{Z}$ and finitely many further
points](countable-linear-order-trivial-stabiliser.md). A generic point is the same as a
greatest element, so there is none.

If $X$ is finite, every element other than a least one has an immediate predecessor. Otherwise
let $Z$ be the convex copy of $\mathbb{Z}$. There are no points above $Z$: there are finitely
many, and the greatest of them would be the greatest element of $X$. An element of $Z$ has an
immediate predecessor in $Z$, which is also one in $X$, as $Z$ is convex. Finitely many
elements lie below $Z$, and each of them other than the least has an immediate predecessor. In
both cases [$X$ has the Scott topology](alexandrov-chain-scott-iff-predecessors.md).
$\blacksquare$
