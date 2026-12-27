---
name: 'Normal nodec spaces are countably paracompact'
kind: implication
hypotheses: [normal, nodec]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.NodecSpace.countablyParacompact
---
## Statement

Every [normal](../properties/normal.md) [nodec](../properties/nodec.md)
space is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Any countable open cover admits an open refinement consisting of
[two families, each pairwise disjoint](normal-nodec-countable-open-covers.md).
Every point is in at most two members of the refinement, giving
[countable metacompactness](../properties/countably-metacompact.md).
In a normal space this [implies countable paracompactness](normal-countably-metacompact-implies-countably-paracompact.md). $\blacksquare$
