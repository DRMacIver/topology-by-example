---
name: A space that is a partition space and weakly contractible is bihomogeneous
kind: implication
hypotheses:
- partition-topology
- weakly-contractible
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T506
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T506 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is a partition space](../properties/partition-topology.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is bihomogeneous](../properties/bihomogeneous.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is Alexandrov](partition-topology-implies-alexandrov.md). It follows that $X$ [is a P-space](alexandrov-implies-p-space.md), [is pseudometrizable](partition-topology-implies-pseudometrizable.md), and [is regular](pseudometrizable-implies-regular.md).

It follows that $X$ [is zero-dimensional](p-space-regular-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is strongly 2-homogeneous](indiscrete-implies-strongly-2-homogeneous.md). Thus $X$ [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md). $\blacksquare$

## Examples

* [The sum of a point and the two-point indiscrete space](../spaces/point-plus-indiscrete-pair/index.md) is not bihomogeneous and is a partition space.
* [The unit interval](../spaces/unit-interval/index.md) is not bihomogeneous and is weakly contractible.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is a partition space and is weakly contractible.
