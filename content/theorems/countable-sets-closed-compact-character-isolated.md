---
name: A compact set of countable character gives an isolated point when countable sets are closed
kind: implication
hypotheses: [countable-sets-closed, has-compact-set-of-countable-character]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.ColourGraph.isolated_of_compact_character
---
## Statement

Suppose all [countable sets are closed](../properties/countable-sets-closed.md)
and there is a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md).
Then the space has an [isolated point](../properties/has-isolated-point.md).

## Proof

Such a set $K$ is [open](countable-character-open-when-countable-sets-closed.md).
It is finite, since an infinite $K$ would contain a countably infinite
closed discrete subspace, contradicting compactness. Pick a point in
$K$ and delete the other finitely many points. This gives an open singleton. $\blacksquare$
