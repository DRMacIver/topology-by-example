---
name: 'Two carriers for every label space'
order: 9
status: lean
lean: TopologyByExample.FibrePatches.realisations
---
## Statement

In the [scheduled system](richness.md) take either the whole
space $X$ or $K_0=\overline{D\times Y}$. Both are carriers, and
each contains a separable subspace with a discrete set of size
$\mathfrak c$. The whole space also has $\mathfrak c$ isolated points.

## Proof

The set $D\times Y$ is countable. All points above an
$r_\xi$ lie in its closure by [convergence of the children](convergence.md).
There are $\mathfrak c$ distinct such codes, giving full fibres
in $K_0$. Fix a label $y$. The points $(r_\xi,y)$ form a discrete
set in $K_0$. Each of their open patches contains only the centre
and children above $D$, since those children have singleton patches.

In $X$, the points $(s_\xi,y)$ have singleton patches, giving
$\mathfrak c$ isolated points. $\blacksquare$
