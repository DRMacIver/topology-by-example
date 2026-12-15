---
name: A space that is a cut-point space and totally path disconnected is not semilocally contractible
kind: implication
hypotheses:
- cut-point-space
- totally-path-disconnected
conclusion: ~semilocally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T383
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T383 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is a cut-point space](../properties/cut-point-space.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is not semilocally contractible](../properties/semilocally-contractible.md).

## Proof

$X$ [has a cut point](cut-point-space-implies-has-cut-point.md) and [is connected](has-cut-point-implies-connected.md). Every [space with at most one point](subsingleton-characterisation.md) is not a cut-point space. Since $X$ is a cut-point space, it has at least two points.

It follows that $X$ [is not path connected](totally-path-disconnected-path-connected-implies-subsingleton.md) and [does not have open path components](open-path-components-connected-implies-path-connected.md). Thus $X$ [is not semilocally contractible](semilocally-contractible-implies-open-path-components.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) is a cut-point space and is semilocally contractible.
* [The pointed rational extension of the real line](../spaces/pointed-rational-extension/index.md) is a cut-point space and is totally path disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally path disconnected.
