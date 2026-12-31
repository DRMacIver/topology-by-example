---
name: One-point compactification preserves and reflects countable spread
kind: transfer
operator: one-point-compactification
rule: iff-all
property: countable-spread
status: lean
lean: TopologyByExample.onePoint_countableSpread_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$\alpha(X)$ has [countable spread](../properties/countable-spread.md)
if and only if $X$ has countable spread.

## Proof

Every discrete subspace of $X$ is discrete in $\alpha(X)$.
Conversely, removing the point at infinity from a discrete subspace
of $\alpha(X)$ leaves a discrete subspace of $X$. Adding back one
point preserves countability. $\blacksquare$
