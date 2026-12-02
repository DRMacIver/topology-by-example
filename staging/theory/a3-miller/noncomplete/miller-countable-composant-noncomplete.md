---
name: Countable composant traces obstruct complete metrizability
kind: general
status: lean
lean: TopologyByExample.MillerPlane.not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
---
## Statement

Let $K$ be the planar bucket-handle continuum in its polygonal
arch representation. Suppose that $S$ is dense in $K$ and that
$S\cap C(p)$ is countable for every composant $C(p)$ of $K$.
Then $S$, with its subspace topology, is not completely metrizable.

## Proof

The central open band of $K$ is the product
$C\times(-1,1)$, where $C$ is the ternary Cantor set. Its
inclusion into $K$ is an open embedding. Each entire vertical
interval $\{x\}\times[-1,1]$ belongs to one composant: the
vertical segment between two of its points is a proper
subcontinuum of $K$, since it misses every fibre with a
different Cantor coordinate.

Suppose that $S$ is completely metrizable. Since $K$ is Hausdorff
and $S$ is dense, $S$ is a
[G-delta subset of $K$](dense-completely-metrizable-gdelta.md).
Its inverse image in $C\times(-1,1)$ is again a dense
$G_\delta$ set. The Cantor set is nonempty compact Hausdorff
and hence Baire. The nonempty open interval $(-1,1)$ is a
second-countable Baire $T_1$ space without isolated points.
There is therefore an
[uncountable vertical section](uncountable-gdelta-product-section.md).
Its image lies in the intersection of $S$ with one composant,
contrary to the assumed countability of that intersection.
$\blacksquare$
