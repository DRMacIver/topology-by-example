---
name: A space that admits a topological group structure and is a $k_{\omega,1}$-space is strongly paracompact
kind: implication
hypotheses:
- admits-topological-group-structure
- k-omega-1-space
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T464
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T464 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [admits a topological group structure](../properties/admits-topological-group-structure.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [is strongly paracompact](../properties/strongly-paracompact.md).

## Proof

$X$ [is completely regular](admits-group-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is σ-compact](k-omega-1-space-implies-sigma-compact.md). It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md).

Thus $X$ [is strongly paracompact](regular-lindelof-implies-strongly-paracompact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) admits a topological group structure and is a $k_{\omega,1}$-space.
* [The continuum power of the real line](../spaces/reals-continuum-power/index.md) admits a topological group structure and is not strongly paracompact.
* [The gap grid](../spaces/gap-grid/index.md) is a $k_{\omega,1}$-space and is not strongly paracompact.
