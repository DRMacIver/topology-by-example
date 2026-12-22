---
name: Weakly locally compact meta-Lindelöf spaces with a σ-locally finite network are para-Lindelöf
kind: implication
hypotheses: [weakly-locally-compact, sigma-locally-finite-network, meta-lindelof]
conclusion: para-lindelof
status: lean
lean: TopologyByExample.paraLindelof_of_weaklyLocallyCompact_network
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [para-Lindelöf](../properties/para-lindelof.md).

## Proof

Given an open cover, choose a point-countable open refinement $\mathcal V$.
Fix a point $x$ and a compact neighbourhood $K$ of $x$. Restricting the network
to $K$ preserves local finiteness in each layer. Hence
[$K$ has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md)
and [is separable](countable-network-implies-hereditarily-separable.md).

Let $D$ be a countable dense subset of $K$. Every member of $\mathcal V$
meeting $K$ meets $D$, since its trace on $K$ is relatively open.
Each point of $D$ lies in at most countably many members of $\mathcal V$.
Thus only countably many members meet $K$. $\blacksquare$
