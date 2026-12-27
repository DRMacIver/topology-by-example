---
property: countable-chain-condition
when: [many-isolated]
value: false
status: lean
lean: TopologyByExample.IncidentTwins.Graph.not_ccc
lean_proof: 'TopologyByExample.IncidentTwins.Graph.not_ccc G h_many_isolated'
---
If the countable chain condition held, the open singletons would
be countable in number. In particular there would be only countably
many vertices and therefore only countably many anchors incident
to their edges. All other isolated points of $K$ are still isolated
in $X$ by the [tail rule](../results/tails.md), contradicting the
$\mathfrak c$ isolated points in $K$. $\blacksquare$
