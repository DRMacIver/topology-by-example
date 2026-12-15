---
name: A space that is a cut-point space and perfectly normal is not basically disconnected
kind: implication
hypotheses:
- cut-point-space
- perfectly-normal
conclusion: ~basically-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T219
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T219 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is a cut-point space](../properties/cut-point-space.md) and [is perfectly normal](../properties/perfectly-normal.md), then $X$ [is not basically disconnected](../properties/basically-disconnected.md).

## Proof

$X$ [is completely normal](perfectly-normal-implies-completely-normal.md), [is normal](completely-normal-implies-normal.md), and [is R₀](perfectly-normal-implies-r0.md). It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [has a cut point](cut-point-space-implies-has-cut-point.md), and [is connected](has-cut-point-implies-connected.md).

It follows that $X$ [is not hereditarily connected](hereditarily-connected-implies-no-cut-point.md), [is not hyperconnected](hyperconnected-completely-normal-implies-hereditarily-connected.md), and [is not indiscrete](indiscrete-implies-hyperconnected.md). It follows that $X$ [is not zero-dimensional](connected-zero-dimensional-implies-indiscrete.md) and [is not strongly zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md).

Thus $X$ [is not basically disconnected](basically-disconnected-implies-strongly-zero-dimensional.md). $\blacksquare$

## Examples

* [The Khalimsky line](../spaces/khalimsky-line/index.md) is basically disconnected and is a cut-point space.
* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is perfectly normal.
* [The real line](../spaces/real-line/index.md) is a cut-point space and is perfectly normal.
