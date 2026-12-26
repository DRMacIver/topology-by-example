---
name: Injectivity after deleting a cell from a manifold with a top class
kind: general
concerns: {properties: [topological-manifold, connected, rationally-acyclic]}
status: lean
lean: TopologyByExample.CWComplexes.CellAttach.injective_of_top
---
## Statement

Let $X$ be a connected Hausdorff space locally homeomorphic to
$\mathbb R^d$, $d\ge2$, obtained by attaching one $d$-cell to a
closed subspace $A$. Let $F$ be a field with $H_d(X;F)\ne0$.
For every $j>0$, inclusion induces an injection
$$
H_j(A;F)\longrightarrow H_j(X;F).
$$

## Proof

Use the [open cover](deleting-cell-homology-onto.md) by the
punctured space $U$ and the open cell $V$. The top homology of
$U$ [vanishes](manifold-punctured-top.md) and $V$ is contractible.
Thus the Mayer–Vietoris boundary
$$
H_d(X;F)\longrightarrow H_{d-1}(U\cap V;F)
$$
is injective. Its source is nonzero and its target is a line,
by the homotopy equivalence $U\cap V\simeq S^{d-1}$. It is
therefore surjective. In every other positive degree the
homology of the overlap vanishes. Exactness now gives injectivity
of $H_j(U;F)\to H_j(X;F)$ for every $j>0$, and $U$ retracts by
deformation onto $A$. $\blacksquare$
