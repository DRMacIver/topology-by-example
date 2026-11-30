---
name: An open extension is pseudocompact
kind: transfer
operator: open-extension
clauses:
  - [result.pseudocompact]
status: lean
lean: TopologyByExample.OpenExtension.pseudocompactSpace
---
## Statement

$X^{\triangledown}$ is [pseudocompact](../properties/pseudocompact.md).

## Proof

Every continuous real function on $X^{\triangledown}$ is constant, by the theorem that [the open extension is strongly connected](open-extension-strongly-connected.md), so it is bounded. $\blacksquare$
