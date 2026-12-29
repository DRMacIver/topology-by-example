---
name: '$k$-networks on Lindelöf neighbourhoods'
kind: implication
hypotheses: [locally-lindelof, sigma-locally-finite-k-network]
conclusion: locally-countable-k-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.locallyCountable
---
## Statement

A [locally Lindelöf](../properties/locally-lindelof.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
[locally has a countable $k$-network](../properties/locally-countable-k-network.md).

## Proof

Take a Lindelöf neighbourhood $S$ of any point. Suppose a compact
subset $K$ of $S$ lies in $S\cap U$ for an open set $U$ of the
ambient space. Since $K$ is compact in the ambient space, finitely
many members of the $k$-network cover $K$ inside $U$. Their traces
on $S$ cover $K$ inside $S\cap U$.

Taking traces also preserves local finiteness, by restricting
neighbourhoods to $S$. The resulting σ-locally finite $k$-network
[is countable](sigma-locally-finite-k-network-lindelof-implies-countable-k-network.md)
because $S$ is Lindelöf. $\blacksquare$
