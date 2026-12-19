---
name: Dimension of subspaces under countable dispersion and σ-compactness
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.dimAtMostOne_subspace_of_sigmaCompact_dispersion
concerns:
  properties: [metrizable, sigma-compact, has-countable-dispersion-set, dim-at-most-one]
---
## Statement

Every subspace of a [$\sigma$-compact](../properties/sigma-compact.md)
metric space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Fix a countable dispersion set $D$ in the ambient space. At each point
$x$ there are arbitrarily small positive radii avoiding the countable
set of distances from $x$ to $D$. The corresponding open balls form
a basis. Each frontier lies in the sphere of the same radius, so is
totally disconnected. Being closed in the ambient space it is also
$\sigma$-compact, hence [zero-dimensional](sigma-compact-regular-t1-punctiform-implies-zero-dimensional.md).

On passing to any subspace the traces of these balls give a basis
whose relative frontiers are contained in the original frontiers,
so are still zero-dimensional. This gives small inductive dimension
at most one. The subspace is separable metrizable since the ambient
space is a countable union of compact metric spaces. In this setting
the bound on small inductive dimension gives a decomposition into
two zero-dimensional subspaces and hence the same bound on covering
dimension.
