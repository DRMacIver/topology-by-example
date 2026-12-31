---
name: 'Completely normal $C$-spaces are hereditarily collectionwise normal'
kind: implication
hypotheses: [completely-normal, c-space]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.NormalNested.hereditary
lean_proof: >-
  @TopologyByExample.NormalNested.hereditary X t h2 h1
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[$C$-space](../properties/c-space.md) is
[hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

The interiors of the principal upper sets form a
[base with nested intersections](completely-normal-c-space-nested.md).
Every space with such a base is
[hereditarily collectionwise normal](nested-base-hereditarily-collectionwise-normal.md). $\blacksquare$
