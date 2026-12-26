---
name: The fundamental group is a direct power
status: lean
lean: TopologyByExample.BlowUp.CoverExample.pi
order: 2
---
## Statement

For every $z\in C_r$ and $x\in U$,
$$
\pi_1(C_r,z)\cong\pi_1(U,x)^{r+9}.
$$

## Proof

The power $U^k$ is compact, connected and homogeneous since
the small cover is [compact](../../../spaces/rationally-acyclic-small-cover/compact.md),
[connected](../../../spaces/rationally-acyclic-small-cover/connected.md)
and [homogeneous](../../../spaces/rationally-acyclic-small-cover/homogeneous.md).
For homogeneity take the product of homeomorphisms carrying the
individual coordinates to their targets.

By the [free product formula](../../../theorems/face-pair-sum-group.md)
the additional free factor in $\pi_1(C_r,z)$ is the group of
$|D|$. This [suspension](../../manifold-products/values/connected.md)
is [simply connected](../../../spaces/suspended-projective-plane/simply-connected.md),
so the free factor is trivial. Use the
[product formula](../../../theorems/fundamental-group-product.md)
at the constant tuple with value $x$ to obtain the stated group.
$\blacksquare$
