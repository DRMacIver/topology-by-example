---
name: The open extension of a T₁ space has the fixed-point property
kind: transfer
operator: open-extension
clauses:
- - ~arg1.t1
  - result.fixed-point-property
status: lean
lean: TopologyByExample.OpenExtension.fixedPointProperty
lean_proof: fun h ↦ let _ := h; TopologyByExample.OpenExtension.fixedPointProperty
---
## Statement

If $X$ is [T₁](../properties/t1.md), then its [open extension](../operators/open-extension.md)
$X^{\triangledown}$ has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $p$ be the added point. Suppose a continuous self-map $f$ sends $p$ to
$a \in X$. The set $X$ is open, and its inverse image contains $p$, so that
inverse image is the entire extension. If some $x$ satisfied $f(x) \ne a$,
the open set $X \setminus \{f(x)\}$ would have inverse image containing
$p$ but missing $x$, a contradiction. Hence $f$ is constant with value $a$
and fixes $a$. Otherwise $f$ fixes $p$. $\blacksquare$
