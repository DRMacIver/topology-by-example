---
name: Finite generation of homology under finite dimension, symmetric specialisation and countable dispersion
kind: implication
hypotheses: [finite-dimensional, r0, has-countable-dispersion-set, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.MonotoneLight.dimension_homology_fg
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [path connected](../properties/path-connected.md) and has
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

The empty space has zero ordinary homology. Otherwise $H_0(X;\mathbb Z)$
is infinite cyclic, and $H_1(X;\mathbb Z)$ is the abelianisation of a
finitely generated group. [All higher integral homology groups vanish](finite-dimensional-dispersion-homology.md).
$\blacksquare$
