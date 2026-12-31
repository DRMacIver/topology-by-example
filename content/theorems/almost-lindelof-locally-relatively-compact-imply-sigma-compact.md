---
name: A countable compact cover from almost Lindelöfness
kind: implication
hypotheses: [almost-lindelof, locally-relatively-compact]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.AlmostLindelofSpace.sigmaCompact_of_local
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[almost Lindelöf](../properties/almost-lindelof.md) space is
[σ-compact](../properties/sigma-compact.md).

## Proof

For each point $x$ choose an open neighbourhood $U_x$ with compact
closure. Almost Lindelöfness gives a countable subfamily of the $U_x$
whose closures cover the space. These closures are the required
countable family of compact sets. $\blacksquare$
