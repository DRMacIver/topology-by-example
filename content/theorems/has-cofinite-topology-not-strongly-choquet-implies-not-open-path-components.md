---
name: A space that has the cofinite topology and is not strongly Choquet does not have open path components
kind: implication
hypotheses:
- has-cofinite-topology
- ~strongly-choquet
conclusion: ~open-path-components
status: lean
lean: TopologyByExample.ForbiddenTriples.T721
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T721 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has the cofinite topology](../properties/has-cofinite-topology.md) and [is not strongly Choquet](../properties/strongly-choquet.md), then $X$ [does not have open path components](../properties/open-path-components.md).

## Proof

$X$ [is countable](has-cofinite-topology-not-countable-implies-strongly-choquet.md), [is T₁](has-cofinite-topology-implies-t1.md), and [is totally path disconnected](countable-t1-implies-totally-path-disconnected.md). It follows that $X$ [is not locally finite](locally-finite-implies-strongly-choquet.md) and [is not discrete](discrete-implies-locally-finite.md).

Thus $X$ [does not have open path components](totally-path-disconnected-open-path-components-implies-discrete.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has the cofinite topology and has open path components.
* [The cofinite topology on $\mathbb{N}$](../spaces/cofinite-naturals/index.md) has the cofinite topology and is not strongly Choquet.
* [The gap grid](../spaces/gap-grid/index.md) has open path components and is not strongly Choquet.
