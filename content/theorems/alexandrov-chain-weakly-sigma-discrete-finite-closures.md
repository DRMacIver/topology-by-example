---
name: "Finite point closures in a weakly σ-discrete Alexandrov chain"
kind: general
concerns: {properties: [t0, hereditarily-connected, alexandrov, weakly-sigma-discrete]}
status: lean
lean: TopologyByExample.ChainSpace.finite_closure_of_weaklySigmaDiscrete
---
## Statement

Let $X$ be a [$T_0$](../properties/t0.md),
[hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md) space. If $X$ is
[weakly σ-discrete](../properties/weakly-sigma-discrete.md),
then every singleton in $X$ has finite closure.

## Proof

In the [specialization order](alexandrov-chain-linear-order.md)
$x\le y$ means $x\in\overline{\{y\}}$. This order is linear.
The [rank](weakly-sigma-discrete-specialization-rank.md)
$r:X\to\mathbb N$ is strictly increasing and therefore injective.
For each $y\in X$ it maps $\overline{\{y\}}$ into the finite
set $\{0,\ldots,r(y)\}$. $\blacksquare$
