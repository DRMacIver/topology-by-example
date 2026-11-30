---
name: An open extension is paracompact
kind: transfer
operator: open-extension
clauses:
  - [result.paracompact]
status: lean
lean: TopologyByExample.OpenExtension.paracompactSpace
---
## Statement

$X^{\triangledown}$ is [paracompact](../properties/paracompact.md).

## Proof

Some member of an open cover contains $p$, so it is the whole space. The cover $\{X^{\triangledown}\}$ is a locally finite open refinement. $\blacksquare$
