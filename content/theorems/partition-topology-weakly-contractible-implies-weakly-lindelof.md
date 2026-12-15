---
name: A space that is a partition space and weakly contractible is weakly Lindelöf
kind: implication
hypotheses:
- partition-topology
- weakly-contractible
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T803
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T803 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is a partition space](../properties/partition-topology.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

$X$ [is pseudometrizable](partition-topology-implies-pseudometrizable.md), [is regular](pseudometrizable-implies-regular.md), and [is Alexandrov](partition-topology-implies-alexandrov.md). It follows that $X$ [is locally compact](alexandrov-implies-locally-compact.md), [is weakly locally compact](locally-compact-implies-weakly-locally-compact.md), and [is a Baire space](regular-weakly-locally-compact-implies-baire.md).

It follows that $X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is a P-space](alexandrov-implies-p-space.md). It follows that $X$ [is zero-dimensional](p-space-regular-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is hyperconnected](indiscrete-implies-hyperconnected.md).

It follows that $X$ [is countable-dimensional](zero-dimensional-implies-countable-dimensional.md), [is separable](baire-hyperconnected-countable-dimensional-implies-separable.md), and [is paracompact](pseudometrizable-implies-paracompact.md). It follows that $X$ [is normal](paracompact-regular-implies-normal.md), [is fully T₄](normal-paracompact-implies-fully-t4.md), and [is Lindelöf](separable-fully-t4-implies-lindelof.md).

Thus $X$ [is weakly Lindelöf](lindelof-implies-weakly-lindelof.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is a partition space and is weakly contractible.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is a partition space and is not weakly Lindelöf.
* [The radial metric space](../spaces/radial-metric/index.md) is weakly contractible and is not weakly Lindelöf.
