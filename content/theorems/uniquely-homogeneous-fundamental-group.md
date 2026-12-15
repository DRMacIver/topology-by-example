---
name: Fundamental groups in the uniquely homogeneous extension
kind: general
concerns:
  properties: [uniquely-homogeneous, abelian-fundamental-group, torsion-free-fundamental-group, finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.RigidStarTree.fundamental_split
---
## Statement

Let $X$ be a nonempty $T_1$ space and $i:X\to E(X)$ its inclusion
in the [uniquely homogeneous extension](uniquely-homogeneous-extension.md).
For each $x\in X$ the homomorphism
$$
i_*:\pi_1(X,x)\longrightarrow \pi_1(E(X),i(x))
$$
has a left inverse which is a group homomorphism.

## Proof

Write $r$ for the return map in the construction. Composition with $r$
takes a loop based at $i(x)$ to one based at $x$, since the unit
interval is connected and first-countable. The same argument for the
unit square shows that based homotopies give based homotopies.
Composition respects concatenation and constant paths, so it induces
a homomorphism on fundamental groups. Since $ri=\mathrm{id}_X$,
this is a left inverse to $i_*$. $\blacksquare$
