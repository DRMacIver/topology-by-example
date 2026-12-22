---
name: "The asymmetric suspension of a nonempty space is not T₁"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [~result.t1]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.DecoratedSuspension.not_t1Space
---
## Statement

If $X$ is nonempty, then [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is not [T₁](../properties/t1.md).

## Proof

Choose $x \in X$, which is possible since $X$ is nonempty. Every open set containing $p$
contains $x$, so $\{x\}$ is not closed in $S_{\mathrm{asym}}(X)$. $\blacksquare$
