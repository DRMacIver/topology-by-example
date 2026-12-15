---
name: A space that has a finite homeomorphism group and is a partition space does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- finite-homeomorphism-group
- partition-topology
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T108
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T108 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [has a finite homeomorphism group](../properties/finite-homeomorphism-group.md) and [is a partition space](../properties/partition-topology.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [has a countable homeomorphism group](finite-homeo-implies-countable-homeo.md), [is Alexandrov](partition-topology-implies-alexandrov.md), and [is pseudometrizable](partition-topology-implies-pseudometrizable.md). It follows that $X$ [is locally pseudometrizable](pseudometrizable-implies-locally-pseudometrizable.md), [is R₀](locally-pseudometrizable-implies-r0.md), and [is finite](countable-homeo-alexandrov-r0-implies-finite.md).

It follows that $X$ [is countable](finite-implies-countable.md), [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md), and [has cardinality at most $\mathfrak{c}$](cardinality-less-than-c-implies-cardinality-at-most-c.md). It follows that $X$ [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The rigid ultrafilter tree of cardinality $2^{\mathfrak c}$](../spaces/large-rigid-tree-2-to-c/index.md) has cardinality equal to $2^{\mathfrak c}$ and has a finite homeomorphism group.
* [Discrete power set of the reals](../spaces/discrete-power-set-reals/index.md) has cardinality equal to $2^{\mathfrak c}$ and is a partition space.
* [The empty space](../spaces/empty-space/index.md) has a finite homeomorphism group and is a partition space.
