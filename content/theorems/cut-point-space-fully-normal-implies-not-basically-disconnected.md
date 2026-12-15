---
name: A space that is a cut-point space and fully normal is not basically disconnected
kind: implication
hypotheses:
- cut-point-space
- fully-normal
conclusion: ~basically-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T089
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T089 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is a cut-point space](../properties/cut-point-space.md) and [is fully normal](../properties/fully-normal.md), then $X$ [is not basically disconnected](../properties/basically-disconnected.md).

## Proof

$X$ [is fully T₄](fully-normal-implies-fully-t4.md), [is normal](fully-t4-implies-normal.md), and [is T₁](fully-normal-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [has a cut point](cut-point-space-implies-has-cut-point.md) and [is connected](has-cut-point-implies-connected.md). Every [space with at most one point](subsingleton-characterisation.md) is not a cut-point space. Since $X$ is a cut-point space, it has at least two points.

It follows that $X$ [is not totally disconnected](connected-totally-disconnected-implies-subsingleton.md), [is not totally separated](totally-separated-implies-totally-disconnected.md), and [is not zero-dimensional](zero-dimensional-t0-implies-totally-separated.md). It follows that $X$ [is not strongly zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md).

Thus $X$ [is not basically disconnected](basically-disconnected-implies-strongly-zero-dimensional.md). $\blacksquare$

## Examples

* [The Khalimsky line](../spaces/khalimsky-line/index.md) is basically disconnected and is a cut-point space.
* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is fully normal.
* [The real line](../spaces/real-line/index.md) is a cut-point space and is fully normal.
