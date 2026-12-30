---
name: Nodec Lindelöf Σ-spaces with unique sequential limits are σ-discrete
kind: implication
hypotheses: [nodec, unique-sequential-limits, lindelof-sigma]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.NodecSpace.sigma_discrete_of_lindelofSigma
---
## Statement

Every [nodec](../properties/nodec.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [σ-discrete](../properties/sigma-discrete.md).

## Proof

The isolated points form a discrete subspace. The
[countably many remaining points](lindelof-sigma-nodec-countable-derivative.md)
can be covered by singletons. $\blacksquare$
