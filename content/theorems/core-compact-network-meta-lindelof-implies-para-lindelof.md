---
name: Core-compact meta-Lindelöf spaces with a σ-locally finite network are para-Lindelöf
kind: implication
hypotheses: [core-compact, sigma-locally-finite-network, meta-lindelof]
conclusion: para-lindelof
status: lean
lean: TopologyByExample.paraLindelof_of_coreCompact_network
---
## Statement

A [core-compact](../properties/core-compact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [para-Lindelöf](../properties/para-lindelof.md).

## Proof

Take a point-countable open refinement $\mathcal V$ of a given open cover.
Each point has a [separable neighbourhood](core-compact-sigma-locally-finite-network-implies-countable-tightness.md)
$N$. Choose a countable dense subset $D$ of $N$. Every member of
$\mathcal V$ meeting $N$ meets $D$, and each point of $D$ lies in only
countably many members. Hence $\mathcal V$ is locally countable. $\blacksquare$
