---
value: true
status: lean
lean: TopologyByExample.PrefixDescents.subpara
---
For each branch $x$ take the least length $n(x)$ of a
[basic neighbourhood](index.md) of $x$ contained in a member of
the given open cover. This length is constant on the corresponding
cylinder. Indeed the same neighbourhood works throughout that
cylinder, and a shorter one at any point of it would also work at
$x$. Thus the cylinders partition the branches. Choose one such
neighbourhood per cylinder.

At stage $m$ subdivide each chosen cylinder into cylinders of length
$\max(n(x),m)$. For each new cylinder take the basic neighbourhood
of that length with the same set of colours as before. It lies in
the original neighbourhood, since the additional coordinates impose
only further inequalities. Add singletons of all uncovered isolated
points. Each branch lies in just one member of this open refinement.

For an isolated point $(b,t)$ choose $k$ with $b_{k+1}<b_k$. At
stage $k+2$ this point cannot lie in any of the chosen branch
neighbourhoods. Membership would imply
$b_k\le x_{k+1}\le b_{k+1}$. Thus the point lies only in its own
singleton at that stage. $\blacksquare$

In particular the space is
[submetacompact](../../theorems/subparacompact-implies-submetacompact.md).
