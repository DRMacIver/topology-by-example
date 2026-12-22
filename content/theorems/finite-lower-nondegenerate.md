---
name: Nondegenerate lower Vietoris spaces of finite subsets
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.nondegenerate, result.nondegenerate]
status: lean
lean: instance
lean_proof: "fun _ ↦ inferInstance"
---
## Statement

If $X$ has [at least two points](../properties/nondegenerate.md), so does the space of its nonempty
finite subsets with the [lower Vietoris topology](../operators/finite-lower.md).

## Proof

Distinct points $x$ and $y$ of $X$ give the distinct finite subsets $\{x\}$ and $\{y\}$.
$\blacksquare$
