---
name: KC spaces are coherent
kind: implication
hypotheses: [kc-space]
conclusion: coherent
status: lean
lean: TopologyByExample.coherentSpace_of_kcSpace
---
## Statement

Every [KC](../properties/kc-space.md) space is [coherent](../properties/coherent.md).

## Proof

Let $X$ be a KC space and let $K_1, K_2 \subseteq X$ be compact saturated subsets. Because $X$ is KC, $K_2$ is closed in $X$. Thus $K_1 \cap K_2$ is a closed subset of the compact set $K_1$, and is therefore compact. $\blacksquare$
