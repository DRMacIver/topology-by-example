---
name: An open extension is weakly locally compact
kind: transfer
operator: open-extension
clauses:
  - [result.weakly-locally-compact]
status: lean
lean: TopologyByExample.OpenExtension.weaklyLocallyCompactSpace
---
## Statement

$X^{\triangledown}$ is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

The space is [compact](open-extension-compact.md), so the whole space is a compact neighbourhood of each point. $\blacksquare$
