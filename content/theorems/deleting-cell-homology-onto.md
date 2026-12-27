---
name: Representing homology classes outside an open cell
kind: general
concerns: {properties: [t2, cw-complex, acyclic]}
status: lean
lean: TopologyByExample.CWComplexes.CellAttach.surjective_of_ne
---
## Statement

Let $X$ be Hausdorff and obtained from a closed subspace $A$
by attaching one $d$-cell, $d\ge2$. For a commutative ring $R$
and every $j>0$ with $j\ne d$, the map
$$
H_j(A;R)\longrightarrow H_j(X;R)
$$
induced by inclusion is surjective.

## Proof

Let $U$ be $X$ minus the centre of the cell, and let $V$ be
the open cell. These open sets cover $X$. The intersection is
a punctured open ball, homotopy equivalent to $S^{d-1}$.
For $j>1$ with $j\ne d$ the group $H_{j-1}(U\cap V;R)$ vanishes.
For $j=1$ the map $H_0(U\cap V;R)\to H_0(V;R)$ is an isomorphism,
since both spaces are nonempty and path connected. In either case
the Mayer–Vietoris boundary out of $H_j(X;R)$ is zero. Since
$V$ is contractible, every class comes from $U$. Radial
deformation of the punctured disk retracts $U$ onto $A$.
$\blacksquare$
