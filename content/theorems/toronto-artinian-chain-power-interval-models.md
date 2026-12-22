---
name: Toronto chains between the continuum and its power set under CH
kind: general
concerns: {properties: [artinian, t0, hereditarily-connected, toronto, lindelof, cardinality-at-most-c, cardinality-less-than-2-to-c]}
axioms: [ch, power-continuum-at-least-aleph-omega]
status: lean
lean: TopologyByExample.LowerOrdinal.power_interval_models
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md) and
[$\aleph_\omega\le 2^{\mathfrak c}$](../axioms/power-continuum-at-least-aleph-omega.md).
There are both Lindelöf and non-Lindelöf
[Toronto](../properties/toronto.md), [hereditarily connected](../properties/hereditarily-connected.md)
[Artinian](../properties/artinian.md) T₀ spaces $X$ with
$\mathfrak c<|X|<2^{\mathfrak c}$.

## Proof

König's theorem gives $2^{\mathfrak c}$ cofinality greater than
$\mathfrak c$. Consequently $\aleph_\omega$, which has countable
cofinality, is strictly below $2^{\mathfrak c}$. Since
$\mathfrak c=\aleph_1$, both $\aleph_2$ and $\aleph_\omega$ lie
in the required interval. Give their initial ordinals the lower
topology. By the [cofinality criterion](toronto-artinian-chain-cardinal.md)
both are Toronto spaces of the indicated kind, and exactly the
second is Lindelöf. $\blacksquare$
