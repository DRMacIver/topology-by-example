---
name: "Double-power-continuum indiscrete product is injectively path connected iff the space is path connected"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~arg1.path-connected, result.injectively-path-connected]
  - [~result.injectively-path-connected, arg1.path-connected]
status: lean
lean: TopologyByExample.IndiscreteSuperProd.arc_iff_path_clause
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ is [injectively path connected](../properties/injectively-path-connected.md) if and only if $X$ is [path connected](../properties/path-connected.md).

## Proof

Injective path connectedness implies path connectedness, which reflects to $X$. Conversely, any path $\gamma : [0,1] \to X$ can be paired with an injective map $[0,1] \to I$ matching the chosen endpoints in the indiscrete factor of cardinality at least $\mathfrak{c}$, which is automatically continuous. $\blacksquare$
