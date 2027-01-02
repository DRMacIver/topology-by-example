---
name: "Compact, Radial implies Sequentially compact"
kind: implication
hypotheses: [compact, radial]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CompactRadialSeqCompact.seqCompactSpace
---
## Statement

Every [compact](../properties/compact.md) [radial](../properties/radial.md) space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Every [compact space is countably compact](compact-implies-countably-compact.md), every
[radial space](radial-implies-pseudoradial.md) is [pseudoradial](../properties/pseudoradial.md), and every
[countably compact pseudoradial space is sequentially compact](countably-compact-pseudoradial-sequentially-compact.md).
$\blacksquare$
