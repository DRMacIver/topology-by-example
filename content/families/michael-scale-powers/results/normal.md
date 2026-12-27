---
name: 'Normality of the product with Baire space'
order: 7
status: lean
lean: TopologyByExample.MichaelScale.Family.normal_iff
---
## Statement

The product $\mathbb N^{\mathbb N}\times M(A)$ is normal exactly when
$M(A)$ is metrizable.

## Proof

*Metrizability of the factor.* If the product is normal, separate
$\mathbb N^{\mathbb N}\times\mathrm{Fin}$ and the
[closed relation](obstruction.md) for the identity by disjoint open
sets $U,V$ respectively. Intersect the sections of $U$ at the points
of a countable dense subset of Baire space. Every finite subset belongs
to the intersection. Each $a\in A$ has a nonempty open section in $V$
and is therefore omitted. Now use the [metric criterion](metric.md).

*Normality of the product.* A product of two metrizable spaces is metrizable. $\blacksquare$
