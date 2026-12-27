---
name: Projection along a quasi-H-closed factor preserves local finiteness of open families
kind: general
concerns:
  properties: [quasi-h-closed]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.locallyFinite_fst
---
## Statement

Let $Y$ be [quasi-H-closed](../properties/quasi-h-closed.md).
If $(U_i)_{i\in I}$ is a locally finite family of open subsets of $X\times Y$,
then $(\pi_X(U_i))_{i\in I}$ is locally finite in $X$.

## Proof

Fix $x\in X$. For each $y\in Y$ choose an open rectangle $A_y\times B_y$
about $(x,y)$ meeting $U_i$ for only finitely many $i$.
Choose a finite $F\subseteq Y$ with $Y=\bigcup_{y\in F}\overline{B_y}$.
Put $W=\bigcap_{y\in F}A_y$, a neighbourhood of $x$.

If $\pi_X(U_i)$ meets $W$, choose $(a,b)\in U_i$ with $a\in W$.
Take $y\in F$ with $b\in\overline{B_y}$. The open set
$\{z:(a,z)\in U_i\}$ contains $b$, so it meets $B_y$.
Thus $U_i$ meets $A_y\times B_y$, leaving only finitely many possible indices in all. $\blacksquare$
