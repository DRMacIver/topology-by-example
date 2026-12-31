---
name: 'Well-filteredness from unique sequential limits and a countable network locally'
kind: implication
hypotheses: [locally-countable-network, unique-sequential-limits]
conclusion: well-filtered
status: lean
lean: TopologyByExample.AlphaNetwork.filtered
---
## Statement

A space with [unique sequential limits](../properties/unique-sequential-limits.md)
that [locally has a countable network](../properties/locally-countable-network.md)
is [well-filtered](../properties/well-filtered.md).

## Proof

Every compact subspace inherits the local condition and is Lindelöf,
so it has a [countable network](locally-countable-network-lindelof-implies-countable-network.md).
Apply the [compact network test](compact-networks-unique-limits-well-filtered.md).
$\blacksquare$
