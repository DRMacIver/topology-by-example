---
name: Finite generation of homology under hereditary paracompactness and countable dispersion
kind: implication
hypotheses: [hereditarily-paracompact, t1, has-countable-dispersion-set, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.MonotoneLight.homology_fg
---
## Statement

Let $X$ be a [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_1$](../properties/t1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [path connected](../properties/path-connected.md) and has
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

The empty space has zero integral homology. Otherwise $H_0(X;\mathbb Z)$
is infinite cyclic and $H_1(X;\mathbb Z)$ is the abelianisation of a
finitely generated group. All [higher integral homology groups vanish](hereditarily-paracompact-dispersion-homology.md).
$\blacksquare$
