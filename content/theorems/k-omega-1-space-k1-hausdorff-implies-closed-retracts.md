---
name: A space that is a $k_{\omega,1}$-space and $k_1$-Hausdorff has closed retracts
kind: implication
hypotheses:
- k-omega-1-space
- k1-hausdorff
conclusion: closed-retracts
status: lean
lean: TopologyByExample.ForbiddenTriples.T699
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T699 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is $k_1$-Hausdorff](../properties/k1-hausdorff.md), then $X$ [has closed retracts](../properties/closed-retracts.md).

## Proof

$X$ [is a $k_1$-space](k-omega-1-space-implies-k1-space.md). Thus $X$ [has closed retracts](k1-hausdorff-k1-space-implies-closed-retracts.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a nonclosed retract and is a $k_{\omega,1}$-space.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) has a nonclosed retract and is $k_1$-Hausdorff.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and is $k_1$-Hausdorff.
