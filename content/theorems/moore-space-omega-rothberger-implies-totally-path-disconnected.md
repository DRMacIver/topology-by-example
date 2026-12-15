---
name: A space that is a Moore space and ω-Rothberger is totally path disconnected
kind: implication
hypotheses:
- moore-space
- omega-rothberger
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T507
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T507 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is a Moore space](../properties/moore-space.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is regular Hausdorff](moore-space-implies-regular-hausdorff.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is Rothberger](omega-rothberger-implies-rothberger.md). Thus $X$ [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is a Moore space and is ω-Rothberger.
* [The circle](../spaces/circle/index.md) is a Moore space and is not totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is ω-Rothberger and is not totally path disconnected.
