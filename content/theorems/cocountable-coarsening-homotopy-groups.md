---
name: Homotopy groups of a cocountable coarsening
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, metrizable, aspherical, finite-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.CocountableAt.homotopyMulEquiv
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). For every $x\in X$ and every
$n\ge 1$, the identity to the
[cocountable coarsening](../operators/cocountable-coarsening.md)
induces an isomorphism
$$\pi_n(X,x)\cong\pi_n(\mathcal{C}(X),x).$$

## Proof

Represent a class by a map of the $n$-cube sending its boundary to $x$.
Both the cube and its product with the unit interval are metrizable,
hence sequential. Thus [the same maps are continuous](cocountable-coarsening-maps.md)
in both topologies, for the representatives and for the homotopies
fixing the boundary. The bijection on classes respects multiplication
because concatenation uses the same two half-cubes. $\blacksquare$
