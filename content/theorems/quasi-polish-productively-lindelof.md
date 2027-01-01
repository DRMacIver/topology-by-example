---
name: Testing productive Lindelöfness of quasi-Polish spaces on Baire space
kind: general
concerns:
  properties: [quasi-polish, productively-lindelof]
  spaces: [baire-space]
status: lean
lean: TopologyByExample.QuasiPolishSpace.all_productivelyLindelof_iff_products
---
## Statement

Every [quasi-Polish](../properties/quasi-polish.md) space is
[productively Lindelöf](../properties/productively-lindelof.md) if and
only if [Baire space](../spaces/baire-space/index.md)
$\mathbb N^{\mathbb N}$ is productively Lindelöf. Equivalently,
$Y\times\mathbb N^{\mathbb N}$ must be Lindelöf for every Lindelöf
space $Y$, with no separation condition on $Y$.

## Proof

*From Baire space to the whole class.* Suppose $\mathbb N^{\mathbb N}$
is productively Lindelöf. The empty space has empty product with every
space. Each nonempty quasi-Polish space is
[$T_0$](quasi-metrizable-implies-t0.md) and hence a
[continuous image of Baire space](quasi-polish-baire-open-image.md),
and [continuous images preserve productive Lindelöfness](productively-lindelof-continuous-images.md).

*From the whole class to Baire space.* Apply the assertion to Baire
space itself, which is quasi-Polish by the
[open image characterisation](quasi-polish-baire-open-image.md) applied
to the identity. The two orders of the factors give homeomorphic
products by interchanging the coordinates. $\blacksquare$

## Remark

Under the [continuum hypothesis](../axioms/ch.md) both assertions fail.
Every productively Lindelöf space is then
[projectively σ-compact](ch-productively-lindelof-implies-projectively-sigma-compact.md).
For a separable metrizable space this
[implies σ-compactness](projectively-sigma-compact-separable-metrizable-implies-sigma-compact.md).
Baire space is separable and metrizable, but its
[σ-compactness would imply compactness of $\mathbb N$](countable-power-sigma-compact.md).
