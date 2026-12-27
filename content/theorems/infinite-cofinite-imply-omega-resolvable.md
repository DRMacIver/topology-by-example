---
name: "Infinite cofinite spaces are ω-resolvable"
kind: implication
hypotheses: [has-cofinite-topology, ~finite]
conclusion: omega-resolvable
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_cofinite
---
## Statement

Every [infinite](../properties/finite.md) space with the
[cofinite topology](../properties/has-cofinite-topology.md) is [ω-resolvable](../properties/omega-resolvable.md).

## Proof

Partition a countably infinite subset into infinitely many
infinite pieces. Each piece meets every nonempty open set,
since the complement of such a set is finite. $\blacksquare$
