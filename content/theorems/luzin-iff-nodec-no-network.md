---
name: 'A Luzin set exists exactly when some Lindelöf nodec space of countable π-weight has no countable network'
kind: general
concerns:
  properties: [nodec, countable-pi-weight, lindelof, countable-network]
status: lean
lean: TopologyByExample.NodecObstruction.iff_no_network
---
## Statement

[A Luzin set exists](../axioms/exists-luzin-set.md) if and only
if there is a [Lindelöf](../properties/lindelof.md) [nodec](../properties/nodec.md) space of
[countable π-weight](../properties/countable-pi-weight.md)
with no [countable network](../properties/countable-network.md).

## Proof

A Luzin set yields a [Lindelöf nodec refinement](luzin-nodec-refinement.md)
even without a σ-locally finite network. Conversely Lindelöfness
gives [countable extent](lindelof-implies-countable-extent.md).
In the absence of Luzin sets this would give
[a countable network](no-luzin-set-nodec-pi-weight-extent-network.md). $\blacksquare$
