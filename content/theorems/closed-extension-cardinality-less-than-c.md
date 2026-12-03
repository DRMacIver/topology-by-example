---
name: A closed extension preserves cardinality smaller than continuum
kind: transfer
operator: closed-extension
rule: all-implies
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.closedExtension_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.closedExtension_less h1
---
## Statement

The [closed extension](../operators/closed-extension.md) of a space of [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) also has cardinality less than $\mathfrak{c}$.

## Proof

The closed extension adjoins one point, so $|X^+| = |X| + 1$. For any cardinal $\kappa < \mathfrak{c}$, the cardinal $\kappa + 1$ is finite when $\kappa$ is finite and equals $\kappa$ when $\kappa$ is infinite; in either case $\kappa + 1 < \mathfrak{c}$. $\blacksquare$
