---
name: 'Sequential compactness implies total countable compactness'
kind: implication
hypotheses: [sequentially-compact]
conclusion: totally-countably-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.of_seqCompact
---
## Statement

Every [sequentially compact](../properties/sequentially-compact.md) space
is [totally countably compact](../properties/totally-countably-compact.md).

## Proof

Take a convergent subsequence and adjoin its limit to its range. This set is
compact. In any open cover, one member containing the limit covers all but
finitely many terms. $\blacksquare$
