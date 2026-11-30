---
name: An open extension is countably paracompact
kind: transfer
operator: open-extension
clauses:
  - [result.countably-paracompact]
status: lean
lean: TopologyByExample.OpenExtension.countablyParacompactSpace
---
## Statement

$X^{\triangledown}$ is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Some member of a countable open cover contains $p$, so it is the whole space. The cover $\{X^{\triangledown}\}$ is a locally finite open refinement. $\blacksquare$
