---
name: A nonconstant path forces separability under homogeneity and countable dispersion
kind: implication
hypotheses: [r0, has-countable-dispersion-set, homogeneous, ~totally-path-disconnected]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionPathDensity.separable_homogeneous
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md) [$R_0$ space](../properties/r0.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is not [totally path disconnected](../properties/totally-path-disconnected.md),
then $X$ is [separable](../properties/separable.md).

## Proof

Take a path joining distinct points $a,b$. For any $x\in X$ a
homeomorphism carrying $a$ to $x$ takes this path to one joining $x$
to a distinct point. Hence $x$ is a
[limit of a sequence in the dispersion set](dispersion-path-sequential-density.md).
This gives a countable dense set. $\blacksquare$
