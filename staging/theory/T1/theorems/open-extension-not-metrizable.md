---
name: The open extension of a nonempty space is not metrizable
kind: transfer
operator: open-extension
clauses:
  - [~result.metrizable]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_metrizableSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [metrizable](../properties/metrizable.md).

## Proof

Metrizable spaces are Hausdorff, and $X^{\triangledown}$ is not, by the theorem that [the open extension of a nonempty space is not Hausdorff](open-extension-not-t2.md). $\blacksquare$
