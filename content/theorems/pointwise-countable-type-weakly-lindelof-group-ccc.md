---
name: 'Weakly Lindelöf groups of pointwise countable type satisfy the countable chain condition'
kind: implication
hypotheses: [weakly-lindelof, admits-topological-group-structure, pointwise-countable-type]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.Alpha.Feathered.ccc_group
lean_proof: "@TopologyByExample.Alpha.Feathered.ccc_group X t h1 h2 h3"
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Choose a [compact subgroup with a countable neighbourhood base](group-compact-subgroup-countable-character.md).
It satisfies the [countable chain condition](compact-admits-group-implies-ccc.md)
by compactness. The [subgroup criterion](group-countable-character-subgroup-ccc.md)
then gives the countable chain condition for the whole group.
$\blacksquare$
