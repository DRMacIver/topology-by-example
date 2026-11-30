---
name: The open extension of a nonempty space is not completely regular
kind: transfer
operator: open-extension
clauses:
  - [~result.completely-regular]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_completelyRegularSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [completely regular](../properties/completely-regular.md).

## Proof

Choose $x \in X$, which is possible since $X$ is nonempty. The set $\{p\}$ is closed and does not contain $x$. Every continuous real function on $X^{\triangledown}$ takes the same value at $x$ and at $p$, since the preimage of any open interval around its value at $p$ is an open set containing $p$, hence $X^{\triangledown}$. So no continuous function separates $x$ from $\{p\}$. $\blacksquare$
