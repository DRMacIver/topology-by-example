---
name: Fixed points on cocountable copies of separable T₁ spaces
kind: transfer
operator: cocountable-copies
clauses:
  - [~arg1.separable, ~arg1.t1, ~arg1.fixed-point-property, result.fixed-point-property]
status: lean
lean: TopologyByExample.CocountableCopies.fixedPoint
lean_proof: "fun hs ht hf ↦ by let := hs; let := ht; let := hf; exact TopologyByExample.CocountableCopies.fixedPoint"
---
## Statement

If a [separable](../properties/separable.md) [$T_1$](../properties/t1.md)
space $X$ has the [fixed-point property](../properties/fixed-point-property.md),
so does its space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md).

## Proof

Let $f:E(X)\to E(X)$ be continuous. Restrict $f$ to the central copy
and [project to $X$](cocountable-copies-projection.md). By separability
the result is continuous, so it fixes some $x$. Either $c(x)$ is fixed
by $f$ or $f(c(x))=s_i(x)$ for some outer index $i$.

In the latter case $s_i(x)$ specialises to $c(x)$, so $f(s_i(x))$
specialises to $s_i(x)$. In particular $f(s_i(x))$ lies in the open
outer copy $i$. This copy is $T_1$, so $f(s_i(x))=s_i(x)$. $\blacksquare$
