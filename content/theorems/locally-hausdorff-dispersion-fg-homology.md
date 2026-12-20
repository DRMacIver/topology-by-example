---
name: Finite generation of homology under local Hausdorffness and countable dispersion
kind: implication
hypotheses: [locally-hausdorff, has-countable-dispersion-set, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.MonotoneLight.locallyHausdorff_homology_fg
---
## Statement

Let $X$ be a [locally Hausdorff](../properties/locally-hausdorff.md)
[path connected](../properties/path-connected.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If its [fundamental group is finitely generated](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

The empty space has zero ordinary homology. Otherwise $H_0(X;\mathbb Z)$
is infinite cyclic and $H_1(X;\mathbb Z)$ is finitely generated as the
abelianisation of the fundamental group.
[All higher groups vanish](locally-hausdorff-dispersion-homology.md),
which proves the assertion. $\blacksquare$
