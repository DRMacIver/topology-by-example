---
name: "Small loops and finitely generated fundamental groups under preregularity and countable dispersion"
kind: implication
hypotheses: [r1, has-countable-dispersion-set, path-connected, finitely-generated-fundamental-group]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DispersionCompact.r1_semiSimple_of_fg_pi
---
## Statement

A [preregular](../properties/r1.md) space $X$ with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if it is [path connected](../properties/path-connected.md) and has a
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

The empty case is vacuous. Otherwise the degree-one Hurewicz
isomorphism identifies $H_1(X;\mathbb Z)$ with the abelianisation of the
fundamental group, so this homology group is finitely generated.
Apply the [first homology criterion](r1-dispersion-first-homology-semilocal.md). $\blacksquare$
