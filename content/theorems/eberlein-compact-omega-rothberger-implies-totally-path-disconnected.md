---
name: A space that is Eberlein compact and ω-Rothberger is totally path disconnected
kind: implication
hypotheses:
- eberlein-compact
- omega-rothberger
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T471
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T471 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is Eberlein compact](../properties/eberlein-compact.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is Corson compact](eberlein-compact-implies-corson-compact.md), [is Hausdorff](corson-compact-implies-t2.md), and [is Rothberger](omega-rothberger-implies-rothberger.md). Thus $X$ [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is Eberlein compact and is ω-Rothberger.
* [The circle](../spaces/circle/index.md) is Eberlein compact and is not totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is ω-Rothberger and is not totally path disconnected.
