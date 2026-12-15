---
name: A space that is completely regular and a $k_{\omega,1}$-space is countably metacompact
kind: implication
hypotheses:
- completely-regular
- k-omega-1-space
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T116
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T116 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is completely regular](../properties/completely-regular.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [is countably metacompact](../properties/countably-metacompact.md).

## Proof

$X$ [is regular](completely-regular-implies-regular.md), [is σ-compact](k-omega-1-space-implies-sigma-compact.md), and [is Lindelöf](sigma-compact-implies-lindelof.md). It follows that $X$ [is paracompact](regular-lindelof-implies-paracompact.md) and [is countably paracompact](paracompact-implies-countably-paracompact.md).

Thus $X$ [is countably metacompact](countably-paracompact-implies-countably-metacompact.md). $\blacksquare$

## Examples

* [Balogh’s Dowker space](../spaces/balogh-dowker/index.md) is completely regular and is not countably metacompact.
* [The circle](../spaces/circle/index.md) is completely regular and is a $k_{\omega,1}$-space.
* [The gap grid](../spaces/gap-grid/index.md) is not countably metacompact and is a $k_{\omega,1}$-space.
