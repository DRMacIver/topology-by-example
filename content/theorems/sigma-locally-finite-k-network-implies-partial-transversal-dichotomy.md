---
name: 'σ-locally finite $k$-networks imply the partial transversal dichotomy'
kind: implication
hypotheses: [sigma-locally-finite-k-network]
conclusion: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.transversal
lean_proof: "(TopologyByExample.SigmaLocallyFiniteKNetwork.transversal (X := X)).2"
---
## Statement

Every space $X$ with a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Restrict the network to any countable subspace $D$. It is still
a $k$-network, since a compact subset of $D$ is compact in $X$ and
an open set in $D$ is the trace of an open set in $X$. Each locally
finite family has only countably many members meeting $D$, as each
point belongs to only finitely many of its members. Thus the nonempty
traces form a countable $k$-network. They give
[countable $cs^*$-character](countable-k-network-cs-star.md) on $D$.
Apply the [countable subspace test](transversal-network-tests.md). $\blacksquare$
