---
name: Countable linear orders with a trivial stabilizer, no endpoints and the homeomorphism fixed-point property are finite
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, countable, finitely-many-orbits, ~nontrivial-point-stabilizers, homeomorphism-fixed-point-property, ~compact, ~has-generic-point]
conclusion: finite
status: lean
lean: TopologyByExample.ChainSpace.finite_of_trivial_stabiliser
---
## Statement

Let $X$ be a [countable](../properties/countable.md), [hereditarily
connected](../properties/hereditarily-connected.md), [Alexandrov](../properties/alexandrov.md),
[T₀](../properties/t0.md) space with [finitely many homeomorphism
orbits](../properties/finitely-many-orbits.md) in which [some point is fixed by no
homeomorphism other than the identity](../properties/nontrivial-point-stabilizers.md). If $X$
has the [homeomorphism fixed-point
property](../properties/homeomorphism-fixed-point-property.md), is not
[compact](../properties/compact.md) and has no [generic
point](../properties/has-generic-point.md), then it is [finite](../properties/finite.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md), and its homeomorphisms are the automorphisms of the
order. So [$X$ is finite or consists of a convex copy of $\mathbb{Z}$ and finitely many further
points](countable-linear-order-trivial-stabiliser.md). It has no greatest element, which would
be a generic point. It has no least element, since every open set containing a least element is
$X$, which would make $X$ compact.

Suppose that $X$ is infinite, and let $Z$ be the convex copy of $\mathbb{Z}$. There are
finitely many points above $Z$ and finitely many below. As $X$ has no greatest or least
element, there are none. So $X$ is isomorphic to $\mathbb{Z}$, and $n\mapsto n+1$ is an
automorphism without fixed points, a contradiction. $\blacksquare$
