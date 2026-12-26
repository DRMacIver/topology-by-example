---
name: Homology over a commutative ring
order: 2
status: lean
lean: TopologyByExample.QuaternionPlane.homology
---
## Statement

Let $R$ be a commutative ring. For $n>0$,
$$
H_n(\mathbb{HP}^2;R)\cong
\begin{cases}
R & n=4,8,\\
0 & \text{otherwise}.
\end{cases}
$$

## Proof

Use the [open cover by the eight-cell and the punctured plane](../simply-connected.md).
The first set is contractible and the second has the homotopy type of
$S^4$. Their intersection retracts by deformation onto $S^7$.
The [Mayer–Vietoris calculation](../../../theorems/mayer-vietoris-disjoint-degrees.md)
therefore leaves the degree-four generator in place and supplies
one further generator in degree eight. $\blacksquare$
