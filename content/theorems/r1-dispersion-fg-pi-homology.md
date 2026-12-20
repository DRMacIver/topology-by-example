---
name: "Finite generation of homology from the fundamental group in preregular spaces with countable dispersion"
kind: implication
hypotheses: [r1, has-countable-dispersion-set, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveRank.r1_dispersion_fg_homology
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

The empty space has zero homology. Otherwise $H_0(X;\mathbb Z)\cong\mathbb Z$
and, by the Hurewicz theorem in degree one, $H_1(X;\mathbb Z)$ is the
abelianisation of the fundamental group and is therefore finitely generated.
The [higher integral homology groups](r1-dispersion-higher-homology.md) vanish. $\blacksquare$
