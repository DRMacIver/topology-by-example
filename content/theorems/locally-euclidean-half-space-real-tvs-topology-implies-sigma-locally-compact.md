---
name: A space that is locally a Euclidean half-space and has a real TVS topology is σ-locally compact
kind: implication
hypotheses:
- locally-euclidean-half-space
- real-tvs-topology
conclusion: sigma-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T212
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T212 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is locally a Euclidean half-space](../properties/locally-euclidean-half-space.md) and [has a real TVS topology](../properties/real-tvs-topology.md), then $X$ [is σ-locally compact](../properties/sigma-locally-compact.md).

## Proof

$X$ [is injectively path connected](real-tvs-topology-implies-injectively-path-connected.md), [is path connected](injectively-path-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [admits a topological group structure](real-tvs-topology-implies-admits-topological-group-structure.md), [is completely regular](admits-group-implies-completely-regular.md), and [is regular](completely-regular-implies-regular.md).

It follows that $X$ [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md), [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md), and [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md). It follows that $X$ [is first countable](locally-metrizable-implies-first-countable.md), [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), and [is T₁](locally-hausdorff-implies-t1.md).

It follows that $X$ [is T₀](t1-implies-t0.md), [is metrizable](first-countable-t0-admits-group-implies-metrizable.md), and [is σ-compact](connected-locally-compact-metrizable-implies-sigma-compact.md). Thus $X$ [is σ-locally compact](sigma-compact-weakly-locally-compact-implies-sigma-locally-compact.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) is locally a Euclidean half-space and has a real TVS topology.
* [The long ray](../spaces/long-ray/index.md) is locally a Euclidean half-space and is not σ-locally compact.
* [The countable power of the real line](../spaces/real-power/index.md) has a real TVS topology and is not σ-locally compact.
