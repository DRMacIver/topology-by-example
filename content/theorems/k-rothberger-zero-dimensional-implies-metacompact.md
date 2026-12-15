---
name: A space that is k-Rothberger and zero-dimensional is metacompact
kind: implication
hypotheses:
- k-rothberger
- zero-dimensional
conclusion: metacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T624
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T624 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is k-Rothberger](../properties/k-rothberger.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is metacompact](../properties/metacompact.md).

## Proof

$X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is k-Menger](k-rothberger-implies-k-menger.md). It follows that $X$ [is k-Lindelöf](k-menger-implies-k-lindelof.md), [is Lindelöf](k-lindelof-implies-lindelof.md), and [is paracompact](regular-lindelof-implies-paracompact.md).

Thus $X$ [is metacompact](paracompact-implies-metacompact.md). $\blacksquare$

## Examples

* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is k-Rothberger and is not metacompact.
* [The Cantor set](../spaces/cantor-set/index.md) is k-Rothberger and is zero-dimensional.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not metacompact and is zero-dimensional.
