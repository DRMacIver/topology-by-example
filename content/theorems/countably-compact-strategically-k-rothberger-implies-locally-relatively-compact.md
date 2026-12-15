---
name: A space that is countably compact and strategically k-Rothberger is locally relatively compact
kind: implication
hypotheses:
- countably-compact
- strategically-k-rothberger
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T496
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T496 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is countably compact](../properties/countably-compact.md) and [is strategically k-Rothberger](../properties/strategically-k-rothberger.md), then $X$ [is locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

$X$ [is k-Rothberger](strategically-k-rothberger-implies-k-rothberger.md), [is k-Menger](k-rothberger-implies-k-menger.md), and [is k-Lindelöf](k-menger-implies-k-lindelof.md). It follows that $X$ [is Lindelöf](k-lindelof-implies-lindelof.md) and [is compact](lindelof-countably-compact-implies-compact.md).

Thus $X$ [is locally relatively compact](compact-implies-locally-relatively-compact.md). $\blacksquare$

## Examples

* [Novak's space](../spaces/novak-space/index.md) is countably compact and is not locally relatively compact.
* [The circle](../spaces/circle/index.md) is countably compact and is strategically k-Rothberger.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is not locally relatively compact and is strategically k-Rothberger.
