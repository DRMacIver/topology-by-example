---
name: 'Testing closedness on one coordinate of a product'
kind: general
concerns:
  properties: [core-compact, k2-space]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.Probes.closed_core
---
## Statement

Suppose $X$ is [core-compact](../properties/core-compact.md)
and $Y$ is [compactly generated](../properties/k2-space.md).
Let $A\subseteq X\times Y$. If
$(\operatorname{id}_X\times g)^{-1}(A)$ is closed in $X\times K$
for every continuous $g:K\to Y$ from a compact Hausdorff space,
then $A$ is closed.

## Proof

For $z\in Y$, the set $U_z=\{w:(w,z)\notin A\}$ is open in $X$,
using a one-point test. Given $(x,y)\notin A$ choose an open
neighbourhood $V$ of $x$ with [$V\ll U_y$](../glossary/way-below-relation.md).
We show that $B=\{z:V\ll U_z\}$ is open in $Y$.

Fix a test $g:K\to Y$ and $t\in g^{-1}(B)$. By
[interpolation](way-below-interpolation.md) choose open $W$ with
$V\ll W\ll U_{g(t)}$. For each $w\in U_{g(t)}$ take an open
rectangle $P_w\times Q_w$ around $(w,t)$ disjoint from the preimage
of $A$. Finitely many $P_w$ cover $W$. For each $s$ in the intersection
of the corresponding $Q_w$, we have $W\subseteq U_{g(s)}$, hence
$V\ll U_{g(s)}$. Thus $g^{-1}(B)$ is open for every test, and compact
generation makes $B$ open. Now $V\times B$ is an open neighbourhood
of $(x,y)$ disjoint from $A$. $\blacksquare$
