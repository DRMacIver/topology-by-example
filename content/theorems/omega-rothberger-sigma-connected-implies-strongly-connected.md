---
name: A space that is ω-Rothberger and σ-connected is strongly connected
kind: implication
hypotheses:
- omega-rothberger
- sigma-connected
conclusion: strongly-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T225
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T225 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is ω-Rothberger](../properties/omega-rothberger.md) and [is σ-connected](../properties/sigma-connected.md), then $X$ [is strongly connected](../properties/strongly-connected.md).

## Proof

$X$ [is connected](sigma-connected-implies-connected.md) and [is Rothberger](omega-rothberger-implies-rothberger.md). Thus $X$ [is strongly connected](connected-rothberger-implies-strongly-connected.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is ω-Rothberger and is σ-connected.
* [The space of rational numbers](../spaces/rationals/index.md) is ω-Rothberger and is not strongly connected.
* [The circle](../spaces/circle/index.md) is σ-connected and is not strongly connected.
