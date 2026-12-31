---
name: 'Completely normal $C$-spaces are well-based'
kind: implication
hypotheses: [completely-normal, c-space]
conclusion: well-based
status: lean
lean: TopologyByExample.NormalNested.wellBased
lean_proof: >-
  @TopologyByExample.NormalNested.wellBased X t h2 h1
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[$C$-space](../properties/c-space.md) is
[well-based](../properties/well-based.md).

## Proof

The interiors of the principal upper sets form a
[base with nested intersections](completely-normal-c-space-nested.md).
Every space with such a base is
[well-based](nested-base-well-based.md). $\blacksquare$
