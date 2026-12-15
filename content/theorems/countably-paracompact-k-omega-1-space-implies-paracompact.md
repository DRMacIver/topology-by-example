---
name: A space that is countably paracompact and a $k_{\omega,1}$-space is paracompact
kind: implication
hypotheses:
- countably-paracompact
- k-omega-1-space
conclusion: paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T119
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T119 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is countably paracompact](../properties/countably-paracompact.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [is paracompact](../properties/paracompact.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md) and [is Lindelöf](sigma-compact-implies-lindelof.md). Thus $X$ [is paracompact](lindelof-countably-paracompact-implies-paracompact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is countably paracompact and is a $k_{\omega,1}$-space.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is countably paracompact and is not paracompact.
* [The gap grid](../spaces/gap-grid/index.md) is a $k_{\omega,1}$-space and is not paracompact.
