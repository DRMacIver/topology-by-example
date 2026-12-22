---
name: 'A cofinite space with a nonconstant path is weakly contractible'
kind: implication
hypotheses: [has-cofinite-topology, ~totally-path-disconnected]
conclusion: weakly-contractible
status: lean
lean: TopologyByExample.HasCofiniteTopology.weakContractible
---
## Statement

A space with the [cofinite topology](../properties/has-cofinite-topology.md)
that admits a [nonconstant path](../properties/totally-path-disconnected.md)
is [weakly contractible](../properties/weakly-contractible.md).

## Proof

The space is nonempty. Each sphere is metrizable, so
[any two maps](cofinite-path-relative-homotopy.md) from a sphere into
the space are homotopic, taking the relative set to be empty. Use a
constant map as the second map. $\blacksquare$
