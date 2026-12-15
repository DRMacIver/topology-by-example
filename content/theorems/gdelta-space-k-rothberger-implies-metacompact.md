---
name: A space that is a $G_\delta$ space and k-Rothberger is metacompact
kind: implication
hypotheses:
- gdelta-space
- k-rothberger
conclusion: metacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T770
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T770 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is a $G_\delta$ space](../properties/gdelta-space.md) and [is k-Rothberger](../properties/k-rothberger.md), then $X$ [is metacompact](../properties/metacompact.md).

## Proof

$X$ [is k-Menger](k-rothberger-implies-k-menger.md), [is k-Lindelöf](k-menger-implies-k-lindelof.md), and [is Lindelöf](k-lindelof-implies-lindelof.md). It follows that $X$ [is countably metacompact](gdelta-space-implies-countably-metacompact.md).

Thus $X$ [is metacompact](lindelof-countably-metacompact-implies-metacompact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $G_\delta$ space and is k-Rothberger.
* [Pol's space](../spaces/pol-space/index.md) is a $G_\delta$ space and is not metacompact.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is k-Rothberger and is not metacompact.
