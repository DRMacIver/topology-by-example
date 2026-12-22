---
name: Common annihilator for odd-degree classes from abelian torsion
kind: general
concerns:
  properties: [aspherical, abelian-fundamental-group, finitely-generated-fundamental-group, torsion-free-fundamental-group, torsion-free-homology]
status: lean
lean: TopologyByExample.AveragedCones.odd_torsion_of_abelian
---
## Statement

Let $X$ be [aspherical](../properties/aspherical.md). Suppose
$\pi_1(X,x)$ is finitely generated abelian and has nontrivial torsion
at some $x\in X$. Then there is an integer $b>1$ such that every
positive odd degree of integral singular homology of $X$ contains
a nonzero class killed by $b$.

## Proof

The structure theorem for finitely generated abelian groups gives
a nontrivial finite cyclic direct factor of $\pi_1(X,x)$. Its
inclusion and projection make it a retract. Apply the
[cyclic retract theorem](aspherical-cyclic-retract-torsion.md)
with $b$ the order of that factor. $\blacksquare$
