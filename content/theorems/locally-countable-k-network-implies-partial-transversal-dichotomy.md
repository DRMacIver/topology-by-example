---
name: 'Local countable $k$-networks imply the partial transversal dichotomy'
kind: implication
hypotheses: [locally-countable-k-network]
conclusion: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.transversal
lean_proof: "(TopologyByExample.LocallyCountableKNetwork.transversal (X := X)).2"
---
## Statement

Every space $X$ that [locally has a countable $k$-network](../properties/locally-countable-k-network.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

The space has [countable $cs^*$-character](local-countable-k-network-cs-star.md).
So does each subspace. Restrict the network at a point to the
subspace and test it on the given converging set using an ambient
open neighbourhood. The [countable subspace test](transversal-network-tests.md)
applies. $\blacksquare$
