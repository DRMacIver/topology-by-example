---
name: "Double-power-continuum indiscrete product is pseudonormal"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [result.pseudonormal]
status: lean
lean: TopologyByExample.IndiscreteSuperProd.pseudonormal
---
## Statement

For every topological space $X$, the [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ is
[pseudonormal](../properties/pseudonormal.md).

## Proof

Every closed subset $C$ of $X \times I_{2^{2^{\mathfrak{c}}}}$ is saturated along the uncountable indiscrete factor:
if $(x, i) \in C$, then the entire uncountable fibre $\{x\} \times I$ lies in $C$.
Hence the only countable closed subset of $X \times I_{2^{2^{\mathfrak{c}}}}$ is $\emptyset$, which is trivially
separated from every disjoint closed set by $\emptyset$ and $X \times I_{2^{2^{\mathfrak{c}}}}$. $\blacksquare$
