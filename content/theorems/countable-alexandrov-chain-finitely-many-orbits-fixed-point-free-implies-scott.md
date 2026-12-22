---
name: Countable linear orders with a countable homeomorphism group, finitely many orbits and a homeomorphism without fixed points have the Scott topology
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, countable, countable-homeomorphism-group, finitely-many-orbits, ~homeomorphism-fixed-point-property]
conclusion: scott
status: lean
lean: TopologyByExample.ChainSpace.scottTopologySpace_of_countable
---
## Statement

If a [countable](../properties/countable.md), [hereditarily
connected](../properties/hereditarily-connected.md), [Alexandrov](../properties/alexandrov.md),
[T₀](../properties/t0.md) space has a [countable homeomorphism
group](../properties/countable-homeomorphism-group.md) and [finitely many homeomorphism
orbits](../properties/finitely-many-orbits.md) but not the [homeomorphism fixed-point
property](../properties/homeomorphism-fixed-point-property.md), then it has the [Scott
topology](../properties/scott.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md). Its homeomorphisms are the automorphisms of the order.
Let $x\in X$. Some automorphism moves $x$, and it or its inverse gives an automorphism $k$ with
$k(x)<x$.

*The interval $[k(x),x]$ is finite.* Let $O$ be an orbit with a point $c$ in this interval.
Then $k(c)\le k(x)$ and $x\le k^{-1}(c)$, so $O\cap[k(x),x]$ lies between two points of $O$. It
is finite, since [finitely many points of an orbit lie between any two of its
points](countable-linear-order-orbit-intervals.md). There are finitely many orbits.

So $x$ has an immediate predecessor. This holds for every $x$, which [gives the Scott
topology](alexandrov-chain-scott-iff-predecessors.md). $\blacksquare$
