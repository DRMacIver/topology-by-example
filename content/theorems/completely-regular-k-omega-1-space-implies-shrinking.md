---
name: A space that is completely regular and a $k_{\omega,1}$-space is shrinking
kind: implication
hypotheses:
- completely-regular
- k-omega-1-space
conclusion: shrinking
status: lean
lean: TopologyByExample.ForbiddenTriples.T121
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T121 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is completely regular](../properties/completely-regular.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [is shrinking](../properties/shrinking.md).

## Proof

$X$ [is regular](completely-regular-implies-regular.md), [is σ-compact](k-omega-1-space-implies-sigma-compact.md), and [is Lindelöf](sigma-compact-implies-lindelof.md). It follows that $X$ [is normal](regular-lindelof-implies-normal.md) and [is paracompact](regular-lindelof-implies-paracompact.md).

Thus $X$ [is shrinking](normal-paracompact-implies-shrinking.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is completely regular and is a $k_{\omega,1}$-space.
* [Novak's space](../spaces/novak-space/index.md) is completely regular and is not shrinking.
* [The two-limit row fan](../spaces/multi-fan/index.md) is a $k_{\omega,1}$-space and is not shrinking.
