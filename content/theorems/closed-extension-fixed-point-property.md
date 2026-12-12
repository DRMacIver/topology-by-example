---
name: The closed extension of a T₁ space has the fixed-point property
kind: transfer
operator: closed-extension
clauses:
- - ~arg1.t1
  - result.fixed-point-property
status: lean
lean: TopologyByExample.ClosedExtension.fixedPointProperty
lean_proof: fun h ↦ let _ := h; TopologyByExample.ClosedExtension.fixedPointProperty
---
## Statement

If $X$ is [T₁](../properties/t1.md), then its [closed extension](../operators/closed-extension.md)
$X^+$ has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $p$ be the added point. Suppose a continuous self-map $f$ sends $p$ to
$a \in X$. The singleton $\{a\}$ is closed in $X$, hence also in the
extension. Its inverse image is a closed set containing $p$, so it is the
entire extension. Thus $f$ fixes $a$. Otherwise $f$ fixes $p$. $\blacksquare$
