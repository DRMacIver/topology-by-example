---
name: If a one-point compactification has unique sequential limits, so does the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.unique-sequential-limits, arg1.unique-sequential-limits]
status: lean
lean: TopologyByExample.CoreOnePointTransfers.uniqueSequentialLimitsSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.CoreOnePointTransfers.uniqueSequentialLimitsSpace_of_onePoint"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$ has
[unique sequential limits](../properties/unique-sequential-limits.md), then so does $X$.

## Proof

If a sequence $(x_n)$ in $X$ converges to both $a$ and $b$ in $X$, then its image under the
continuous inclusion $X \hookrightarrow X^*$ converges to both $a$ and $b$ in $X^*$. Since $X^*$
has unique sequential limits and the inclusion is injective, $a = b$. $\blacksquare$
