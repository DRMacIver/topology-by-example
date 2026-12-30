---
name: Countably many non-isolated points in nodec Lindelöf Σ-spaces
kind: general
concerns: {properties: [lindelof-sigma, nodec, unique-sequential-limits]}
status: lean
lean: TopologyByExample.NodecSpace.countable_nonisolated_of_lindelofSigma
---
## Statement

In a [nodec](../properties/nodec.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) with
[unique sequential limits](../properties/unique-sequential-limits.md),
only countably many points are non-isolated.

## Proof

Every compact subset meets the non-isolated points of the whole
space in [only finitely many points](nodec-unique-sequential-limits-compact-nonisolated.md).
Apply the [finite compact trace criterion](lindelof-sigma-finite-compact-traces.md). $\blacksquare$
