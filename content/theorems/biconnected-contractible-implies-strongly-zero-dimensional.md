---
name: A space that is biconnected and contractible is strongly zero-dimensional
kind: implication
hypotheses:
- biconnected
- contractible
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T319
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T319 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is contractible](../properties/contractible.md), then $X$ [is strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

$X$ [is path connected](contractible-implies-path-connected.md), [is strongly connected](biconnected-path-connected-implies-strongly-connected.md), and [is basically disconnected](strongly-connected-implies-basically-disconnected.md). Thus $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is biconnected and is contractible.
* [The Erdős star](../spaces/erdos-star/index.md) is biconnected and is not strongly zero-dimensional.
* [The real line](../spaces/real-line/index.md) is contractible and is not strongly zero-dimensional.
