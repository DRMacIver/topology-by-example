---
name: A countable dispersion set in a nodec Lindelöf Σ-space with unique sequential limits
kind: implication
hypotheses: [nodec, unique-sequential-limits, lindelof-sigma]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.NodecSpace.dispersion_of_lindelofSigma
---
## Statement

Every [nodec](../properties/nodec.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Remove the [countable set of non-isolated points](lindelof-sigma-nodec-countable-derivative.md).
The remaining space is discrete and hence totally disconnected. $\blacksquare$
