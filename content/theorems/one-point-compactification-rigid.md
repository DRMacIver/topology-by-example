---
name: Rigidity descends from the one-point compactification
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.rigid, arg1.rigid]
status: lean
lean: TopologyByExample.HomeoGroups.ExtendsAction.rigid
lean_proof: "(TopologyByExample.HomeoGroups.onePointExtension X).rigid"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$
is [rigid](../properties/rigid.md), then so is $X$.

## Proof

Extend each homeomorphism of $X$ by fixing $\infty$. This gives a
homeomorphism since both the map and its inverse preserve open sets
of $X$ and closed compact subsets of $X$.

If every such extension is the identity, its restriction to the copy
of $X$ is also the identity. $\blacksquare$
