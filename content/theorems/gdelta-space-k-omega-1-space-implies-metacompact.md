---
name: A space that is a $G_\delta$ space and a $k_{\omega,1}$-space is metacompact
kind: implication
hypotheses:
- gdelta-space
- k-omega-1-space
conclusion: metacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T283
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T283 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is a $G_\delta$ space](../properties/gdelta-space.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [is metacompact](../properties/metacompact.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is countably metacompact](gdelta-space-implies-countably-metacompact.md). Thus $X$ [is metacompact](lindelof-countably-metacompact-implies-metacompact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $G_\delta$ space and is a $k_{\omega,1}$-space.
* [Pol's space](../spaces/pol-space/index.md) is a $G_\delta$ space and is not metacompact.
* [The gap grid](../spaces/gap-grid/index.md) is a $k_{\omega,1}$-space and is not metacompact.
