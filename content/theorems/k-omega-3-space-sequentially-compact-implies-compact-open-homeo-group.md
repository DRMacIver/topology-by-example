---
name: A space that is a $k_{\omega,3}$-space and sequentially compact has a compact-open topological homeomorphism group
kind: implication
hypotheses:
- k-omega-3-space
- sequentially-compact
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T862
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T862 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [has a compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md), [is countably compact](sequentially-compact-implies-countably-compact.md), and [is compact](lindelof-countably-compact-implies-compact.md). Thus $X$ [has a compact-open topological homeomorphism group](compact-t2-implies-compact-open-homeo-group.md). $\blacksquare$

## Examples

* [The sequential fan](../spaces/sequential-fan/index.md) does not have a compact-open topological homeomorphism group and is a $k_{\omega,3}$-space.
* [Rationals with a focal point](../spaces/rationals-open-extension/index.md) does not have a compact-open topological homeomorphism group and is sequentially compact.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is sequentially compact.
