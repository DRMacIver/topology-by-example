---
name: Cardinality of the supercontinuum power of the naturals
status: lean
lean: TopologyByExample.NaturalsSupercontinuumPower.cardinality
---
## Statement

The cardinality of $\mathbb{N}^{\mathcal{P}(I)}$ is $2^{2^{\mathfrak{c}}}$.

## Proof

Put $\kappa = 2^{\mathfrak{c}}$. Since $2 \le \aleph_0 \le \mathfrak{c}$ and $\aleph_0 \cdot \kappa = \kappa$,
$$
2^\kappa \le \aleph_0^\kappa \le \mathfrak{c}^\kappa = (2^{\aleph_0})^\kappa = 2^{\aleph_0 \cdot \kappa} = 2^\kappa.
$$
$\blacksquare$
