---
name: "Rational acyclicity and finite fundamental groups in weak Hausdorff spaces"
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, rationally-acyclic]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.DendriteCriteria.weak_finite_of_rational
---
## Statement

Let $X$ be a [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [rationally acyclic](../properties/rationally-acyclic.md),
then it has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

A circle would [inject](weak-hausdorff-circle-homology-injection.md)
its nonzero first rational homology into $H_1(X;\mathbb Q)=0$.
With no circle, every fundamental group is
[trivial](weak-hausdorff-no-circle-homotopy.md). $\blacksquare$
