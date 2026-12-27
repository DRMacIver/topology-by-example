---
name: "Local second countability gives local countable $k$-networks"
kind: implication
hypotheses: [locally-second-countable]
conclusion: locally-countable-k-network
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.kNetwork
---
## Statement

If $X$ is [locally second countable](../properties/locally-second-countable.md), then $X$ [locally has a countable $k$-network](../properties/locally-countable-k-network.md).

## Proof

At each point take a second countable neighbourhood. A countable base
for it is also a $k$-network. Indeed, if a compact set lies inside an
open set, the basic open sets inside the open set cover the compact
set, so finitely many suffice. $\blacksquare$
