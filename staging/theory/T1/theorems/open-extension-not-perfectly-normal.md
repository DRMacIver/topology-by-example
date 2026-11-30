---
name: The open extension of a nonempty space is not perfectly normal
kind: transfer
operator: open-extension
clauses:
  - [~result.perfectly-normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_perfectlyNormalSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [perfectly normal](../properties/perfectly-normal.md).

## Proof

The set $\{p\}$ is closed, since its complement $X$ is open. Every open set containing $p$ is $X^{\triangledown}$, so every intersection of open sets containing $p$ is $X^{\triangledown}$, which is not $\{p\}$ because $X$ is nonempty. So $\{p\}$ is a closed set that is not a $G_\delta$ set. $\blacksquare$
