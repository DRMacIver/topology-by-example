---
name: "Countably compact, Radial implies Sequentially compact"
kind: implication
hypotheses: [countably-compact, radial]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.seqCompactSpace_of_countablyCompactSpace_of_radialSpace
---
## Statement

Every [countably compact](../properties/countably-compact.md) [radial](../properties/radial.md) space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Every [radial space](radial-implies-pseudoradial.md) is [pseudoradial](../properties/pseudoradial.md), and every
[countably compact pseudoradial space is sequentially compact](countably-compact-pseudoradial-sequentially-compact.md).
$\blacksquare$
