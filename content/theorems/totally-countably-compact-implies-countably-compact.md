---
name: 'Total countable compactness implies countable compactness'
kind: implication
hypotheses: [totally-countably-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.countablyCompact
---
## Statement

Every [totally countably compact](../properties/totally-countably-compact.md)
space is [countably compact](../properties/countably-compact.md).

## Proof

Given a sequence, take a subsequence contained in a compact set. The closures
in this set of the tails of the subsequence are nested and nonempty. Any
point in their intersection is a cluster point of the original sequence. $\blacksquare$
