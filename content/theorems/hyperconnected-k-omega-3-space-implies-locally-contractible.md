---
name: A space that is hyperconnected and a $k_{\omega,3}$-space is locally contractible
kind: implication
hypotheses:
- hyperconnected
- k-omega-3-space
conclusion: locally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T823
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T823 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is hyperconnected](../properties/hyperconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is locally contractible](../properties/locally-contractible.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [has at most one point](hyperconnected-t2-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is locally orderable and is locally path connected.

Thus $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is hyperconnected and is a $k_{\omega,3}$-space.
* [Gao's space of binary functions](../spaces/gao-space/index.md) is hyperconnected and is not locally contractible.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,3}$-space and is not locally contractible.
