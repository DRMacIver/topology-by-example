---
name: Hurewicz spaces are Menger
kind: implication
hypotheses: [hurewicz]
conclusion: menger
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.mengerSelection
---
## Statement

Every [Hurewicz](../properties/hurewicz.md) space is [Menger](../properties/menger.md).

## Proof

Use [finite selections with eventual coverage](hurewicz-indexed-selections.md).
Every point belongs to some selected set because all sufficiently late rounds cover it. $\blacksquare$
