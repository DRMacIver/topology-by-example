---
name: A space that is biconnected and hereditarily connected is ω-Rothberger
kind: implication
hypotheses:
- biconnected
- hereditarily-connected
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.T746
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T746 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is hereditarily connected](../properties/hereditarily-connected.md), then $X$ [is ω-Rothberger](../properties/omega-rothberger.md).

## Proof

$X$ [is finite](hereditarily-connected-biconnected-implies-finite.md) and [is countable](finite-implies-countable.md). Thus $X$ [is ω-Rothberger](countable-implies-omega-rothberger.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is biconnected and is hereditarily connected.
* [The Erdős star](../spaces/erdos-star/index.md) is biconnected and is not ω-Rothberger.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is hereditarily connected and is not ω-Rothberger.
