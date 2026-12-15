---
name: A space that is biconnected and weakly contractible is an F-space in the zero-set sense
kind: implication
hypotheses:
- biconnected
- weakly-contractible
conclusion: zero-set-f-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T622
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T622 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is an F-space in the zero-set sense](../properties/zero-set-f-space.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is strongly connected](biconnected-path-connected-implies-strongly-connected.md), and [is basically disconnected](strongly-connected-implies-basically-disconnected.md). Thus $X$ [is an F-space in the zero-set sense](basically-disconnected-implies-zero-set-f-space.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is biconnected and is weakly contractible.
* [The Erdős star](../spaces/erdos-star/index.md) is biconnected and is not an F-space in the zero-set sense.
* [The real line](../spaces/real-line/index.md) is weakly contractible and is not an F-space in the zero-set sense.
