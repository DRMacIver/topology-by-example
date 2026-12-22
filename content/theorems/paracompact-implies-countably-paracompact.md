---
name: Paracompact spaces are countably paracompact
kind: implication
hypotheses: [paracompact]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.CountablyParacompactSpace.of_paracompactSpace
cross_ids:
  pi-base: [T000015]
---
## Statement

Every [paracompact](../properties/paracompact.md) space is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

A countable open cover is in particular an open cover, so it has a locally
finite open refinement. $\blacksquare$
