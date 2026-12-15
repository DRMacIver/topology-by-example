---
name: A space that is completely normal Hausdorff and a cut-point space is not basically disconnected
kind: implication
hypotheses:
- completely-normal-hausdorff
- cut-point-space
conclusion: ~basically-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T544
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T544 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is completely normal Hausdorff](../properties/completely-normal-hausdorff.md) and [is a cut-point space](../properties/cut-point-space.md), then $X$ [is not basically disconnected](../properties/basically-disconnected.md).

## Proof

$X$ [is completely normal](completely-normal-hausdorff-implies-completely-normal.md), [is normal](completely-normal-implies-normal.md), and [is Hausdorff](completely-normal-hausdorff-implies-t2.md). It follows that $X$ [is R₁](t2-implies-r1.md), [is R₀](r1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [has a cut point](cut-point-space-implies-has-cut-point.md) and [is connected](has-cut-point-implies-connected.md). Every [space with at most one point](subsingleton-characterisation.md) is not a cut-point space. Since $X$ is a cut-point space, it has at least two points.

It follows that $X$ [is not hyperconnected](hyperconnected-t2-implies-subsingleton.md), [is not indiscrete](indiscrete-implies-hyperconnected.md), and [is not zero-dimensional](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is not strongly zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md).

Thus $X$ [is not basically disconnected](basically-disconnected-implies-strongly-zero-dimensional.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is completely normal Hausdorff.
* [The Khalimsky line](../spaces/khalimsky-line/index.md) is basically disconnected and is a cut-point space.
* [The real line](../spaces/real-line/index.md) is completely normal Hausdorff and is a cut-point space.
