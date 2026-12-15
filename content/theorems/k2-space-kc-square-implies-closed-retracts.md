---
name: A space that is compactly generated and has a KC square has closed retracts
kind: implication
hypotheses:
- k2-space
- kc-square
conclusion: closed-retracts
status: lean
lean: TopologyByExample.ForbiddenTriples.T050
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T050 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is compactly generated](../properties/k2-space.md) and [has a KC square](../properties/kc-square.md), then $X$ [has closed retracts](../properties/closed-retracts.md).

## Proof

$X$ [is KC](kc-square-implies-kc.md), [is weak Hausdorff](kc-space-implies-weak-hausdorff.md), and [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md). Thus $X$ [has closed retracts](k2-hausdorff-k2-space-implies-closed-retracts.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a nonclosed retract and is compactly generated.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) has a nonclosed retract and has a KC square.
* [The circle](../spaces/circle/index.md) is compactly generated and has a KC square.
