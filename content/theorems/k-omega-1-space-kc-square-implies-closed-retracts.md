---
name: A space that is a $k_{\omega,1}$-space and has a KC square has closed retracts
kind: implication
hypotheses:
- k-omega-1-space
- kc-square
conclusion: closed-retracts
status: lean
lean: TopologyByExample.ForbiddenTriples.T725
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T725 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [has a KC square](../properties/kc-square.md), then $X$ [has closed retracts](../properties/closed-retracts.md).

## Proof

$X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md) and [is a $k_1$-space](k-omega-1-space-implies-k1-space.md). Thus $X$ [has closed retracts](k1-hausdorff-k1-space-implies-closed-retracts.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a nonclosed retract and is a $k_{\omega,1}$-space.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) has a nonclosed retract and has a KC square.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and has a KC square.
