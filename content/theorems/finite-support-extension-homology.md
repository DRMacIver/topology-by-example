---
name: The inclusion in a finite support extension is injective on homology under local contractibility conditions
kind: general
concerns:
  operators: [finite-support-extension]
  properties: [path-connected, normal, t1, lc, torsion-free-homology, finitely-generated-homology]
status: lean
lean: TopologyByExample.FiniteSupportExtension.injective
---
## Statement

Let $X$ be a nonempty [path connected](../properties/path-connected.md)
[normal](../properties/normal.md) [$T_1$](../properties/t1.md)
[$LC$](../properties/lc.md) space. The inclusion of $X$ into its
[finite support extension](../operators/finite-support-extension.md)
$F(X)$ induces an injection on singular homology in every degree over
every commutative ring.

## Proof

Fix $b\in X$. A compact subset $K\subseteq F(X)$ meets
[only finitely many vertices](finite-support-extension-compact-subsets.md).
Choose a map $f:X\to X$ homotopic to the identity that
[collapses the union of their supports to $b$](finite-set-collapse-by-homotopy.md).

Extend $f$ to a function $r:F(X)\to X$ taking every vertex to $b$.
It is continuous on $K$ at original points since $X$ is open. For
an open neighbourhood $U$ of $b$, the points with support contained
in $f^{-1}(U)$ form an open set containing every vertex of $K$.
The entire set maps into $U$, so $r$ is continuous on $K$ at its
vertices too. The [compact subset criterion](homology-injection-by-compact-subsets.md)
now gives the injection. $\blacksquare$
