---
name: Integral homology of the product
status: lean
lean: TopologyByExample.AttachedRay.three_homology
---
## Statement

The integral homology of $Y$ is infinite cyclic in degrees zero and three
and vanishes in every other degree.

## Proof

The [sphere product splitting](../../../theorems/sphere-product-homology.md)
gives
$$
H_n(Y;\mathbb Z)\cong H_n(X;\mathbb Z)\oplus H_{n-3}(X;\mathbb Z),
$$
where a negative subscript denotes zero. The [acyclicity of the ray](../../../families/attached-rays/values/acyclic.md)
makes the first summand infinite cyclic only in degree zero and the second
only in degree three. Each summand vanishes elsewhere. $\blacksquare$
