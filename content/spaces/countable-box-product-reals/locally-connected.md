---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_locallyConnected
---
## Proof

Suppose the connected component of zero were open. It would contain an open box about zero, and hence a sequence $t$ with every $t_n$ nonzero. Rescaling coordinate $n$ by $n/t_n$ is continuous. The inverse image of the [clopen set of bounded sequences](connected.md) is therefore clopen; it contains zero but excludes $t$, whose image is the unbounded sequence $(n)$. This separates two points of the component, a contradiction.
