---
name: Point-countable regions obstruct strong star-Lindelöfness
kind: general
concerns: {properties: [strongly-star-lindelof, countable-chain-condition]}
status: lean
lean: TopologyByExample.PrefixLayers.Diagram.not_strongly_star
---
## Statement

In the [binary layer construction](binary-layers-compact.md), suppose
$I$ is uncountable and $\{i:x\in V_i\}$ is countable for every $x\in K$.
The space is not [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).
Compactness of $K$ is unnecessary.

## Proof

Cover the space by the union of the layers as one open set, together
with the individual $W(i,0)$. A tip belongs to just one of these
neighbourhoods, and a layer point belongs to at most countably many.
Thus any countable set misses some $W(i,0)$. Its star misses $p_i$. $\blacksquare$
