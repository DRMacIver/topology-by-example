---
name: "Semilocal simple connectivity in weak Hausdorff spaces with finitely generated homology"
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, finitely-generated-homology]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DendriteCriteria.weak_semiSimple_of_fg_homology
---
## Statement

Let $X$ be a [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then it is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

By hypothesis $H_1(X;\mathbb Z)$ is finitely generated.
Apply the [first homology criterion](weak-hausdorff-first-homology-semilocal.md). $\blacksquare$
