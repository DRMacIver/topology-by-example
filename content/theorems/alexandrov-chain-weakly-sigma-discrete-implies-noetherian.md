---
name: "Weakly σ-discrete Alexandrov chains are Noetherian"
kind: implication
hypotheses: [t0, hereditarily-connected, alexandrov, weakly-sigma-discrete]
conclusion: noetherian
status: lean
lean: TopologyByExample.ChainSpace.noetherian_of_weaklySigmaDiscrete
---
## Statement

Let $X$ be a [$T_0$](../properties/t0.md),
[hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md) space. If $X$ is
[weakly σ-discrete](../properties/weakly-sigma-discrete.md),
then $X$ is [Noetherian](../properties/noetherian.md).

## Proof

In the [specialization order](alexandrov-chain-linear-order.md)
$x\le y$ means $x\in\overline{\{y\}}$. This order is linear.
The [rank](weakly-sigma-discrete-specialization-rank.md)
$r:X\to\mathbb N$ is strictly increasing. Every nonempty
subset therefore has a least element, obtained by choosing a
point of least rank. In any open cover of that subset, a member
containing the least element covers the whole subset, since open
sets are upper sets. Thus every subset is compact. $\blacksquare$
