---
name: "Vanishing first homology and finite fundamental groups in weak Hausdorff spaces"
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.DendriteCriteria.weak_finite_of_trivial
---
## Statement

Let $X$ be a [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [trivial first homology](../properties/trivial-first-homology.md),
then it has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

By the [circle test](weak-hausdorff-circle-test.md) there is no
embedded circle. Thus every fundamental group is
[trivial](weak-hausdorff-no-circle-homotopy.md), hence finite. $\blacksquare$
