---
name: Linear orders with the Scott topology, finitely many orbits and a generic point are finite
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, finitely-many-orbits, scott, has-generic-point]
conclusion: finite
status: lean
lean: TopologyByExample.ChainSpace.finite_of_hasGenericPoint
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md), [T₀](../properties/t0.md) space with [finitely many
homeomorphism orbits](../properties/finitely-many-orbits.md), the [Scott
topology](../properties/scott.md) and a [generic point](../properties/has-generic-point.md) is
[finite](../properties/finite.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md). The generic point is the greatest element $m$. It is
fixed by every automorphism. By the Scott topology, [every element other than a least one has
an immediate predecessor](alexandrov-chain-scott-iff-predecessors.md). An automorphism that
fixes a point also fixes its immediate predecessor. Write $p(x)$ for the immediate predecessor
of $x$, when it exists. So the points $m,p(m),p(p(m)),\dots$ obtained by taking immediate
predecessors, for as long as these exist, are all fixed. Each is an orbit, so there are
finitely many. The last of them has no immediate predecessor, so it is the least element of
$X$. No element lies strictly between consecutive ones, so they are all the elements of $X$.
$\blacksquare$
