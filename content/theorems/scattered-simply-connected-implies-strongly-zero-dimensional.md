---
name: A space that is scattered and simply connected is strongly zero-dimensional
kind: implication
hypotheses:
- scattered
- simply-connected
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T168
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T168 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is scattered](../properties/scattered.md) and [is simply connected](../properties/simply-connected.md), then $X$ [is strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

$X$ [is path connected](simply-connected-implies-path-connected.md), [is strongly connected](path-connected-scattered-implies-strongly-connected.md), and [is basically disconnected](strongly-connected-implies-basically-disconnected.md). Thus $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is scattered and is simply connected.
* [The double of Solomon’s scattered space](../spaces/double-solomon/index.md) is scattered and is not strongly zero-dimensional.
* [The real line](../spaces/real-line/index.md) is simply connected and is not strongly zero-dimensional.
