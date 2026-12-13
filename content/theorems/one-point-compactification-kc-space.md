---
name: If a one-point compactification is KC, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.kc-space, arg1.kc-space]
status: lean
lean: TopologyByExample.CoreOnePointTransfers.kcSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.CoreOnePointTransfers.kcSpace_of_onePoint"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$ is a
[KC space](../properties/kc-space.md), then so is $X$.

## Proof

Let $K \subseteq X$ be compact. Its image under the continuous inclusion $X \hookrightarrow X^*$
is compact in $X^*$ and therefore closed in $X^*$, since $X^*$ is KC. Its preimage in $X$, which
is $K$ itself, is therefore closed in $X$. $\blacksquare$
