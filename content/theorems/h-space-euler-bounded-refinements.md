---
name: Vanishing Euler characteristic of H-spaces under bounded refinements
kind: general
concerns: {properties: [path-connected, h-space, semilocally-contractible, finite-dimensional, rationally-acyclic, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.CWComplexes.hSpace_euler_of_supports
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md). Suppose that for any finite
family of singular simplices of the same dimension, each open
neighbourhood assignment on $X$ admits a finite open refinement
covering their images, with multiplicity bounded by a constant
independent of the simplices and the assignment.

If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

The refinement hypothesis gives
[finite-dimensional total homology](h-space-finite-homology-bounded-refinements.md)
over $\mathbb Q$. Since $X$ has a unit and is path connected, some
positive degree has nonzero rational homology. Let $m$ be the least
such degree. Multiplication by a nonzero class in degree $m$ and
capping with a dual functional taking value one there give operators
$M$ and $D$ with $DM-(-1)^mMD=1$. The
[graded trace argument](path-connected-h-space-fg-homology-euler-zero.md)
now applies. In the alternating trace the two terms on the left
cancel by cyclicity, while the trace on the right is the Euler
characteristic. $\blacksquare$
