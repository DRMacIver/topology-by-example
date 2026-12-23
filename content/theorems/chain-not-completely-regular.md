---
name: Chains along thick families are not completely regular
kind: general
concerns:
  properties: [completely-regular, functionally-hausdorff]
status: lean
lean: TopologyByExample.JonesChain.not_separation
---
## Statement

Let $C_A(Z)$ be a [chain](../glossary/chain-along-thick-family.md).

1. If there is at least one apex, then $C_A(Z)$ is not [completely regular](../properties/completely-regular.md).
2. If $A=\{-\infty,+\infty\}$, then $C_A(Z)$ is not [functionally Hausdorff](../properties/functionally-hausdorff.md).

## Proof

By the theorem on [real functions on chains](chain-real-functions.md), a continuous real function on $C_A(Z)$ has one value $c$ at all apices and at uncountably many points of the copy $Z_0$. This gives (2). The copy $Z_0$ is [closed](chain-closed-copies.md) and contains no apex. So there is no continuous function with the value $0$ at an apex and the value $1$ on $Z_0$. This gives (1). $\blacksquare$
