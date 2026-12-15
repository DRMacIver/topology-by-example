---
name: A space that is hereditarily Lindelöf and a $k_{\omega,3}$-space is a $G_\delta$ space
kind: implication
hypotheses:
- hereditarily-lindelof
- k-omega-3-space
conclusion: gdelta-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T311
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T311 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is hereditarily Lindelöf](../properties/hereditarily-lindelof.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is a $G_\delta$ space](../properties/gdelta-space.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md).

It follows that $X$ [is perfectly normal](regular-hereditarily-lindelof-implies-perfectly-normal.md). Thus $X$ [is a $G_\delta$ space](perfectly-normal-implies-gdelta-space.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not a $G_\delta$ space and is hereditarily Lindelöf.
* [Helly space](../spaces/helly-space/index.md) is not a $G_\delta$ space and is a $k_{\omega,3}$-space.
* [The circle](../spaces/circle/index.md) is hereditarily Lindelöf and is a $k_{\omega,3}$-space.
