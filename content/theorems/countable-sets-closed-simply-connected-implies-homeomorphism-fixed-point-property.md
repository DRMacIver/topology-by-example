---
name: A space that has all countable subsets closed and is simply connected has the homeomorphism fixed-point property
kind: implication
hypotheses:
- countable-sets-closed
- simply-connected
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ForbiddenTriples.T404
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T404 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is simply connected](../properties/simply-connected.md), then $X$ [has the homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](simply-connected-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is a CW-complex. It follows that $X$ [is connected](simply-connected-implies-connected.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is compact and has dimension at most one. It follows that $X$ [is contractible](subsingleton-simply-connected-implies-contractible.md) and [has the fixed-point property](cw-compact-connected-dim1-contractible-implies-fpp.md).

Thus $X$ [has the homeomorphism fixed-point property](fixed-point-property-implies-hfpp.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and does not have the homeomorphism fixed-point property.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is simply connected.
* [The real line](../spaces/real-line/index.md) does not have the homeomorphism fixed-point property and is simply connected.
