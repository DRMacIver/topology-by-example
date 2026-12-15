---
name: A space that is monotonically normal and ω-Rothberger is totally path disconnected
kind: implication
hypotheses:
- monotonically-normal
- omega-rothberger
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T625
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T625 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is monotonically normal](../properties/monotonically-normal.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is hereditarily collectionwise normal](monotonically-normal-implies-hereditarily-collectionwise-normal.md), [is collectionwise normal](hereditarily-collectionwise-normal-implies-collectionwise-normal.md), and [is normal](collectionwise-normal-implies-normal.md). It follows that $X$ [is T₁](monotonically-normal-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is T₀](t1-implies-t0.md), [is Rothberger](omega-rothberger-implies-rothberger.md), and [is Menger](rothberger-implies-menger.md). It follows that $X$ [is Lindelöf](menger-implies-lindelof.md), [is realcompact](completely-regular-t0-lindelof-implies-realcompact.md), and [is Hausdorff](realcompact-implies-hausdorff.md).

Thus $X$ [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is monotonically normal and is ω-Rothberger.
* [The circle](../spaces/circle/index.md) is monotonically normal and is not totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is ω-Rothberger and is not totally path disconnected.
