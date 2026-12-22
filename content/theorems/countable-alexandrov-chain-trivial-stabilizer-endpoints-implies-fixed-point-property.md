---
name: Countable linear orders with a trivial stabilizer and both endpoints have the fixed-point property
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, countable, finitely-many-orbits, ~nontrivial-point-stabilizers, compact, has-generic-point]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.ChainSpace.fixedPointProperty_of_trivial_stabiliser
---
## Statement

Let $X$ be a [compact](../properties/compact.md), [countable](../properties/countable.md),
[hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md), [T₀](../properties/t0.md) space with [finitely many
homeomorphism orbits](../properties/finitely-many-orbits.md) and a [generic
point](../properties/has-generic-point.md) in which [some point is fixed by no homeomorphism
other than the identity](../properties/nontrivial-point-stabilizers.md). Then $X$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md), and its homeomorphisms are the automorphisms of the
order. So [$X$ is finite or consists of a convex copy of $\mathbb{Z}$ and finitely many further
points](countable-linear-order-trivial-stabiliser.md). The generic point is the greatest
element. Finitely many of the open sets $\{y:y\ge x\}$ with $x\in X$ cover $X$, so $X$ has a
least element.

*Every nonempty subset $A$ of $X$ has a least upper bound.* If $A$ has a greatest element, in
particular if $A$ is finite, that element is the least upper bound. Otherwise $X$ is infinite.
Let $Z$ be the convex copy of $\mathbb{Z}$. Finitely many points lie above and below $Z$. As
$A$ has no greatest element, it has no points above $Z$, and $A\cap Z$ is infinite and
unbounded above in $Z$. So the upper bounds of $A$ are the points above $Z$. There are finitely
many, and at least one, the greatest element of $X$. The least of them is the least upper
bound.

Let $f\colon X\to X$ be continuous, that is, monotone. The set $A=\{x:x\le f(x)\}$ contains the
least element of $X$. Let $u$ be its least upper bound. For $x\in A$ we have
$x\le f(x)\le f(u)$, so $u\le f(u)$. Then $f(u)\le f(f(u))$, so $f(u)\in A$ and $f(u)\le u$.
Hence $f(u)=u$. $\blacksquare$
