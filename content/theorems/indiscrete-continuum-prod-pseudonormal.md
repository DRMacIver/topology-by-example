---
name: "Continuum indiscrete product is pseudonormal"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [result.pseudonormal]
status: lean
lean: TopologyByExample.IndiscreteContinuumProd.pseudonormal
---
## Statement

For every topological space $X$, the [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ is
[pseudonormal](../properties/pseudonormal.md).

## Proof

Every closed subset $C$ of $X \times I_{\mathfrak{c}}$ is saturated along the uncountable indiscrete factor:
if $(x, i) \in C$, then the entire uncountable fibre $\{x\} \times I$ lies in $C$.
Hence the only countable closed subset of $X \times I_{\mathfrak{c}}$ is $\emptyset$, which is trivially
separated from every disjoint closed set by $\emptyset$ and $X \times I_{\mathfrak{c}}$. $\blacksquare$
