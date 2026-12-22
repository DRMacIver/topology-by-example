---
name: Cardinal intervals for Toronto spaces on well-orders
kind: general
concerns: {properties: [toronto, artinian, hereditarily-connected, t0, lindelof]}
status: lean
lean: TopologyByExample.LowerOrdinal.toronto_intervals
---
## Statement

Let $\alpha$ be an ordinal and $\lambda$ a cardinal. Consider
[Toronto](../properties/toronto.md), [Artinian](../properties/artinian.md),
[hereditarily connected](../properties/hereditarily-connected.md)
[T₀](../properties/t0.md) spaces $X$ satisfying
$\aleph_\alpha<|X|<\lambda$.

* Such a space failing the [Lindelöf property](../properties/lindelof.md)
  exists exactly when $\aleph_{\alpha+1}<\lambda$.
* Such a Lindelöf space exists exactly when
  $\aleph_{\alpha+\omega}<\lambda$.

## Proof

By the [cofinality criterion](toronto-artinian-chain-cardinal.md), every
infinite cardinal is possible, and the Lindelöf cardinals are precisely
those of countable cofinality.

The first cardinal above $\aleph_\alpha$ is $\aleph_{\alpha+1}$, which
is regular and uncountable. The first cardinal of countable cofinality
above $\aleph_\alpha$ is $\aleph_{\alpha+\omega}$. Indeed, the cardinals
$\aleph_{\alpha+n}$ for positive integers $n$ are regular and uncountable,
and increase to $\aleph_{\alpha+\omega}$. These two least choices give
the stated strict upper bounds. $\blacksquare$
