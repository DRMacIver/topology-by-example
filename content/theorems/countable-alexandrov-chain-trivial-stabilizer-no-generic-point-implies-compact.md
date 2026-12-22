---
name: Countable linear orders with a trivial stabilizer, the homeomorphism fixed-point property and no generic point are compact
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, countable, finitely-many-orbits, ~nontrivial-point-stabilizers, homeomorphism-fixed-point-property, ~has-generic-point]
conclusion: compact
status: lean
lean: TopologyByExample.ChainSpace.compactSpace_of_trivial_stabiliser
---
## Statement

Let $X$ be a [countable](../properties/countable.md), [hereditarily
connected](../properties/hereditarily-connected.md), [Alexandrov](../properties/alexandrov.md),
[T₀](../properties/t0.md) space with [finitely many homeomorphism
orbits](../properties/finitely-many-orbits.md) in which [some point is fixed by no
homeomorphism other than the identity](../properties/nontrivial-point-stabilizers.md). If $X$
has the [homeomorphism fixed-point
property](../properties/homeomorphism-fixed-point-property.md) and no [generic
point](../properties/has-generic-point.md), then it is [compact](../properties/compact.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md), and its homeomorphisms are the automorphisms of the
order. So [$X$ is finite or consists of a convex copy of $\mathbb{Z}$ and finitely many further
points](countable-linear-order-trivial-stabiliser.md). A generic point is the same as a
greatest element, so there is none.

If $X$ is finite, it is compact. Otherwise let $Z$ be the convex copy of $\mathbb{Z}$. Finitely
many points lie above $Z$, and the greatest of them would be the greatest element of $X$, so
there are none. If there were also no points below $Z$, then $X$ would be isomorphic to
$\mathbb{Z}$, and $n\mapsto n+1$ would be an automorphism without fixed points. So there are
points below $Z$. There are finitely many, and the least of them is the least element of $X$.
Every open set containing it is $X$, so $X$ is compact. $\blacksquare$
