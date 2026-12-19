---
name: "Small loops and finitely generated homology under preregularity and countable dispersion"
kind: implication
hypotheses: [r1, has-countable-dispersion-set, finitely-generated-homology]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DispersionCompact.r1_semiSimple_of_fg_homology
---
## Statement

A [preregular](../properties/r1.md) space $X$ with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if it has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

In particular, $H_1(X;\mathbb Z)$ is finitely generated.
Apply the [first homology criterion](r1-dispersion-first-homology-semilocal.md). $\blacksquare$
