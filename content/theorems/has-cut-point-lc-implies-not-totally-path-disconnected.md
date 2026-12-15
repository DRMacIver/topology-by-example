---
name: A space that has a cut point and is $LC$ is not totally path disconnected
kind: implication
hypotheses:
- has-cut-point
- lc
conclusion: ~totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T386
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T386 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a cut point](../properties/has-cut-point.md) and [is $LC$](../properties/lc.md), then $X$ [is not totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is connected](has-cut-point-implies-connected.md). Every [space with at most one point](subsingleton-characterisation.md) has no cut point. Since $X$ has a cut point, it has at least two points.

It follows that $X$ [is not discrete](discrete-connected-implies-subsingleton.md). Thus $X$ [is not totally path disconnected](totally-path-disconnected-open-path-components-implies-discrete.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) has a cut point and is $LC$.
* [The long lexicographic ray](../spaces/long-lexicographic-ray/index.md) has a cut point and is totally path disconnected.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally path disconnected.
