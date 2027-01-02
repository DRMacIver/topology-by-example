---
name: "Countable, Unique sequential limits implies Well-filtered"
kind: implication
hypotheses: [countable, unique-sequential-limits]
conclusion: well-filtered
status: lean
lean: TopologyByExample.wellFilteredSpace_of_countable
---
## Statement

Every [countable](../properties/countable.md) space with [unique sequential limits](../properties/unique-sequential-limits.md) is [well-filtered](../properties/well-filtered.md).

## Proof

Every [compact subset of a countable space is countable](countable-implies-compact-sets-countable.md),
and a [space with unique sequential limits whose compact subsets are all countable is well-filtered](countable-compacta-unique-sequential-limits-imply-well-filtered.md).
$\blacksquare$
