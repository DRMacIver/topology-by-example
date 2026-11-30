---
name: The open extension of a nonempty space is not completely metrizable
kind: transfer
operator: open-extension
clauses:
  - [~result.completely-metrizable]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_isCompletelyMetrizableSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [completely metrizable](../properties/completely-metrizable.md).

## Proof

Completely metrizable spaces are metrizable, and $X^{\triangledown}$ is not, by the theorem that [the open extension of a nonempty space is not metrizable](open-extension-not-metrizable.md). $\blacksquare$
