---
name: A space that is a partition space and weakly contractible has finitely many open sets
kind: implication
hypotheses:
- partition-topology
- weakly-contractible
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.ForbiddenTriples.T230
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T230 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is a partition space](../properties/partition-topology.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is Alexandrov](partition-topology-implies-alexandrov.md). It follows that $X$ [is a P-space](alexandrov-implies-p-space.md), [is pseudometrizable](partition-topology-implies-pseudometrizable.md), and [is regular](pseudometrizable-implies-regular.md).

It follows that $X$ [is zero-dimensional](p-space-regular-zero-dimensional.md) and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). Thus $X$ [has finitely many open sets](indiscrete-implies-finitely-many-open-sets.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have finitely many open sets and is a partition space.
* [The real line](../spaces/real-line/index.md) does not have finitely many open sets and is weakly contractible.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is a partition space and is weakly contractible.
