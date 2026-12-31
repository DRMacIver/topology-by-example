---
name: Spaces of countable spread with a countable dispersion set have density at most the continuum
kind: implication
hypotheses: [countable-spread, has-countable-dispersion-set]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.SpreadDensity.dispersion
---
## Statement

A space of [countable spread](../properties/countable-spread.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has [density at most the continuum](../properties/density-at-most-c.md).

## Proof

Let $D$ be a countable dispersion set. By the
[countable intersection criterion](countable-spread-intersection-density.md),
it suffices to show that if $S$ is a nonempty subspace in which every
sequence of nonempty open sets has nonempty intersection, some point of
$X$ belongs to every open set meeting $S$.

Suppose otherwise. For each $d\in D$ take an open set meeting $S$ and
missing $d$. Any two open sets meeting $S$ then have a common point in
$S\setminus D$, by applying the intersection hypothesis to these two
sets and all the chosen sets, repeating terms if necessary. Thus
$S\setminus D$ is nonempty and connected. It consists of a single point,
which must belong to every open set meeting $S$, a contradiction.
$\blacksquare$
