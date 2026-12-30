---
name: The meagre Peng–Wu vector space times the indiscrete real line
construction:
  operator: product
  args: [peng-wu-meagre-vector-space, indiscrete-reals]
forms:
  subject: the meagre Peng–Wu vector space times the indiscrete real line
---
## Definition

Take the [product](../../operators/product.md) of the
[meagre Peng–Wu vector space](../peng-wu-meagre-vector-space/index.md)
$V$ with the [indiscrete real line](../indiscrete-reals/index.md).
The open sets are exactly the sets $U\times\mathbb R$ with $U$ open in $V$.

## Description

The product inherits [perfect normality](../../theorems/product-indiscrete-perfectly-normal.md)
and [hereditary Lindelöfness](../../theorems/product-indiscrete-hereditarily-lindelof.md),
hence the [countable chain condition](../../theorems/hereditarily-lindelof-implies-countable-chain-condition.md).
A countable dense set would [project to one in the first factor](../../theorems/product-separable-first-factor.md),
which is [nonseparable](../peng-wu-meagre-vector-space/separable.md).
Thus [countable dense homogeneity](../../theorems/not-separable-implies-countable-dense-homogeneous.md)
holds vacuously.

Both factors admit [real vector space operations](../../theorems/product-real-tvs-topology.md).
This makes the product
[strongly locally homogeneous](../../theorems/real-tvs-topology-implies-strongly-locally-homogeneous.md)
and [contractible](../../theorems/real-tvs-topology-implies-contractible.md),
hence [rationally acyclic](../../theorems/contractible-implies-rationally-acyclic.md).
Distinct points in the same fibre over $V$ have identical neighbourhoods,
so the product is not $T_1$. It is
[homogeneous](../../theorems/bihomogeneous-implies-homogeneous.md), since
[topological groups are bihomogeneous](../../theorems/admits-topological-group-structure-implies-bihomogeneous.md).
Thus it fails the [van Douwen D property](../../properties/van-douwen-d-space.md)
because a [homogeneous D-space is $T_1$](../../theorems/homogeneous-van-douwen-d-space-implies-t1.md).
