---
name: "Power-continuum indiscrete product is pseudonormal"
kind: transfer
operator: indiscrete-power-prod
clauses:
  - [result.pseudonormal]
status: lean
lean: TopologyByExample.IndiscretePowerProd.pseudonormal
---
## Statement

For every topological space $X$, the [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X \times I_{2^{\mathfrak{c}}}$ is
[pseudonormal](../properties/pseudonormal.md).

## Proof

Every closed subset $C$ of $X \times I_{2^{\mathfrak{c}}}$ is saturated along the uncountable indiscrete factor:
if $(x, i) \in C$, then the entire uncountable fibre $\{x\} \times I$ lies in $C$.
Hence the only countable closed subset of $X \times I_{2^{\mathfrak{c}}}$ is $\emptyset$, which is trivially
separated from every disjoint closed set by $\emptyset$ and $X \times I_{2^{\mathfrak{c}}}$. $\blacksquare$
