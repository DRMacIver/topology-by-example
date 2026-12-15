---
name: A space that has the cofinite topology and has the homeomorphism fixed-point property is strongly Choquet
kind: implication
hypotheses:
- has-cofinite-topology
- homeomorphism-fixed-point-property
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.ForbiddenTriples.T720
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T720 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has the cofinite topology](../properties/has-cofinite-topology.md) and [has the homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md), then $X$ [is strongly Choquet](../properties/strongly-choquet.md).

## Proof

$X$ [is degenerate](homeomorphism-fixed-point-property-has-cofinite-topology-implies-not-nondegenerate.md) and [has at most one point](not-subsingleton-implies-nondegenerate.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is strongly Choquet. $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has the cofinite topology and has the homeomorphism fixed-point property.
* [The cofinite topology on $\mathbb{N}$](../spaces/cofinite-naturals/index.md) has the cofinite topology and is not strongly Choquet.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) has the homeomorphism fixed-point property and is not strongly Choquet.
