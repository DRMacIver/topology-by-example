---
name: A space that is almost discrete and hyperconnected is locally contractible
kind: implication
hypotheses:
- almost-discrete
- hyperconnected
conclusion: locally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T508
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T508 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is hyperconnected](../properties/hyperconnected.md), then $X$ [is locally contractible](../properties/locally-contractible.md).

## Proof

$X$ [is completely normal](almost-discrete-implies-completely-normal.md) and [is hereditarily connected](hyperconnected-completely-normal-implies-hereditarily-connected.md). Thus $X$ [is locally contractible](hereditarily-connected-implies-locally-contractible.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and is hyperconnected.
* [The metric fan](../spaces/metric-fan/index.md) is almost discrete and is not locally contractible.
* [Gao's space of binary functions](../spaces/gao-space/index.md) is hyperconnected and is not locally contractible.
