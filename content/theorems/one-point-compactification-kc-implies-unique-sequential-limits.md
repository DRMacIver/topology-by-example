---
name: The one-point compactification of a KC space has unique sequential limits
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.kc-space, result.unique-sequential-limits]
status: lean
lean: TopologyByExample.uniqueSequentialLimitsSpace_onePoint_of_kcSpace
lean_proof: "fun h ↦ @TopologyByExample.uniqueSequentialLimitsSpace_onePoint_of_kcSpace X _ h"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a [KC](../properties/kc-space.md) space has [unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

If a sequence converges to $x\in X$, a tail lies in the open subspace $X$. Within $X$ its limit is unique because $X$ is KC. The range of that tail together with $x$ is compact and hence closed in $X$. Its complement in $X^*$ is therefore a neighbourhood of infinity missing the entire tail. $\blacksquare$
