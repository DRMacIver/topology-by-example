---
name: Projection kills a cross product of positive second degree
kind: general
concerns: {properties: [torsion-free-homology]}
status: lean
lean: TopologyByExample.Kunneth.fst_cross
---
## Statement

For any spaces $X,Y$ and integral homology classes
$x\in H_i(X)$ and $y\in H_j(Y)$ with $j>0$, the first projection
$\pi\colon X\times Y\to X$ satisfies $\pi_*(x\times y)=0$.

## Proof

Factor $\pi$ through $X\times\{*\}$ by applying the constant map
$c\colon Y\to\{*\}$ in the second factor. By
[naturality of the cross product](integral-cross-product.md),
the first step sends $x\times y$ to $x\times c_*y$.
This is zero since a point has trivial positive-degree homology. $\blacksquare$
