---
name: 'Quasi-H-closed spaces are star-compact'
kind: implication
hypotheses: [quasi-h-closed]
conclusion: star-compact
status: lean
lean: TopologyByExample.StarCover.StarCompact.of_quasiHClosed
---
## Statement

Every [quasi-H-closed](../properties/quasi-h-closed.md) space
is [star-compact](../properties/star-compact.md).

## Proof

Pick a finite subfamily whose closures cover the space. Its union is dense. Each point has a cover member
as an open neighbourhood, which must meet this union. $\blacksquare$
