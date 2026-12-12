---
value: true
status: lean
lean: TopologyByExample.GraphProducts.ThreeSphere.homology
---
Write $G$ for the figure-eight. The sphere splitting
$$H_n(G\times S^3;\mathbb Z)\cong H_n(G;\mathbb Z)\oplus H_{n-3}(G;\mathbb Z)$$
gives a direct sum of two [torsion-free groups](../figure-eight/torsion-free-homology.md),
where a group in negative degree means zero.

For this splitting, cover the sphere by the complements of opposite
poles. In Mayer–Vietoris the two pieces of the product retract onto
copies of $G$ and the intersection retracts onto $G\times S^2$.
The projections onto $G$ have sections. The kernel of projection in
degree $n$ is thus the kernel for the equator in degree $n-1$.
Iterate down to the two-point sphere, where the kernel is a copy of
the homology of $G$ itself. $\blacksquare$
