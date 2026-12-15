---
name: A space that is compactly generated and strongly KC has closed retracts
kind: implication
hypotheses:
- k2-space
- strongly-kc
conclusion: closed-retracts
status: lean
lean: TopologyByExample.ForbiddenTriples.T200
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T200 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is compactly generated](../properties/k2-space.md) and [is strongly KC](../properties/strongly-kc.md), then $X$ [has closed retracts](../properties/closed-retracts.md).

## Proof

$X$ [is KC](strongly-kc-implies-kc-space.md), [is weak Hausdorff](kc-space-implies-weak-hausdorff.md), and [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md). Thus $X$ [has closed retracts](k2-hausdorff-k2-space-implies-closed-retracts.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a nonclosed retract and is compactly generated.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) has a nonclosed retract and is strongly KC.
* [The circle](../spaces/circle/index.md) is compactly generated and is strongly KC.
